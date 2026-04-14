<%@ page import="java.sql.*" %>
<%@ page import="com.psacs.util.DBConnection" %>
<%@ include file="header.jsp" %>
<%
    if(sessionUser == null || !"DATA_OWNER".equals(sessionUser.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<div class="row g-4 mb-4">
    <div class="col-lg-12">
        <div class="glass-card p-4 border-0 d-flex justify-content-between align-items-center">
            <div>
                <h2 class="fw-bold mb-1 font-heading">Control Center</h2>
                <p class="text-muted mb-0 small"><i class="bi bi-cpu text-accent"></i> KABE Integrated Encryption Engine <span class="text-accent ms-2 fw-bold">v3.5.0-Stable</span></p>
            </div>
            <div class="text-end d-none d-md-block">
                <div class="badge bg-accent bg-opacity-10 text-accent p-2 px-3 border border-accent border-opacity-25 rounded-pill">
                    <i class="bi bi-wifi me-2"></i> Infrastructure Connected
                </div>
            </div>
        </div>
    </div>
</div>

<div class="row g-4 luxury-grid">
    <div class="col-xl-4 col-lg-5">
        <div class="glass-card border-0 h-100 p-4">
            <div class="d-flex align-items-center gap-3 mb-4">
                <div class="bg-accent bg-opacity-10 p-3 rounded-4 border border-accent border-opacity-25">
                    <i class="bi bi-cloud-plus-fill fs-4 text-accent"></i>
                </div>
                <h5 class="fw-bold mb-0 text-uppercase tracking-widest small">Secure Injection Node</h5>
            </div>
            
            <form action="file" method="post">
                <input type="hidden" name="action" value="upload">
                <div class="mb-3">
                    <label class="form-label text-muted small fw-bold">Object Identifier</label>
                    <input type="text" name="filename" class="form-control" placeholder="filename.enc" required>
                </div>
                <div class="mb-3">
                    <label class="form-label text-muted small fw-bold">Raw Payload</label>
                    <textarea name="content" class="form-control" rows="6" placeholder="System decrypted data..." required></textarea>
                </div>
                <div class="mb-4">
                    <label class="form-label text-muted small fw-bold">Cryptographic Policy</label>
                    <select name="policy" class="form-select">
                        <option value="ALL">Broad Broadcast (PUD & PSD)</option>
                        <option value="PSD_ONLY">Privilege Isolation (PSD ONLY)</option>
                        <option value="PUD_ONLY">Public Broadcast (PUD ONLY)</option>
                    </select>
                </div>
                <button type="submit" class="btn btn-primary w-100 py-3 shadow-lg border-0 d-flex align-items-center justify-content-center gap-2">
                    <i class="bi bi-lock-fill"></i> Execute KABE Push
                </button>
            </form>
        </div>
    </div>
    
    <div class="col-xl-8 col-lg-7">
        <div class="glass-card border-0 h-100 p-4">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h5 class="fw-bold mb-0 text-uppercase tracking-widest small"><i class="bi bi-safe2 me-2 text-accent"></i> Encrypted Vault Telemetry</h5>
                <span class="text-muted small fw-light">Syncing: <span id="syncTime">0ms</span></span>
            </div>
            
            <div class="table-responsive">
                <table class="table align-middle">
                    <thead>
                        <tr>
                            <th>Object ID</th>
                            <th>Identity Policy</th>
                            <th>Verification Sig</th>
                            <th class="text-end">Timestamp</th>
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
                                    String hash = rs.getString("file_hash");
                                    String shortHash = (hash != null && hash.length() > 10) ? hash.substring(0, 10) : hash;
                        %>
                                <tr>
                                    <td><div class="fw-bold text-accent"><i class="bi bi-file-earmark-lock-fill me-2"></i><%= rs.getString("filename") %></div></td>
                                    <td><span class="badge bg-dark border border-secondary border-opacity-25 px-2 py-1"><%= rs.getString("access_policy") %></span></td>
                                    <td><code class="text-muted"><%= shortHash %>...</code></td>
                                    <td class="text-end small opacity-50"><%= rs.getTimestamp("upload_date") %></td>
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

<script>
    setInterval(() => {
        document.getElementById('syncTime').innerText = Math.floor(Math.random() * 10) + 'ms';
    }, 2000);
</script>

<%@ include file="footer.jsp" %>
