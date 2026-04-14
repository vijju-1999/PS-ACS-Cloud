<%@ page import="java.sql.*" %>
<%@ page import="com.psacs.util.DBConnection" %>
<%@ include file="header.jsp" %>
<%
    if(sessionUser == null || !"USER".equals(sessionUser.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<div class="mb-4">
    <div class="card glass-card border-0 p-3 shadow-sm d-flex justify-content-between flex-row align-items-center">
        <div>
            <h5 class="mb-0 text-info"><i class="bi bi-shield-shaded"></i> Security Context Active</h5>
            <small class="text-light">You are securely operating under the <strong><%= sessionUser.getDomainType() %></strong> Privilege Domain.</small>
        </div>
        <div class="ms-auto text-end">
            <i class="bi bi-cloud-check-fill display-4 text-primary opacity-50"></i>
        </div>
    </div>
</div>

<!-- Dashboard Widgets -->
<div class="row text-center mb-4">
    <div class="col-md-4 mb-3">
        <div class="card glass-card p-3 shadow-sm">
            <h1 class="text-success display-5"><i class="bi bi-fingerprint"></i></h1>
            <h6 class="text-uppercase tracking-wide text-light">Identity Vetted</h6>
        </div>
    </div>
    <div class="col-md-4 mb-3">
        <div class="card glass-card p-3 shadow-sm border-info" style="border-width: 2px;">
            <h1 class="text-info display-5"><i class="bi bi-key-fill"></i></h1>
            <h6 class="text-uppercase tracking-wide text-light">Key-Aggregate Ready</h6>
        </div>
    </div>
    <div class="col-md-4 mb-3">
        <div class="card glass-card p-3 shadow-sm">
            <h1 class="text-primary display-5"><i class="bi bi-hdd-network-fill"></i></h1>
            <h6 class="text-uppercase tracking-wide text-light">Nodes Synced</h6>
        </div>
    </div>
</div>

<div class="row">
    <div class="col-md-6 mb-4">
        <div class="card glass-card p-4 shadow-lg h-100 border-0 rounded-4">
            <h4 class="mb-3 text-info"><i class="bi bi-cloud-arrow-down-fill me-2"></i> Available Cloud Files</h4>
            <div class="table-responsive">
                <table class="table align-middle">
                    <thead><tr><th><i class="bi bi-file-earmark-lock"></i> Filename</th><th><i class="bi bi-person-badge"></i> Owner</th><th>Action</th></tr></thead>
                    <tbody>
                        <%
                            Connection conn = null;
                            try {
                                conn = DBConnection.getConnection();
                                PreparedStatement ps = conn.prepareStatement(
                                    "SELECT f.file_id, f.filename, u.username, f.access_policy FROM files f JOIN users u ON f.owner_id = u.id"
                                );
                                ResultSet rs = ps.executeQuery();
                                while(rs.next()) {
                                    String policy = rs.getString("access_policy");
                                    String domain = sessionUser.getDomainType();
                                    boolean canRequest = "ALL".equals(policy) || policy.startsWith(domain);
                        %>
                                <tr>
                                    <td><%= rs.getString("filename") %></td>
                                    <td><%= rs.getString("username") %></td>
                                    <td>
                                        <% if(canRequest) { %>
                                        <form action="request" method="post">
                                            <input type="hidden" name="action" value="requestAccess">
                                            <input type="hidden" name="fileId" value="<%= rs.getInt("file_id") %>">
                                            <input type="hidden" name="accessType" value="READ">
                                            <button type="submit" class="btn btn-sm btn-outline-info shadow-sm"><i class="bi bi-unlock-fill"></i> Request Access</button>
                                        </form>
                                        <% } else { %>
                                            <span class="text-muted small">Policy Restricted</span>
                                        <% } %>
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

    <div class="col-md-6 mb-4">
        <div class="card glass-card p-4 shadow-lg h-100 border-0 rounded-4">
            <h4 class="mb-3 text-success"><i class="bi bi-shield-check me-2"></i> My Access Requests</h4>
            <div class="table-responsive">
                <table class="table align-middle">
                    <thead><tr><th><i class="bi bi-file-earmark-text"></i> Filename</th><th><i class="bi bi-activity"></i> Status</th><th>Action</th></tr></thead>
                    <tbody>
                        <%
                            Connection conn2 = null;
                            try {
                                conn2 = DBConnection.getConnection();
                                PreparedStatement ps = conn2.prepareStatement(
                                    "SELECT ar.request_id, ar.file_id, ar.status, f.filename FROM access_requests ar JOIN files f ON ar.file_id = f.file_id WHERE ar.user_id = ? ORDER BY ar.request_date DESC"
                                );
                                ps.setInt(1, sessionUser.getId());
                                ResultSet rs = ps.executeQuery();
                                while(rs.next()) {
                        %>
                                <tr>
                                    <td><%= rs.getString("filename") %></td>
                                    <td>
                                        <% String status = rs.getString("status"); %>
                                        <span class="badge <%= "APPROVED".equals(status)? "bg-success" : ("REJECTED".equals(status)?"bg-danger":"bg-warning text-dark") %>">
                                            <%= status %>
                                        </span>
                                    </td>
                                    <td>
                                        <% if("APPROVED".equals(status)) { %>
                                            <a href="file?action=download&fileId=<%= rs.getInt("file_id") %>&requestId=<%= rs.getInt("request_id") %>" class="btn btn-sm btn-success shadow-sm"><i class="bi bi-shield-lock-fill"></i> Decrypt</a>
                                        <% } else { %>
                                            -
                                        <% } %>
                                    </td>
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
