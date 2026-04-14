<%@ include file="header.jsp" %>

<div class="row hero text-center align-items-center p-5">
    <div class="col-md-6 text-md-start">
        <h1 class="display-4 fw-bold" style="color: #00f5d4; text-shadow: 0 0 20px rgba(0, 245, 212, 0.4);">Secure Cloud Data Sharing</h1>
        <p class="lead mt-3 text-light">A robust Privacy-Preserving Access Control Mechanism using Privilege Separation (PS-ACS).</p>
        <% if(sessionUser == null) { %>
            <a href="register.jsp" class="btn btn-primary btn-lg mt-3 shadow">Get Started</a>
            <a href="login.jsp" class="btn btn-outline-primary btn-lg mt-3 ms-2 shadow">Login</a>
        <% } else { %>
            <div class="mt-3">
            <% if("DATA_OWNER".equals(sessionUser.getRole())) { %>
                <a href="owner-dashboard.jsp" class="btn btn-primary btn-lg shadow">Go to Dashboard</a>
            <% } else if("CLOUD_SERVER".equals(sessionUser.getRole())) { %>
                <a href="server-dashboard.jsp" class="btn btn-primary btn-lg shadow">Go to Dashboard</a>
            <% } else { %>
                <a href="user-dashboard.jsp" class="btn btn-primary btn-lg shadow">Go to Dashboard</a>
            <% } %>
            </div>
        <% } %>
    </div>
    <div class="col-md-6 mt-4 mt-md-0">
        <img src="img/cloud_hero.png" alt="Cloud Security Visual" class="img-fluid rounded" style="box-shadow: 0 0 50px rgba(0, 245, 212, 0.2); border: 2px solid rgba(0, 245, 212, 0.2); animation: float 6s ease-in-out infinite;">
    </div>
</div>

<style>
@keyframes float {
    0% { transform: translateY(0px); }
    50% { transform: translateY(-15px); }
    100% { transform: translateY(0px); }
}
</style>

<div class="row mt-5">
    <div class="col-md-4 mb-4">
        <div class="card glass-card h-100 p-4 border-0">
            <h4 class="text-primary">Data Owners</h4>
            <p>Upload sensitive data encrypted dynamically using KABE and manage fine-grained access policies without manual key distribution overhead.</p>
        </div>
    </div>
    <div class="col-md-4 mb-4">
        <div class="card glass-card h-100 p-4 border-0">
            <h4 class="text-info">Cloud Server</h4>
            <p>Distribute files securely and manage read/write permissions based on encrypted signatures without ever seeing the raw data.</p>
        </div>
    </div>
    <div class="col-md-4 mb-4">
        <div class="card glass-card h-100 p-4 border-0">
            <h4 class="text-success">Authorized Users</h4>
            <p>Request data based on Privilege Domains (PSD/PUD). Authenticate and access files while preserving ultimate privacy.</p>
        </div>
    </div>
</div>

<%@ include file="footer.jsp" %>
