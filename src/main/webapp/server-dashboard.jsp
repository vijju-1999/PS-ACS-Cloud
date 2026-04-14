<%@ page import="java.sql.*" %>
<%@ page import="com.psacs.util.DBConnection" %>
<%@ include file="header.jsp" %>
<%
    if(sessionUser == null || !"CLOUD_SERVER".equals(sessionUser.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<div class="row text-center mb-4">
    <div class="col-md-6 mb-3">
        <div class="card glass-card p-3 shadow-sm border-0 border-start border-warning" style="border-width: 4px !important;">
            <h1 class="text-warning display-5"><i class="bi bi-clock-history"></i></h1>
            <h6 class="text-uppercase tracking-wide text-light">Pending Node Requests</h6>
        </div>
    </div>
    <div class="col-md-6 mb-3">
        <div class="card glass-card p-3 shadow-sm border-0 border-start border-success" style="border-width: 4px !important;">
            <h1 class="text-success display-5"><i class="bi bi-server"></i></h1>
            <h6 class="text-uppercase tracking-wide text-light">Cloud Storage Blocks Active</h6>
        </div>
    </div>
</div>

<div class="card glass-card p-4 mb-4 shadow-lg border-0 rounded-4">
    <h4 class="text-warning"><i class="bi bi-shield-exclamation me-2"></i> Pending Access Requests</h4>
    <p class="text-light opacity-75 small">Review attribute sets and distribute decryption keys automatically (simulated HABE/IAS protocol).</p>
    <div class="table-responsive">
        <table class="table align-middle mt-2">
            <thead>
                <tr>
                    <th><i class="bi bi-hash"></i> Request ID</th>
                    <th><i class="bi bi-person-fill"></i> User</th>
                    <th><i class="bi bi-diagram-3-fill"></i> Domain</th>
                    <th><i class="bi bi-file-earmark"></i> File</th>
                    <th><i class="bi bi-gear-fill"></i> Action</th>
                </tr>
            </thead>
            <tbody>
                <%
                    Connection conn = null;
                    try {
                        conn = DBConnection.getConnection();
                        PreparedStatement ps = conn.prepareStatement(
                            "SELECT ar.request_id, u.username, u.domain_type, f.filename FROM access_requests ar " +
                            "JOIN users u ON ar.user_id = u.id " +
                            "JOIN files f ON ar.file_id = f.file_id " +
                            "WHERE ar.status = 'PENDING'"
                        );
                        ResultSet rs = ps.executeQuery();
                        while(rs.next()) {
                %>
                        <tr>
                            <td><%= rs.getInt("request_id") %></td>
                            <td><%= rs.getString("username") %></td>
                            <td><span class="badge bg-info text-dark"><%= rs.getString("domain_type") %></span></td>
                            <td><%= rs.getString("filename") %></td>
                            <td>
                                <form action="request" method="post" class="d-inline">
                                    <input type="hidden" name="action" value="review">
                                    <input type="hidden" name="requestId" value="<%= rs.getInt("request_id") %>">
                                    <input type="hidden" name="status" value="APPROVED">
                                    <button type="submit" class="btn btn-sm btn-success shadow-sm"><i class="bi bi-check-circle-fill"></i> Approve</button>
                                </form>
                                <form action="request" method="post" class="d-inline ms-1">
                                    <input type="hidden" name="action" value="review">
                                    <input type="hidden" name="requestId" value="<%= rs.getInt("request_id") %>">
                                    <input type="hidden" name="status" value="REJECTED">
                                    <button type="submit" class="btn btn-sm btn-danger shadow-sm"><i class="bi bi-x-circle-fill"></i> Reject</button>
                                </form>
                            </td>
                        </tr>
                <%
                        }
                    } catch(Exception e) {
                    } finally {
                        if(conn != null) try { conn.close(); } catch(Exception e){}
                    }
                %>
            </tbody>
        </table>
    </div>
</div>

<div class="card glass-card p-4 shadow-lg border-0 rounded-4">
    <h4 class="text-success"><i class="bi bi-bricks me-2"></i> Cloud Storage Nodes (Encrypted Blocks)</h4>
    <div class="table-responsive mt-3">
        <table class="table table-sm align-middle">
            <thead><tr><th><i class="bi bi-file-binary-fill"></i> File ID</th><th><i class="bi bi-lock-fill"></i> Encrypted Content Snippet</th><th><i class="bi bi-fingerprint"></i> Integrity Hash</th></tr></thead>
            <tbody>
                <%
                    Connection conn2 = null;
                    try {
                        conn2 = DBConnection.getConnection();
                        PreparedStatement ps = conn2.prepareStatement("SELECT file_id, encrypted_content, file_hash FROM files ORDER BY upload_date DESC");
                        ResultSet rs = ps.executeQuery();
                        while(rs.next()) {
                            String enc = rs.getString("encrypted_content");
                            if(enc.length() > 50) enc = enc.substring(0, 50) + "...";
                %>
                        <tr>
                            <td><%= rs.getInt("file_id") %></td>
                            <td><code><%= enc %></code></td>
                            <td><span class="badge bg-secondary"><%= rs.getString("file_hash").substring(0, 10) %>...</span></td>
                        </tr>
                <%
                        }
                    } catch(Exception e) {
                    } finally {
                        if(conn2 != null) try { conn2.close(); } catch(Exception e){}
                    }
                %>
            </tbody>
        </table>
    </div>
</div>

<%@ include file="footer.jsp" %>
