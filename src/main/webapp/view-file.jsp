<%@ include file="header.jsp" %>
<%
    if(sessionUser == null || !"USER".equals(sessionUser.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
    String filename = (String) request.getAttribute("filename");
    String decryptedContent = (String) request.getAttribute("decryptedContent");
%>

<div class="row justify-content-center mt-5">
    <div class="col-md-8">
        <div class="card glass-card p-5 shadow-lg border-0 rounded-4">
            <h3 class="card-title text-success mb-4 fw-bold">
                <i class="bi bi-shield-check-fill display-5 d-block mb-3"></i>
                Secure Decryption Successful
            </h3>
            <h5 class="text-info"><i class="bi bi-file-earmark-lock2-fill"></i> Accessed File: <span class="text-light"><%= filename %></span></h5>
            <hr class="border-secondary opacity-25">
            <div class="bg-dark p-4 border rounded shadow-inner" style="min-height: 200px; white-space: pre-wrap; font-family: monospace; color: #00f5d4; border-color: rgba(0, 245, 212, 0.3) !important;">
                <%= "DECRYPTION_FAILED".equals(decryptedContent) ? "<span class='text-danger'><i class='bi bi-x-octagon-fill'></i> Keys did not match. Data integrity compromised.</span>" : decryptedContent %>
            </div>
            
            <a href="user-dashboard.jsp" class="btn btn-outline-info mt-4"><i class="bi bi-arrow-left-circle"></i> Return to Secure Dashboard</a>
        </div>
    </div>
</div>

<%@ include file="footer.jsp" %>
