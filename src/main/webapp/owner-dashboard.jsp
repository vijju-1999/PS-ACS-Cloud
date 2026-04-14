<%@ page import="java.sql.*" %>
<%@ page import="com.psacs.util.DBConnection" %>
<%@ include file="header.jsp" %>
<%
    if(sessionUser == null || !"DATA_OWNER".equals(sessionUser.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<div class="row text-center mb-4">
    <div class="col-md-4 mb-3">
        <div class="card glass-card p-3 shadow-sm border-0">
            <h1 class="text-primary display-5"><i class="bi bi-shield-lock"></i></h1>
            <h6 class="text-uppercase tracking-wide text-light">Crypto Engine Online</h6>
        </div>
    </div>
    <div class="col-md-4 mb-3">
        <div class="card glass-card p-3 shadow-sm border-0">
            <h1 class="text-info display-5"><i class="bi bi-file-earmark-code"></i></h1>
            <h6 class="text-uppercase tracking-wide text-light">End-to-End Encrypted</h6>
        </div>
    </div>
    <div class="col-md-4 mb-3">
        <div class="card glass-card p-3 shadow-sm border-0">
            <h1 class="text-success display-5"><i class="bi bi-check-circle"></i></h1>
            <h6 class="text-uppercase tracking-wide text-light">Policies Enforced</h6>
        </div>
    </div>
</div>

<div class="row">
    <div class="col-md-4 mb-4">
        <div class="card glass-card p-4 shadow-lg border-0 h-100">
            <h4 class="mb-4 text-info"><i class="bi bi-cloud-arrow-up-fill me-2"></i> Secure Upload Node</h4>
            <form action="file" method="post">
                <input type="hidden" name="action" value="upload">
                <div class="mb-3">
                    <label class="form-label">Filename</label>
                    <input type="text" name="filename" class="form-control" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">Content (Simulating File Data)</label>
                    <textarea name="content" class="form-control" rows="5" required></textarea>
                </div>
                <div class="mb-3">
                    <label class="form-label">Access Policy (Simulated HABE Tree)</label>
                    <select name="policy" class="form-select">
                        <option value="ALL">All Users (PUD & PSD)</option>
                        <option value="PSD_ONLY">Personal Domain Only (PSD)</option>
                        <option value="PUD_ONLY">Public Domain Only (PUD)</option>
                    </select>
                </div>
                <button type="submit" class="btn btn-primary w-100 mt-2 shadow"><i class="bi bi-lock-fill"></i> Encrypt & Upload (KABE)</button>
            </form>
        </div>
    </div>
    
    <div class="col-md-8 mb-4">
        <div class="card glass-card p-4 shadow-lg border-0 h-100">
            <h4 class="mb-4 text-success"><i class="bi bi-safe-fill me-2"></i> My Encrypted Vault</h4>
            <div class="table-responsive">
                <table class="table table-hover align-middle">
                    <thead>
                        <tr>
                            <th><i class="bi bi-hash"></i> ID</th>
                            <th><i class="bi bi-file-earmark-text"></i> Filename</th>
                            <th><i class="bi bi-diagram-3"></i> Policy Rules</th>
                            <th><i class="bi bi-code-square"></i> Sig. Hash</th>
                            <th><i class="bi bi-calendar3"></i> Date</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            Connection conn = null;
                            try {
                                conn = DBConnection.getConnection();
                                PreparedStatement ps = conn.prepareStatement("SELECT * FROM files WHERE owner_id = ? ORDER BY upload_date DESC");
                                ps.setInt(1, sessionUser.getId());
                                ResultSet rs = ps.executeQuery();
                                while(rs.next()) {
                        %>
                                <tr>
                                    <td><%= rs.getInt("file_id") %></td>
                                    <td><%= rs.getString("filename") %></td>
                                    <td><span class="badge bg-secondary"><%= rs.getString("access_policy") %></span></td>
                                    <td><code><%= rs.getString("file_hash").substring(0, 10) %>...</code></td>
                                    <td><%= rs.getTimestamp("upload_date") %></td>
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
</div>

<%@ include file="footer.jsp" %>
