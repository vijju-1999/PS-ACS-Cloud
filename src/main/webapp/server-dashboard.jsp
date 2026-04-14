<%@ page import="java.sql.*" %>
<%@ page import="com.psacs.util.DBConnection" %>
<%@ include file="header.jsp" %>
<%
    if(sessionUser == null || !"CLOUD_SERVER".equals(sessionUser.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<div class="row g-4 mb-4">
    <div class="col-lg-3">
        <div class="glass-card p-4 text-center">
            <h6 class="text-uppercase small tracking-widest text-muted mb-3">Node Status</h6>
            <div class="d-flex align-items-center justify-content-center gap-2">
                <div class="spinner-grow spinner-grow-sm text-success"></div>
                <span class="fw-bold text-success">ACTIVE</span>
            </div>
        </div>
    </div>
    <div class="col-lg-3">
        <div class="glass-card p-4 text-center">
            <h6 class="text-uppercase small tracking-widest text-muted mb-3">Core Load</h6>
            <h4 class="fw-bold mb-0">12.4%</h4>
        </div>
    </div>
    <div class="col-lg-6">
        <div class="glass-card p-4">
            <div class="d-flex justify-content-between align-items-center mb-0">
                <div>
                    <h6 class="text-uppercase small tracking-widest text-muted mb-1">Global Hashing Speed</h6>
                    <h4 class="fw-bold mb-0">4.2 PB/s</h4>
                </div>
                <i class="bi bi-speedometer2 text-accent display-6"></i>
            </div>
        </div>
    </div>
</div>

<div class="row g-4">
    <div class="col-lg-7">
        <div class="glass-card p-4 h-100">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h5 class="fw-bold mb-0 text-uppercase tracking-widest small"><i class="bi bi-shield-exclamation me-2 text-warning"></i> Handshake Requests</h5>
                <span class="badge bg-warning bg-opacity-10 text-warning border border-warning border-opacity-25 px-3">Pending Review</span>
            </div>
            
            <div class="table-responsive">
                <table class="table align-middle">
                    <thead>
                        <tr>
                            <th>Origin</th>
                            <th>Domain</th>
                            <th class="text-end">Actions</th>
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
                                    <td><div class="fw-bold"><%= rs.getString("username") %></div><div class="small text-muted"><%= rs.getString("filename") %></div></td>
                                    <td><span class="badge bg-dark border border-secondary border-opacity-25"><%= rs.getString("domain_type") %></span></td>
                                    <td class="text-end">
                                        <div class="d-flex gap-2 justify-content-end">
                                            <form action="request" method="post">
                                                <input type="hidden" name="action" value="review">
                                                <input type="hidden" name="requestId" value="<%= rs.getInt("request_id") %>">
                                                <input type="hidden" name="status" value="APPROVED">
                                                <button type="submit" class="btn btn-sm btn-primary border-0 px-3">Grant</button>
                                            </form>
                                            <form action="request" method="post">
                                                <input type="hidden" name="action" value="review">
                                                <input type="hidden" name="requestId" value="<%= rs.getInt("request_id") %>">
                                                <input type="hidden" name="status" value="REJECTED">
                                                <button type="submit" class="btn btn-sm btn-outline-danger border-0 bg-danger bg-opacity-10">Deny</button>
                                            </form>
                                        </div>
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
    </div>

    <div class="col-lg-5">
        <div class="glass-card p-4 h-100">
            <h5 class="fw-bold mb-4 text-uppercase tracking-widest small"><i class="bi bi-cpu me-2 text-accent"></i> Node Persistence</h5>
            <div class="table-responsive">
                <table class="table align-middle">
                    <thead><tr><th>Block</th><th>Integrity</th></tr></thead>
                    <tbody>
                        <%
                            Connection conn2 = null;
                            try {
                                conn2 = DBConnection.getConnection();
                                PreparedStatement ps = conn2.prepareStatement("SELECT file_id, encrypted_content, file_hash FROM files ORDER BY upload_date DESC");
                                ResultSet rs = ps.executeQuery();
                                while(rs.next()) {
                                    String hash = rs.getString("file_hash");
                                    String shortHash = (hash != null && hash.length() > 6) ? hash.substring(0, 6) : hash;
                        %>
                                <tr>
                                    <td class="small fw-bold text-accent">#00<%= rs.getInt("file_id") %></td>
                                    <td><code class="text-muted"><%= shortHash %>...</code></td>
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
    </div>
</div>

<%@ include file="footer.jsp" %>
