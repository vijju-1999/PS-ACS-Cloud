<%@ include file="header.jsp" %>

<div class="row justify-content-center">
    <div class="col-md-5">
        <div class="card glass-card p-5 mt-5 shadow-lg border-0 rounded-4">
            <h2 class="text-center mb-4 text-info fw-bold"><i class="bi bi-shield-lock-fill display-3 d-block text-primary mb-3"></i> Secure Login</h2>
            <% if(request.getParameter("error") != null) { %>
                <div class="alert alert-danger bg-danger text-white border-0"><i class="bi bi-exclamation-triangle-fill"></i> Invalid credentials or server error.</div>
            <% } %>
            <% if(request.getParameter("msg") != null) { %>
                <div class="alert alert-success bg-success text-white border-0"><i class="bi bi-check-circle-fill"></i> <%= request.getParameter("msg").replace("_", " ") %></div>
            <% } %>
            <form action="auth" method="post">
                <input type="hidden" name="action" value="login">
                <div class="mb-3">
                    <label class="form-label text-light"><i class="bi bi-person-fill"></i> Username</label>
                    <input type="text" name="username" class="form-control form-control-lg bg-dark text-white border-secondary" required>
                </div>
                <div class="mb-4">
                    <label class="form-label text-light"><i class="bi bi-key-fill"></i> Password</label>
                    <input type="password" name="password" class="form-control form-control-lg bg-dark text-white border-secondary" required>
                </div>
                <button type="submit" class="btn btn-primary w-100 btn-lg shadow"><i class="bi bi-box-arrow-in-right"></i> Authenticate</button>
            </form>
            <div class="text-center mt-4">
                <a href="register.jsp" class="text-info text-decoration-none border-bottom border-info border-opacity-25 pb-1"><i class="bi bi-person-plus-fill"></i> Create formal infrastructure access</a>
            </div>
        </div>
    </div>
</div>

<%@ include file="footer.jsp" %>
