<%@ include file="header.jsp" %>

<div class="glass-card hero border-0 mb-5 overflow-hidden">
    <div class="row align-items-center p-5">
        <div class="col-lg-7 text-center text-lg-start">
            <span class="badge rounded-pill bg-accent bg-opacity-10 text-accent mb-3 px-3 py-2 border border-accent border-opacity-25 animate__animated animate__fadeInDown">
                <i class="bi bi-cpu me-1"></i> Phase 4 Deployment Active
            </span>
            <h1 class="display-3 fw-bold mb-3" style="letter-spacing: -1px; text-shadow: 0 0 40px var(--accent-glow);">
                Next-Gen <br><span class="text-accent underline">Cloud Infrastructure</span>
            </h1>
            <p class="lead mb-5 text-light opacity-75" style="max-width: 600px;">
                Experience the ultimate PS-ACS secure access framework. Built on Privilege Separation protocols and cryptographic KABE primitives for unbreakable data integrity.
            </p>
            <% if(sessionUser == null) { %>
                <div class="d-flex flex-wrap gap-3 justify-content-center justify-content-lg-start">
                    <a href="register.jsp" class="btn btn-primary btn-lg px-5 border-0">Scale System</a>
                    <a href="login.jsp" class="btn btn-outline-secondary btn-lg px-5 border-secondary border-opacity-25">Access Node</a>
                </div>
            <% } else { %>
                <div class="d-flex flex-wrap gap-3 justify-content-center justify-content-lg-start">
                    <% if("DATA_OWNER".equals(sessionUser.getRole())) { %>
                        <a href="owner-dashboard.jsp" class="btn btn-primary btn-lg px-5">Enter Control Center</a>
                    <% } else if("CLOUD_SERVER".equals(sessionUser.getRole())) { %>
                        <a href="server-dashboard.jsp" class="btn btn-primary btn-lg px-5">System Portal</a>
                    <% } else { %>
                        <a href="user-dashboard.jsp" class="btn btn-primary btn-lg px-5">My Dashboard</a>
                    <% } %>
                </div>
            <% } %>
        </div>
        <div class="col-lg-5 mt-5 mt-lg-0 text-center">
            <div class="position-relative d-inline-block">
                <div class="blob-bg"></div>
                <img src="img/cloud_hero.png" alt="Cloud Security Visual" class="img-fluid rounded-4 position-relative z-1" style="box-shadow: 0 40px 100px rgba(0,0,0,0.6); animation: advancedFloat 5s ease-in-out infinite;">
            </div>
        </div>
    </div>
</div>

<div class="row g-4">
    <div class="col-md-4">
        <div class="glass-card h-100 p-4">
            <div class="text-accent mb-3 fs-2"><i class="bi bi-shield-lock"></i></div>
            <h5 class="fw-bold">Encrypted Custody</h5>
            <p class="small text-muted mb-0">Hardware-level KABE encryption ensures that your data remains a secret even during transit and storage.</p>
        </div>
    </div>
    <div class="col-md-4">
        <div class="glass-card h-100 p-4">
            <div class="text-accent mb-3 fs-2"><i class="bi bi-diagram-3"></i></div>
            <h5 class="fw-bold">Privilege Separation</h5>
            <p class="small text-muted mb-0">Multi-domain PSD/PUD infrastructure isolates data providers from cloud node access vulnerabilities.</p>
        </div>
    </div>
    <div class="col-md-4">
        <div class="glass-card h-100 p-4">
            <div class="text-accent mb-3 fs-2"><i class="bi bi-activity"></i></div>
            <h5 class="fw-bold">Live Monitoring</h5>
            <p class="small text-muted mb-0">Advanced Cloud Server portal provides real-time integrity hashing and access request telemetry.</p>
        </div>
    </div>
</div>

<style>
@keyframes advancedFloat {
    0%, 100% { transform: translateY(0); }
    50% { transform: translateY(-20px) rotate(1deg); }
}
.blob-bg {
    position: absolute; top: 10%; left: 10%; width: 80%; height: 80%;
    background: var(--accent); opacity: 0.15; filter: blur(70px);
    border-radius: 50%; animation: pulse 8s infinite alternate;
}
@keyframes pulse { from { transform: scale(1); } to { transform: scale(1.3); } }
.underline { border-bottom: 4px solid var(--accent); }
</style>

<%@ include file="footer.jsp" %>
