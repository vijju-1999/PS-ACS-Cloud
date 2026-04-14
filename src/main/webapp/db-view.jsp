<%@ page import="java.sql.*, com.psacs.util.DBConnection" %>
<%@ include file="header.jsp" %>
<%
    // Added quick inline security validation for Cloud Server only (or just unrestricted for developer viewing)
    // We'll leave it unrestricted for now so you can freely view your DB tables!
%>

<div class="card glass-card p-4 mt-3 mb-5">
    <h3 class="mb-4 text-primary">Live Database Inspector (H2 In-Memory)</h3>
    <p class="text-muted">This debug interface shows the raw tables resident in the embedded database memory.</p>

    <!-- 1. USERS TABLE -->
    <h5 class="mt-4 text-dark border-bottom pb-2">Table: USERS</h5>
    <div class="table-responsive bg-white rounded shadow-sm">
        <table class="table table-bordered table-striped table-sm mb-0">
            <thead class="table-dark">
                <tr><th>ID</th><th>Username</th><th>Password Hash</th><th>Role</th><th>Domain</th><th>Email</th><th>Public Key</th></tr>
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
                            <td><%= rs.getInt("id") %></td>
                            <td><%= rs.getString("username") %></td>
                            <td><code class="text-secondary"><%= rs.getString("password").substring(0, Math.min(15, rs.getString("password").length())) %>...</code></td>
                            <td><%= rs.getString("role") %></td>
                            <td><%= rs.getString("domain_type") != null ? rs.getString("domain_type") : "N/A" %></td>
                            <td><%= rs.getString("email") %></td>
                            <td><span class="badge bg-light text-dark"><%= rs.getString("public_key") == null ? "None" : rs.getString("public_key").substring(0, 15)+"..." %></span></td>
                        </tr>
                <%
                        }
                    } catch(Exception e) { e.printStackTrace(); } finally { if(conn!=null) try { conn.close(); }catch(Exception e){}}
                %>
            </tbody>
        </table>
    </div>

    <!-- 2. FILES TABLE -->
    <h5 class="mt-5 text-dark border-bottom pb-2">Table: FILES</h5>
    <div class="table-responsive bg-white rounded shadow-sm">
        <table class="table table-bordered table-striped table-sm mb-0">
            <thead class="table-dark">
                <tr><th>File ID</th><th>Target File</th><th>Owner ID</th><th>Encrypted Content</th><th>Sys KABE Key</th><th>Policy Tree</th><th>Integrity Hash (IAS)</th></tr>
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
                            <td><%= rs.getInt("file_id") %></td>
                            <td><%= rs.getString("filename") %></td>
                            <td>Owner #<%= rs.getInt("owner_id") %></td>
                            <td><code class="text-secondary"><%= rs.getString("encrypted_content").substring(0, Math.min(20, rs.getString("encrypted_content").length())) %>...</code></td>
                            <td><code><%= rs.getString("encryption_key").substring(0, 10) %>...</code></td>
                            <td><span class="badge bg-warning text-dark"><%= rs.getString("access_policy") %></span></td>
                            <td><code class="text-success"><%= rs.getString("file_hash").substring(0, 15) %>...</code></td>
                        </tr>
                <%
                        }
                    } catch(Exception e) { e.printStackTrace(); } finally { if(conn!=null) try { conn.close(); }catch(Exception e){}}
                %>
            </tbody>
        </table>
    </div>

    <!-- 3. ACCESS REQUESTS TABLE -->
    <h5 class="mt-5 text-dark border-bottom pb-2">Table: ACCESS_REQUESTS</h5>
    <div class="table-responsive bg-white rounded shadow-sm">
        <table class="table table-bordered table-striped table-sm mb-0">
            <thead class="table-dark">
                <tr><th>Req ID</th><th>File ID</th><th>User ID</th><th>Requested Access</th><th>Central Status</th><th>Distributed Key</th></tr>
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
                            <td><%= rs.getInt("request_id") %></td>
                            <td>File #<%= rs.getInt("file_id") %></td>
                            <td>User #<%= rs.getInt("user_id") %></td>
                            <td><%= rs.getString("access_type") %></td>
                            <td><strong><%= rs.getString("status") %></strong></td>
                            <td><code><%= rs.getString("granted_key") != null ? "ISSUED" : "NULL" %></code></td>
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
