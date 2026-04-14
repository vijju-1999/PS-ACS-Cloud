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

@WebServlet("/auth")
public class AuthServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("login".equals(action)) {
            login(request, response);
        } else if ("register".equals(action)) {
            register(request, response);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("logout".equals(action)) {
            request.getSession().invalidate();
            response.sendRedirect("login.jsp?msg=logged_out");
        }
    }

    private void login(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String username = request.getParameter("username");
        String password = CryptoUtil.generateHash(request.getParameter("password")); // Hash logic

        try (Connection conn = DBConnection.getConnection()) {
            PreparedStatement ps = conn.prepareStatement("SELECT * FROM users WHERE username = ? AND password = ?");
            ps.setString(1, username);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                User user = new User();
                user.setId(rs.getInt("id"));
                user.setUsername(rs.getString("username"));
                user.setRole(rs.getString("role"));
                user.setDomainType(rs.getString("domain_type"));
                
                HttpSession session = request.getSession();
                session.setAttribute("user", user);

                if ("CLOUD_SERVER".equals(user.getRole())) {
                    response.sendRedirect("server-dashboard.jsp");
                } else if ("DATA_OWNER".equals(user.getRole())) {
                    response.sendRedirect("owner-dashboard.jsp");
                } else {
                    response.sendRedirect("user-dashboard.jsp");
                }
            } else {
                response.sendRedirect("login.jsp?error=invalid_credentials");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("login.jsp?error=server_error");
        }
    }

    private void register(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String username = request.getParameter("username");
        String password = CryptoUtil.generateHash(request.getParameter("password"));
        String email = request.getParameter("email");
        String role = request.getParameter("role"); // USER or DATA_OWNER
        String domainType = request.getParameter("domainType"); // PSD or PUD for USER

        try (Connection conn = DBConnection.getConnection()) {
            PreparedStatement ps = conn.prepareStatement("INSERT INTO users (username, password, role, domain_type, email, public_key) VALUES (?, ?, ?, ?, ?, ?)");
            ps.setString(1, username);
            ps.setString(2, password);
            ps.setString(3, role);
            ps.setString(4, "USER".equals(role) ? domainType : null);
            ps.setString(5, email);
            ps.setString(6, CryptoUtil.generateKey()); // simulating initial pair

            int res = ps.executeUpdate();
            if (res > 0) {
                response.sendRedirect("login.jsp?msg=registered_successfully");
            } else {
                response.sendRedirect("register.jsp?error=registration_failed");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("register.jsp?error=username_taken");
        }
    }
}
