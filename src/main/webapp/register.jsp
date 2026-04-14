<%@ include file="header.jsp" %>

<div class="row justify-content-center">
    <div class="col-md-6">
        <div class="card glass-card p-5 mt-5 shadow-lg border-0 rounded-4">
            <h2 class="text-center mb-4 text-info fw-bold"><i class="bi bi-person-bounding-box display-3 d-block text-primary mb-3"></i> Identity Enrollment</h2>
            <p class="text-center text-light opacity-75 small mb-4">Establish cryptographic primitives within the Cloud Access Control Domain.</p>
            <% if(request.getParameter("error") != null) { %>
                <div class="alert alert-danger bg-danger text-white border-0"><i class="bi bi-exclamation-triangle-fill"></i> Registration Failed. Username might be taken.</div>
            <% } %>
            <form action="auth" method="post">
                <input type="hidden" name="action" value="register">
                
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label text-light"><i class="bi bi-person-lines-fill"></i> Username</label>
                        <input type="text" name="username" class="form-control bg-dark text-white border-secondary" required>
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label text-light"><i class="bi bi-envelope-at-fill"></i> Email</label>
                        <input type="email" name="email" class="form-control bg-dark text-white border-secondary" required>
                    </div>
                </div>
                
                <div class="mb-3">
                    <label class="form-label text-light"><i class="bi bi-key-fill"></i> Secure Passphrase</label>
                    <input type="password" name="password" class="form-control bg-dark text-white border-secondary" required>
                </div>
                <div class="mb-3">
                    <label class="form-label text-light"><i class="bi bi-fingerprint"></i> Base Access Role</label>
                    <select name="role" class="form-select bg-dark text-white border-secondary" id="roleSelect" onchange="toggleDomain()" required>
                        <option value="USER">User (Data Consumer)</option>
                        <option value="DATA_OWNER">Data Provider</option>
                        <option value="CLOUD_SERVER">Cloud Node Admin</option>
                    </select>
                </div>
                <div class="mb-4" id="domainGroup">
                    <label class="form-label text-light"><i class="bi bi- diagram-3-fill"></i> Privilege Domain</label>
                    <select name="domainType" class="form-select bg-dark text-white border-secondary">
                        <option value="PSD">Personal Domain (PSD) - Can get specific targeted keys</option>
                        <option value="PUD">Public Domain (PUD) - Broad access requests</option>
                    </select>
                </div>
                <button type="submit" class="btn btn-primary w-100 btn-lg shadow mt-2"><i class="bi bi-fingerprint"></i> Generate Keypair & Register</button>
            </form>
            <div class="text-center mt-4">
                <a href="login.jsp" class="text-info text-decoration-none border-bottom border-info border-opacity-25 pb-1"><i class="bi bi-arrow-left-circle-fill"></i> Return to login node</a>
            </div>
        </div>
    </div>
</div>

<script>
function toggleDomain() {
    var role = document.getElementById("roleSelect").value;
    var domainGrp = document.getElementById("domainGroup");
    if (role === "USER") {
        domainGrp.style.display = "block";
    } else {
        domainGrp.style.display = "none";
    }
}
toggleDomain();
</script>

<%@ include file="footer.jsp" %>
