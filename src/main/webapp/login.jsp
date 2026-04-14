<%@ include file="header.jsp" %>

<div class="row min-vh-100 align-items-center justify-content-center" style="margin-top: -5rem;">
    <div class="col-xl-5 col-lg-6">
        <div class="glass-card p-5 border-0 shadow-2xl animate__animated animate__fadeIn">
            <div class="text-center mb-5">
                <div class="d-inline-block bg-accent bg-opacity-10 p-4 rounded-circle mb-4 border border-accent border-opacity-25 shadow-lg">
                    <i class="bi bi-fingerprint display-4 text-accent"></i>
                </div>
                <h2 class="fw-bold tracking-tight">System Authentication</h2>
                <p class="text-muted small">Enter credentials to unlock secure cloud infrastructure.</p>
            </div>

            <% if(request.getParameter("error") != null) { %>
                <div class="alert bg-danger bg-opacity-10 text-danger border border-danger border-opacity-25 mb-4 small">
                    <i class="bi bi-exclamation-octagon me-2"></i> ERROR: 0x401 Unauthorized Access Attempt
                </div>
            <% } %>

            <form action="auth" method="post" class="auth-form">
                <input type="hidden" name="action" value="login">
                <div class="mb-4">
                    <label class="form-label text-muted small fw-bold text-uppercase tracking-widest">Subject ID</label>
                    <div class="input-group">
                        <span class="input-group-text bg-transparent border-end-0 border-secondary border-opacity-25"><i class="bi bi-person text-accent"></i></span>
                        <input type="text" name="username" class="form-control border-start-0" placeholder="Username" required>
                    </div>
                </div>
                <div class="mb-5">
                    <label class="form-label text-muted small fw-bold text-uppercase tracking-widest">Security Key</label>
                    <div class="input-group">
                        <span class="input-group-text bg-transparent border-end-0 border-secondary border-opacity-25"><i class="bi bi-shield-lock text-accent"></i></span>
                        <input type="password" name="password" class="form-control border-start-0" placeholder="••••••••" required>
                    </div>
                </div>
                
                <div class="d-grid">
                    <button type="submit" class="btn btn-primary py-3 fw-bold border-0 shadow-lg">
                        <i class="bi bi-box-arrow-in-right me-2"></i> INITIATE LOGIN HANDSHAKE
                    </button>
                </div>
            </form>

            <div class="mt-5 pt-4 border-top border-secondary border-opacity-10 text-center">
                <p class="text-muted small mb-0">No node assigned? <a href="register.jsp" class="text-accent text-decoration-none fw-bold">Enroll Infrastructure</a></p>
            </div>
        </div>
    </div>
</div>

<style>
.input-group-text { color: rgba(255,255,255,0.4); }
.auth-form .form-control { border-color: rgba(255,255,255,0.1); }
</style>

<%@ include file="footer.jsp" %>
