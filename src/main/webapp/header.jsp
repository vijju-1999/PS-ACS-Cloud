<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.psacs.model.User" %>
<%
    User sessionUser = (User) session.getAttribute("user");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>PS-ACS Cloud Secure System</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;800&display=swap" rel="stylesheet">
    <style>
        <%
            String bgGradient = "linear-gradient(-45deg, #090e17, #0f172a, #2e1065, #083344)"; 
            String accentColor = "#00f5d4"; // Cyan
            
            if (sessionUser != null) {
                if ("DATA_OWNER".equals(sessionUser.getRole())) {
                    bgGradient = "linear-gradient(-45deg, #051610, #0f2a20, #0c4d33, #022a33)";
                    accentColor = "#38b000"; // Deep Green Accent
                } else if ("CLOUD_SERVER".equals(sessionUser.getRole())) {
                    bgGradient = "linear-gradient(-45deg, #120516, #2a0f28, #590a42, #1c0836)";
                    accentColor = "#ff007f"; // Light Magenta Accent
                } else {
                    bgGradient = "linear-gradient(-45deg, #051119, #0c2a40, #00457a, #083344)";
                    accentColor = "#00bbf9"; // Deep Blue Accent
                }
            }
        %>
        
        body { 
            font-family: 'Outfit', sans-serif; 
            background: <%= bgGradient %>;
            background-size: 400% 400%;
            animation: gradientBG 15s ease infinite;
            color: #e0e1dd;
            min-height: 100vh;
        }

        @keyframes gradientBG {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        .bg-particles {
            position: fixed; top: 0; left: 0; width: 100vw; height: 100vh; z-index: -1;
            background-image: radial-gradient(rgba(255, 255, 255, 0.05) 1px, transparent 1px);
            background-size: 40px 40px;
        }

        .navbar { 
            background: rgba(13, 27, 42, 0.5) !important; 
            backdrop-filter: blur(15px);
            border-bottom: 1px solid rgba(255, 255, 255, 0.1); 
        }
        
        .navbar-brand { 
            color: <%= accentColor %> !important; 
            font-weight: 800; 
            letter-spacing: 1px;
        }
        
        .nav-link { 
            color: #e0e1dd !important; 
            font-weight: 400; 
            transition: color 0.3s; 
        }
        .nav-link:hover { 
            color: <%= accentColor %> !important; 
        }

        .glass-card { 
            background: rgba(27, 38, 59, 0.4) !important; 
            backdrop-filter: blur(20px); 
            border-radius: 20px; 
            border: 1px solid rgba(255, 255, 255, 0.05); 
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.4), inset 0 0 0 1px rgba(255, 255, 255, 0.05); 
            color: #fff;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        .glass-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.6), inset 0 0 0 1px rgba(255, 255, 255, 0.1);
        }

        .hero { 
            position: relative;
            background: rgba(13, 27, 42, 0.6);
            border-radius: 30px; 
            margin-bottom: 50px;
            overflow: hidden;
            border: 1px solid rgba(255, 255, 255, 0.05);
        }
        
        .hero::before {
            content: ''; position: absolute; top: -50%; left: -50%; width: 200%; height: 200%;
            background: radial-gradient(circle, rgba(255, 255, 255, 0.05) 0%, transparent 60%);
            z-index: 0; pointer-events: none;
        }
        
        .text-info { color: #00f5d4 !important; }
        .text-primary { color: #00bbf9 !important; }
        .text-success { color: #38b000 !important; }
        .text-warning { color: #ffbe0b !important; }
        .text-danger { color: #ff006e !important; }

        .btn-primary { 
            background: linear-gradient(90deg, #00bbf9, #00f5d4) !important; 
            border: none !important; 
            color: #000 !important; 
            font-weight: 600; 
            box-shadow: 0 4px 15px rgba(0, 245, 212, 0.3);
            border-radius: 8px;
        }
        .btn-primary:hover {
            transform: scale(1.03);
            box-shadow: 0 8px 25px rgba(0, 245, 212, 0.5);
            background: linear-gradient(90deg, #00f5d4, #00bbf9) !important; 
            color: #000 !important;
        }

        .form-control, .form-select { 
            background: rgba(255,255,255,0.05) !important; 
            border: 1px solid rgba(255,255,255,0.1) !important; 
            color: #fff !important; 
            border-radius: 8px;
        }
        .form-control:focus, .form-select:focus { 
            background: rgba(255,255,255,0.1) !important; 
            border-color: <%= accentColor %> !important; 
            box-shadow: 0 0 10px rgba(255, 255, 255, 0.1) !important; 
            color: #fff !important;
        }
        .form-select option { background: #0d1b2a; color: #fff; }
        
        .table { color: #e0e1dd !important; }
        .table th { border-bottom: 1px solid rgba(255,255,255,0.1) !important; color: #fff !important; }
        .table-hover tbody tr:hover { background-color: rgba(255, 255, 255, 0.05); }
        
        code, .badge { font-weight: normal; }
    </style>
</head>
<body>
<div class="bg-particles"></div>
<nav class="navbar navbar-expand-lg navbar-dark sticky-top">
  <div class="container">
    <a class="navbar-brand" href="index.jsp"><i class="bi bi-shield-lock-fill text-info me-2"></i>PS-ACS Cloud</a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
      <ul class="navbar-nav">
        <% if(sessionUser == null) { %>
            <li class="nav-item"><a class="nav-link" href="login.jsp"><i class="bi bi-box-arrow-in-right"></i> Login</a></li>
            <li class="nav-item"><a class="nav-link btn btn-primary text-dark px-3 ms-2 fw-semibold" href="register.jsp"><i class="bi bi-person-plus-fill"></i> Register</a></li>
        <% } else { %>
            <li class="nav-item"><span class="nav-link"><i class="bi bi-person-circle text-info"></i> <%= sessionUser.getUsername() %> (<%= sessionUser.getRole() %>)</span></li>
            <% if("DATA_OWNER".equals(sessionUser.getRole())) { %>
                <li class="nav-item"><a class="nav-link" href="owner-dashboard.jsp"><i class="bi bi-grid-fill"></i> Dashboard</a></li>
            <% } else if("CLOUD_SERVER".equals(sessionUser.getRole())) { %>
                <li class="nav-item"><a class="nav-link" href="server-dashboard.jsp"><i class="bi bi-cloud-check-fill"></i> Portal</a></li>
            <% } else { %>
                <li class="nav-item"><a class="nav-link" href="user-dashboard.jsp"><i class="bi bi-grid-1x2-fill"></i> Dashboard</a></li>
            <% } %>
            <li class="nav-item"><a class="nav-link text-danger fw-bold ms-3" href="auth?action=logout"><i class="bi bi-power"></i> Logout</a></li>
        <% } %>
      </ul>
    </div>
  </div>
</nav>
<div class="container mt-4">
