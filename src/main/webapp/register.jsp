<%@ include file="header.jsp" %>

<div class="row min-vh-100 align-items-center justify-content-center" style="margin-top: -3rem;">
    <div class="col-xl-7 col-lg-9">
        <div class="glass-card p-5 border-0 shadow-2xl animate__animated animate__fadeInUp">
            <div class="text-center mb-5">
                <div class="d-inline-block bg-accent bg-opacity-10 p-4 rounded-circle mb-4 border border-accent border-opacity-25 shadow-lg">
                    <i class="bi bi-person-plus display-4 text-accent"></i>
                </div>
                <h2 class="fw-bold tracking-tight">System Enrollment</h2>
                <p class="text-muted small">Initialize your identity within the PS-ACS Privilege Separation domain.</p>
            </div>

            <% if(request.getParameter("error") != null) { %>
                <div class="alert bg-danger bg-opacity-10 text-danger border border-danger border-opacity-25 mb-4 small">
                    <i class="bi bi-shield-slash-fill me-2"></i> REGISTRATION_FAILED: SYSTEM_COLLISION_OR_INVALID_SEED
                </div>
            <% } %>

            <form action="auth" method="post" class="auth-form">
                <input type="hidden" name="action" value="register">
                
                <div class="row g-4 mb-4">
                    <div class="col-md-6">
                        <label class="form-label text-muted small fw-bold text-uppercase tracking-widest">Operator ID</label>
                        <div class="input-group">
                            <span class="input-group-text bg-transparent border-end-0 border-secondary border-opacity-25 text-accent"><i class="bi bi-person-fill"></i></span>
                            <input type="text" name="username" class="form-control border-start-0" placeholder="Unique ID" required>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label text-muted small fw-bold text-uppercase tracking-widest">Network Email</label>
                        <div class="input-group">
                            <span class="input-group-text bg-transparent border-end-0 border-secondary border-opacity-25 text-accent"><i class="bi bi-envelope"></i></span>
                            <input type="email" name="email" class="form-control border-start-0" placeholder="operator@cloud.net" required>
                        </div>
                    </div>
                </div>

                <div class="mb-4">
                    <label class="form-label text-muted small fw-bold text-uppercase tracking-widest">Base Entropy Key</label>
                    <div class="input-group">
                        <span class="input-group-text bg-transparent border-end-0 border-secondary border-opacity-25 text-accent"><i class="bi bi-key-fill"></i></span>
                        <input type="password" name="password" class="form-control border-start-0" placeholder="••••••••••••" required>
                    </div>
                </div>

                <div class="row g-4 mb-4">
                    <div class="col-md-6">
                        <label class="form-label text-muted small fw-bold text-uppercase tracking-widest">Privilege Assignment</label>
                        <select name="role" class="form-select" id="roleSelect" onchange="toggleDomain()" required>
                            <option value="USER">Consumer [PUD/PSD]</option>
                            <option value="DATA_OWNER">Data Provider [KABE]</option>
                            <option value="CLOUD_SERVER">Node Operator [IAS]</option>
                        </select>
                    </div>
                    <div class="col-md-6" id="domainGroup">
                        <label class="form-label text-muted small fw-bold text-uppercase tracking-widest">Isolation Domain</label>
                        <select name="domainType" class="form-select">
                            <option value="PSD">Private Domain [PSD]</option>
                            <option value="PUD">Public Domain [PUD]</option>
                        </select>
                    </div>
                </div>

                <div class="d-grid mt-5">
                    <button type="submit" class="btn btn-primary py-3 fw-bold border-0 shadow-lg d-flex align-items-center justify-content-center gap-2">
                        <i class="bi bi-braces-asterisk"></i> GENERATE CRYPTO-IDENTITY
                    </button>
                </div>
            </form>

            <div class="mt-5 pt-4 border-top border-secondary border-opacity-10 text-center">
                <p class="text-muted small mb-0">Already enrolled? <a href="login.jsp" class="text-accent text-decoration-none fw-bold">Return to Terminal</a></p>
            </div>
        </div>
    </div>
</div>

<script>
function toggleDomain() {
    var role = document.getElementById("roleSelect").value;
    var domainGrp = document.getElementById("domainGroup");
    domainGrp.style.display = (role === "USER") ? "block" : "none";
}
toggleDomain();
</script>

<style>
.input-group-text { color: rgba(255,255,255,0.4); }
</style>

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
