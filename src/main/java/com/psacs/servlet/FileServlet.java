package com.psacs.servlet;

import com.psacs.model.User;
import com.psacs.util.CryptoUtil;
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

@WebServlet("/file")
public class FileServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("upload".equals(action)) {
            uploadFile(request, response);
        }
    }

    private void uploadFile(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null || !"DATA_OWNER".equals(user.getRole())) {
            response.sendRedirect("login.jsp");
            return;
        }

        String filename = request.getParameter("filename");
        String content = request.getParameter("content");
        String policy = request.getParameter("policy"); // PSD_ONLY, PUD_ONLY, ALL

        // KABE Simulation - Key Generation per File
        String encryptionKey = CryptoUtil.generateKey();
        String encryptedContent = CryptoUtil.encryptData(content, encryptionKey);
        String fileHash = CryptoUtil.generateHash(content);

        try (Connection conn = DBConnection.getConnection()) {
            PreparedStatement ps = conn.prepareStatement(
                "INSERT INTO files (filename, owner_id, encrypted_content, encryption_key, access_policy, file_hash) VALUES (?, ?, ?, ?, ?, ?)"
            );
            ps.setString(1, filename);
            ps.setInt(2, user.getId());
            ps.setString(3, encryptedContent);
            ps.setString(4, encryptionKey);
            ps.setString(5, policy);
            ps.setString(6, fileHash);
            ps.executeUpdate();
            
            response.sendRedirect("owner-dashboard.jsp?msg=file_uploaded");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("owner-dashboard.jsp?error=upload_failed");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("download".equals(action)) {
            downloadFile(request, response);
        }
    }

    private void downloadFile(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int fileId = Integer.parseInt(request.getParameter("fileId"));
        int requestId = Integer.parseInt(request.getParameter("requestId")); // Need a valid access request
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try (Connection conn = DBConnection.getConnection()) {
            // Verify access request
            PreparedStatement psReq = conn.prepareStatement("SELECT * FROM access_requests WHERE request_id = ? AND user_id = ? AND status = 'APPROVED'");
            psReq.setInt(1, requestId);
            psReq.setInt(2, user.getId());
            ResultSet rsReq = psReq.executeQuery();

            if (rsReq.next()) {
                String grantedKey = rsReq.getString("granted_key");

                PreparedStatement psFile = conn.prepareStatement("SELECT * FROM files WHERE file_id = ?");
                psFile.setInt(1, fileId);
                ResultSet rsFile = psFile.executeQuery();

                if (rsFile.next()) {
                    String encryptedData = rsFile.getString("encrypted_content");
                    String actualKey = rsFile.getString("encryption_key");

                    // For simulation, grantedKey equals actualKey when approved
                    if (actualKey.equals(grantedKey)) {
                        String decryptedContent = CryptoUtil.decryptData(encryptedData, grantedKey);
                        request.setAttribute("decryptedContent", decryptedContent);
                        request.setAttribute("filename", rsFile.getString("filename"));
                        request.getRequestDispatcher("view-file.jsp").forward(request, response);
                        return;
                    }
                }
            }
            response.sendRedirect("user-dashboard.jsp?error=access_denied");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("user-dashboard.jsp?error=server_error");
        }
    }
}
