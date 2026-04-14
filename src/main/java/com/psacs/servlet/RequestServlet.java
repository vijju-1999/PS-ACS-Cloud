package com.psacs.servlet;

import com.psacs.model.User;
import com.psacs.util.DBConnection;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

@WebServlet("/request")
public class RequestServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("requestAccess".equals(action)) {
            requestAccess(request, response);
        } else if ("review".equals(action)) {
            reviewRequest(request, response);
        }
    }

    private void requestAccess(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null || !"USER".equals(user.getRole())) {
            response.sendRedirect("login.jsp");
            return;
        }

        int fileId = Integer.parseInt(request.getParameter("fileId"));
        String accessType = request.getParameter("accessType");

        try (Connection conn = DBConnection.getConnection()) {
            // Check if already requested
            PreparedStatement check = conn.prepareStatement("SELECT * FROM access_requests WHERE file_id = ? AND user_id = ?");
            check.setInt(1, fileId);
            check.setInt(2, user.getId());
            ResultSet rs = check.executeQuery();
            if (rs.next()) {
                response.sendRedirect("user-dashboard.jsp?error=already_requested");
                return;
            }

            PreparedStatement ps = conn.prepareStatement("INSERT INTO access_requests (file_id, user_id, access_type) VALUES (?, ?, ?)");
            ps.setInt(1, fileId);
            ps.setInt(2, user.getId());
            ps.setString(3, accessType);
            ps.executeUpdate();
            
            response.sendRedirect("user-dashboard.jsp?msg=request_sent");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("user-dashboard.jsp?error=request_failed");
        }
    }

    private void reviewRequest(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        // Both Server Admin and Data Owner might have privileges to review, but typically Cloud Server distributes keys 
        // based on Owner's policy. Let's let Server Admin approve it for demonstration.
        if (user == null || !"CLOUD_SERVER".equals(user.getRole())) {
            response.sendRedirect("login.jsp");
            return;
        }

        int requestId = Integer.parseInt(request.getParameter("requestId"));
        String status = request.getParameter("status"); // APPROVED or REJECTED
        
        try (Connection conn = DBConnection.getConnection()) {
            if ("APPROVED".equals(status)) {
                // Fetch the encryption key from files to distribute
                PreparedStatement psGet = conn.prepareStatement(
                    "SELECT f.encryption_key FROM access_requests ar JOIN files f ON ar.file_id = f.file_id WHERE ar.request_id = ?"
                );
                psGet.setInt(1, requestId);
                ResultSet rs = psGet.executeQuery();
                if (rs.next()) {
                    String actualKey = rs.getString("encryption_key");
                    
                    PreparedStatement psUpdate = conn.prepareStatement("UPDATE access_requests SET status = ?, granted_key = ? WHERE request_id = ?");
                    psUpdate.setString(1, "APPROVED");
                    psUpdate.setString(2, actualKey);
                    psUpdate.setInt(3, requestId);
                    psUpdate.executeUpdate();
                }
            } else {
                PreparedStatement psUpdate = conn.prepareStatement("UPDATE access_requests SET status = ? WHERE request_id = ?");
                psUpdate.setString(1, "REJECTED");
                psUpdate.setInt(2, requestId);
                psUpdate.executeUpdate();
            }
            response.sendRedirect("server-dashboard.jsp?msg=reviewed");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("server-dashboard.jsp?error=review_failed");
        }
    }
}
