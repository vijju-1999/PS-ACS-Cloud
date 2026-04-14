<%@ page import="java.sql.*" %>
<%@ page import="com.psacs.util.DBConnection" %>
<%@ include file="header.jsp" %>
<%
    if(sessionUser == null || !"USER".equals(sessionUser.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<div class="row g-4 mb-4">
    <div class="col-lg-8">
        <div class="glass-card h-100 p-4 border-0 d-flex flex-column justify-content-center">
            <div class="d-flex align-items-center gap-4">
                <div class="flex-shrink-0">
                    <div class="rounded-circle bg-accent bg-opacity-20 p-4 border border-accent border-opacity-25 shadow-lg">
                        <i class="bi bi-shield-lock-fill display-4 text-accent"></i>
                    </div>
                </div>
                <div>
                    <h2 class="fw-bold mb-1">Security Dashboard</h2>
                    <p class="text-muted mb-0">Identity verified under <span class="text-accent fw-bold"><%= sessionUser.getDomainType() %></span> isolation domain. Systems operating at 100% integrity.</p>
                </div>
            </div>
        </div>
    </div>
    <div class="col-lg-4">
        <div class="glass-card h-100 p-4 border-0 text-center">
            <h1 class="display-3 fw-bold text-accent mb-0">98%</h1>
            <p class="text-uppercase small tracking-widest text-muted">Trust Factor Score</p>
            <div class="progress bg-dark bg-opacity-50" style="height: 6px;">
                <div class="progress-bar bg-accent shadow-lg" style="width: 98%"></div>
            </div>
        </div>
    </div>
</div>

<div class="row g-4">
    <div class="col-xl-6">
        <div class="glass-card h-100">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h5 class="fw-bold mb-0 text-uppercase tracking-widest small"><i class="bi bi-globe2 me-2 text-accent"></i> Global Storage Nodes</h5>
                <span class="badge bg-accent bg-opacity-10 text-accent border border-accent border-opacity-25 px-3">Live Feed</span>
            </div>
            <div class="table-responsive">
                <table class="table align-middle">
                    <thead><tr><th>Object</th><th>Origin</th><th class="text-end">Action</th></tr></thead>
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
                                    <td class="fw-bold"><i class="bi bi-file-earmark-code me-2 opacity-50"></i><%= rs.getString("filename") %></td>
                                    <td class="small opacity-75 text-accent"><%= rs.getString("username") %></td>
                                    <td class="text-end">
                                        <% if(canRequest) { %>
                                        <form action="request" method="post" class="d-inline">
                                            <input type="hidden" name="action" value="requestAccess">
                                            <input type="hidden" name="fileId" value="<%= rs.getInt("file_id") %>">
                                            <input type="hidden" name="accessType" value="READ">
                                            <button type="submit" class="btn btn-sm btn-primary py-1 px-3 border-0"><i class="bi bi-key"></i> Request</button>
                                        </form>
                                        <% } else { %>
                                            <span class="badge bg-danger bg-opacity-10 text-danger small">Restricted</span>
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

    <div class="col-xl-6">
        <div class="glass-card h-100">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h5 class="fw-bold mb-0 text-uppercase tracking-widest small"><i class="bi bi-activity me-2 text-accent"></i> My Handshakes</h5>
                <div class="spinner-grow spinner-grow-sm text-accent"></div>
            </div>
            <div class="table-responsive">
                <table class="table align-middle text-nowrap">
                    <thead><tr><th>File ID</th><th>Status</th><th class="text-end">Terminal</th></tr></thead>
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
                                    <td class="small fw-light"><%= rs.getString("filename") %></td>
                                    <td>
                                        <% String status = rs.getString("status"); %>
                                        <% if("APPROVED".equals(status)) { %>
                                            <span class="text-accent small fw-bold"><i class="bi bi-circle-fill me-1" style="font-size: 0.5rem;"></i> GRANTED</span>
                                        <% } else if("REJECTED".equals(status)) { %>
                                            <span class="text-danger small fw-bold"><i class="bi bi-circle-fill me-1" style="font-size: 0.5rem;"></i> DENIED</span>
                                        <% } else { %>
                                            <span class="text-warning small fw-bold"><i class="bi bi-circle-fill me-1" style="font-size: 0.5rem;"></i> PENDING</span>
                                        <% } %>
                                    </td>
                                    <td class="text-end">
                                        <% if("APPROVED".equals(status)) { %>
                                            <a href="file?action=download&fileId=<%= rs.getInt("file_id") %>&requestId=<%= rs.getInt("request_id") %>" class="btn btn-sm btn-outline-primary border-0 bg-accent bg-opacity-10 px-3"><i class="bi bi-download"></i> Decrypt</a>
                                        <% } else { %>
                                            <span class="opacity-25">-</span>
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
