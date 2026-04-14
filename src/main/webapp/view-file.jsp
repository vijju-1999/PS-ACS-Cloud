<%@ include file="header.jsp" %>
<%
    if(sessionUser == null || !"USER".equals(sessionUser.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
    String filename = (String) request.getAttribute("filename");
    String decryptedContent = (String) request.getAttribute("decryptedContent");
%>

<div class="glass-card mb-5 animate__animated animate__zoomIn">
    <div class="row align-items-center g-5 p-2">
        <div class="col-lg-12">
            <div class="d-inline-block bg-success bg-opacity-10 p-3 rounded-circle mb-4 border border-success border-opacity-25">
                <i class="bi bi-shield-lock-fill fs-2 text-success"></i>
            </div>
            <h2 class="fw-bold mb-1">Object Decrypted</h2>
            <p class="text-muted small mb-4">Integrity check passed. Fragmented keys successfully aggregated from the PUD/PSD nodes.</p>
            
            <div class="mb-4">
                <label class="form-label text-muted small fw-bold text-uppercase tracking-widest">Target Object</label>
                <div class="glass-card p-3 py-2 bg-dark bg-opacity-50 border-0 rounded-3 d-flex align-items-center gap-3">
                    <i class="bi bi-file-earmark-code text-accent fs-4"></i>
                    <span class="fw-bold"><%= filename %></span>
                </div>
            </div>

            <label class="form-label text-muted small fw-bold text-uppercase tracking-widest">Plaintext Payload</label>
            <div class="bg-black bg-opacity-50 p-4 rounded-4 border border-secondary border-opacity-10 shadow-inner" style="min-height: 250px; white-space: pre-wrap; font-family: 'JetBrains Mono', monospace; color: var(--accent); position: relative;">
                <div class="position-absolute top-0 end-0 p-3 opacity-25 d-none d-md-block">
                    <i class="bi bi-braces display-4"></i>
                </div>
                <%= "DECRYPTION_FAILED".equals(decryptedContent) ? "<div class='text-danger d-flex align-items-center gap-2'><i class='bi bi-cpu-fill'></i> <span>AUTH_FAILURE: CRYPTOGRAPHIC_MISMATCH</span></div>" : decryptedContent %>
            </div>

            <div class="mt-5 d-flex gap-3">
                <a href="user-dashboard.jsp" class="btn btn-primary px-4 border-0">Return to Node</a>
                <button class="btn btn-outline-secondary border-secondary border-opacity-25 px-4" onclick="window.print()"><i class="bi bi-printer me-2"></i> Export Logs</button>
            </div>
        </div>
    </div>
</div>

<%@ include file="footer.jsp" %>
