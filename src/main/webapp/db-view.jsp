<%@ page import="java.sql.*, com.psacs.util.DBConnection" %>
<%@ include file="header.jsp" %>
<%
    // Added quick inline security validation for Cloud Server only (or just unrestricted for developer viewing)
    // We'll leave it unrestricted for now so you can freely view your DB tables!
%>

<div class="glass-card mb-5">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h3 class="fw-bold mb-1">H2 In-Memory Subsystem</h3>
            <p class="text-muted small mb-0">Live diagnostic view of the underlying PS-ACS relational schema.</p>
        </div>
        <div class="spinner-border spinner-border-sm text-accent opacity-50"></div>
    </div>

    <!-- 1. USERS TABLE -->
    <h6 class="text-uppercase tracking-widest text-accent mb-3 mt-4">Schema: <span class="text-white">psacs.users</span></h6>
    <div class="table-responsive">
        <table class="table align-middle">
            <thead>
                <tr><th>Identity</th><th>Domain</th><th>Email</th><th>Auth Blob</th></tr>
            </thead>
            <tbody>
                <%
                    Connection conn = null;
                    try {
                        conn = DBConnection.getConnection();
                        Statement stmt = conn.createStatement();
                        ResultSet rs = stmt.executeQuery("SELECT * FROM users");
                        while(rs.next()) {
                %>
                        <tr>
                            <td class="fw-bold"><%= rs.getString("username") %></td>
                            <td><span class="badge bg-accent bg-opacity-10 text-accent border border-accent border-opacity-25"><%= rs.getString("role") %> [<%= rs.getString("domain_type") != null ? rs.getString("domain_type") : "BASE" %>]</span></td>
                            <td class="small"><%= rs.getString("email") %></td>
                            <td><code class="text-muted opacity-50"><%= rs.getString("password").substring(0, Math.min(8, rs.getString("password").length())) %>...</code></td>
                        </tr>
                <%
                        }
                    } catch(Exception e) { e.printStackTrace(); } finally { if(conn!=null) try { conn.close(); }catch(Exception e){}}
                %>
            </tbody>
        </table>
    </div>

    <!-- 2. FILES TABLE -->
    <h6 class="text-uppercase tracking-widest text-accent mb-3 mt-5">Schema: <span class="text-white">psacs.objects</span></h6>
    <div class="table-responsive">
        <table class="table align-middle">
            <thead>
                <tr><th>Object</th><th>Policy</th><th>KABE Vector</th><th>IAS Integrity</th></tr>
            </thead>
            <tbody>
                <%
                    try {
                        conn = DBConnection.getConnection();
                        Statement stmt = conn.createStatement();
                        ResultSet rs = stmt.executeQuery("SELECT * FROM files");
                        while(rs.next()) {
                %>
                        <tr>
                            <td><i class="bi bi-file-earmark-lock-fill me-2 opacity-50"></i><%= rs.getString("filename") %></td>
                            <td><span class="badge bg-dark border border-secondary border-opacity-25"><%= rs.getString("access_policy") %></span></td>
                            <td><code class="small text-muted"><%= rs.getString("encryption_key").substring(0, 8) %>...</code></td>
                            <td><code class="small text-success opacity-75"><%= rs.getString("file_hash").substring(0, 10) %>...</code></td>
                        </tr>
                <%
                        }
                    } catch(Exception e) { e.printStackTrace(); } finally { if(conn!=null) try { conn.close(); }catch(Exception e){}}
                %>
            </tbody>
        </table>
    </div>

    <!-- 3. ACCESS REQUESTS TABLE -->
    <h6 class="text-uppercase tracking-widest text-accent mb-3 mt-5">Schema: <span class="text-white">psacs.pud_psd_handshakes</span></h6>
    <div class="table-responsive">
        <table class="table align-middle">
            <thead>
                <tr><th>Sequence</th><th>Actor</th><th>Handshake</th><th>Global State</th></tr>
            </thead>
            <tbody>
                <%
                    try {
                        conn = DBConnection.getConnection();
                        Statement stmt = conn.createStatement();
                        ResultSet rs = stmt.executeQuery("SELECT * FROM access_requests");
                        while(rs.next()) {
                %>
                        <tr>
                            <td class="small opacity-50">REQ_0<%= rs.getInt("request_id") %></td>
                            <td class="small fw-bold">IDP_<%= rs.getInt("user_id") %></td>
                            <td class="small"><%= rs.getString("access_type") %></td>
                            <td>
                                <% String status = rs.getString("status"); %>
                                <span class="badge <%= "APPROVED".equals(status)? "bg-accent bg-opacity-20 text-accent border border-accent border-opacity-25" : ("REJECTED".equals(status)?"bg-danger bg-opacity-10 text-danger border border-danger border-opacity-25":"bg-warning bg-opacity-10 text-warning border border-warning border-opacity-25") %>">
                                    <%= status %>
                                </span>
                            </td>
                        </tr>
                <%
                        }
                    } catch(Exception e) { e.printStackTrace(); } finally { if(conn!=null) try { conn.close(); }catch(Exception e){}}
                %>
            </tbody>
        </table>
    </div>
</div>

<%@ include file="footer.jsp" %>
