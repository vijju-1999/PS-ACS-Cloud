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
            String bgGradient = "radial-gradient(circle at 0% 0%, #0c0f1a 0%, #05070a 100%)"; 
            String accentColor = "#00f5d4"; 
            String glowColor = "rgba(0, 245, 212, 0.3)";
            
            if (sessionUser != null) {
                if ("DATA_OWNER".equals(sessionUser.getRole())) {
                    bgGradient = "radial-gradient(circle at 0% 0%, #081a14 0%, #050a08 100%)";
                    accentColor = "#38b000"; glowColor = "rgba(56, 176, 0, 0.3)";
                } else if ("CLOUD_SERVER".equals(sessionUser.getRole())) {
                    bgGradient = "radial-gradient(circle at 0% 0%, #1a0816 0%, #0a0509 100%)";
                    accentColor = "#ff007f"; glowColor = "rgba(255, 0, 127, 0.3)";
                } else {
                    bgGradient = "radial-gradient(circle at 0% 0%, #08111a 0%, #05080a 100%)";
                    accentColor = "#00bbf9"; glowColor = "rgba(0, 187, 249, 0.3)";
                }
            }
        %>
        
        :root {
            --accent: <%= accentColor %>;
            --accent-glow: <%= glowColor %>;
            --sidebar-width: 280px;
        }

        body { 
            font-family: 'Outfit', sans-serif; 
            background: <%= bgGradient %>;
            background-attachment: fixed;
            color: #ffffff; /* pure white for better visibility */
            min-height: 100vh;
            overflow-x: hidden;
        }

        /* Enhanced Readability */
        .text-accent { color: var(--accent) !important; text-shadow: 0 0 1px rgba(0,0,0,1); }
        .text-muted { color: rgba(255, 255, 255, 0.6) !important; } /* brighter muted text */
        
        /* Modern Scrollbar */
        ::-webkit-scrollbar { width: 6px; }
        ::-webkit-scrollbar-track { background: transparent; }
        ::-webkit-scrollbar-thumb { background: rgba(255,255,255,0.1); border-radius: 10px; }
        ::-webkit-scrollbar-thumb:hover { background: var(--accent); }

        .app-wrapper { display: flex; min-height: 100vh; }

        /* Sidebar Styling */
        .sidebar {
            width: var(--sidebar-width);
            background: rgba(10, 15, 25, 0.8);
            backdrop-filter: blur(25px);
            border-right: 1px solid rgba(255,255,255,0.05);
            padding: 2rem 1.5rem;
            display: flex;
            flex-direction: column;
            position: fixed;
            height: 100vh;
            z-index: 1000;
            transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
        }

        .main-content {
            margin-left: var(--sidebar-width);
            flex: 1;
            padding: 2rem;
            width: calc(100% - var(--sidebar-width));
        }

        .sidebar-brand {
            font-size: 1.5rem;
            font-weight: 800;
            color: var(--accent);
            text-decoration: none;
            margin-bottom: 3rem;
            display: flex;
            align-items: center;
            gap: 12px;
            text-shadow: 0 0 20px var(--accent-glow);
        }

        .nav-group { margin-bottom: 2rem; }
        .nav-label {
            font-size: 0.75rem;
            text-transform: uppercase;
            letter-spacing: 2px;
            color: rgba(255,255,255,0.3);
            margin-bottom: 1rem;
            padding-left: 0.5rem;
        }

        .side-link {
            display: flex;
            align-items: center;
            gap: 15px;
            padding: 12px 16px;
            color: rgba(255,255,255,0.7) !important;
            text-decoration: none;
            border-radius: 12px;
            margin-bottom: 8px;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .side-link:hover {
            background: rgba(255,255,255,0.05);
            color: #fff !important;
            padding-left: 22px;
        }

        .side-link.active {
            background: var(--accent);
            color: #000 !important;
            font-weight: 600;
            box-shadow: 0 10px 20px var(--accent-glow);
        }

        .side-link i { font-size: 1.2rem; }

        /* Advanced Glass Card */
        .glass-card { 
            background: rgba(15, 23, 42, 0.7) !important; /* darker background for better text contrast */
            backdrop-filter: blur(40px) saturate(180%); 
            border-radius: 24px; 
            border: 1px solid rgba(255, 255, 255, 0.1); 
            box-shadow: 0 20px 50px rgba(0, 0, 0, 0.5); 
            padding: 2rem;
            transition: all 0.4s ease;
        }
        .glass-card:hover {
            border-color: rgba(255, 255, 255, 0.1);
            transform: translateY(-8px);
            box-shadow: 0 30px 60px rgba(0, 0, 0, 0.5);
        }

        .user-profile-sm {
            padding: 1.5rem;
            background: rgba(255,255,255,0.03);
            border-radius: 16px;
            margin-top: auto;
            border: 1px solid rgba(255,255,255,0.05);
        }

        .btn-primary { 
            background: var(--accent) !important; 
            border: none !important; 
            color: #000 !important; 
            font-weight: 700; 
            padding: 12px 24px;
            border-radius: 12px;
            box-shadow: 0 10px 20px var(--accent-glow);
            transition: all 0.3s ease;
        }
        .btn-primary:hover {
            transform: translateY(-3px) scale(1.02);
            box-shadow: 0 15px 30px var(--accent-glow);
        }

        .form-control, .form-select { 
            background: rgba(255,255,255,0.05) !important; 
            border: 1px solid rgba(255,255,255,0.1) !important; 
            color: #fff !important; 
            padding: 12px 18px;
            border-radius: 12px;
        }
        .form-control:focus {
            border-color: var(--accent) !important;
            box-shadow: 0 0 0 4px var(--accent-glow);
        }

        .table { border-collapse: separate; border-spacing: 0 8px; }
        .table tr { background: rgba(255,255,255,0.01); transition: all 0.3s ease; }
        .table tr:hover { background: rgba(255,255,255,0.04); transform: scale(1.005); }
        .table td { padding: 16px !important; border: none !important; }
        .table th { color: rgba(255,255,255,0.6); font-weight: 600; text-transform: uppercase; font-size: 0.75rem; letter-spacing: 1.5px; }

        @media (max-width: 992px) {
            .sidebar { 
                left: -var(--sidebar-width); 
                box-shadow: 20px 0 50px rgba(0,0,0,0.8);
            }
            .sidebar.active { left: 0; }
            .main-content { margin-left: 0; width: 100%; }
            
            .sidebar-overlay {
                position: fixed;
                top: 0; left: 0; width: 100vw; height: 100vh;
                background: rgba(0,0,0,0.6);
                backdrop-filter: blur(5px);
                z-index: 999;
                display: none;
            }
            .sidebar-overlay.active { display: block; }
        }
    </style>
</head>
<body>

<div class="sidebar-overlay" id="sidebarOverlay" onclick="toggleSidebar()"></div>

<div class="app-wrapper">
    <aside class="sidebar" id="sidebar">
        <div class="d-flex justify-content-between align-items-center mb-4 d-lg-none">
            <span class="small text-muted fw-bold">NAVIGATION</span>
            <button class="btn btn-outline-danger btn-sm border-0" onclick="toggleSidebar()"><i class="bi bi-x-lg"></i></button>
        </div>
        <a href="index.jsp" class="sidebar-brand">
            <i class="bi bi-shield-lock-fill"></i>
            <span>PS-ACS CLOUD</span>
        </a>

        <div class="nav-group">
            <div class="nav-label">Core Systems</div>
            <% if(sessionUser == null) { %>
                <a href="login.jsp" class="side-link"><i class="bi bi-box-arrow-in-right"></i> Terminal Login</a>
                <a href="register.jsp" class="side-link"><i class="bi bi-person-plus-fill"></i> System Enrollment</a>
            <% } else { %>
                <% if("DATA_OWNER".equals(sessionUser.getRole())) { %>
                    <a href="owner-dashboard.jsp" class="side-link"><i class="bi bi-grid-fill"></i> Control Center</a>
                <% } else if("CLOUD_SERVER".equals(sessionUser.getRole())) { %>
                    <a href="server-dashboard.jsp" class="side-link"><i class="bi bi-server"></i> Cloud Node Portal</a>
                <% } else { %>
                    <a href="user-dashboard.jsp" class="side-link"><i class="bi bi-cpu-fill"></i> User Dashboard</a>
                <% } %>
            <% } %>
            <a href="index.jsp" class="side-link"><i class="bi bi-house-door"></i> Infrastructure Home</a>
        </div>

        <% if(sessionUser != null) { %>
        <div class="nav-group">
            <div class="nav-label">Security</div>
            <a href="auth?action=logout" class="side-link text-danger"><i class="bi bi-power"></i> Terminate Session</a>
        </div>

        <div class="user-profile-sm">
            <div class="d-flex align-items-center gap-3">
                <div class="rounded-circle bg-dark p-2 border border-secondary">
                    <i class="bi bi-person-circle fs-4 text-accent"></i>
                </div>
                <div>
                    <div class="small fw-bold"><%= sessionUser.getUsername() %></div>
                    <div class="text-muted" style="font-size: 0.7rem;"><%= sessionUser.getRole() %></div>
                </div>
            </div>
        </div>
        <% } %>
    </aside>

    <main class="main-content">
        <header class="d-flex justify-content-between align-items-center mb-5">
            <div>
                <h4 class="mb-0 fw-bold">Infrastructure Management</h4>
                <p class="text-muted small">System status: <span class="text-success"><i class="bi bi-check-circle-fill"></i> Operational</span></p>
            </div>
            <div class="d-flex gap-3">
                <button class="btn btn-accent bg-accent bg-opacity-20 text-accent btn-sm rounded-pill px-3 d-lg-none" onclick="toggleSidebar()">
                    <i class="bi bi-list"></i> Menu
                </button>
                <div class="glass-card p-2 px-3 d-flex align-items-center gap-2" style="border-radius: 50px;">
                    <i class="bi bi-calendar2-event text-accent"></i>
                    <span class="small" id="currentDate"></span>
                </div>
            </div>
        </header>

        <script>
            function toggleSidebar() {
                document.getElementById('sidebar').classList.toggle('active');
                document.getElementById('sidebarOverlay').classList.toggle('active');
            }
            document.getElementById('currentDate').innerText = new Date().toLocaleDateString('en-US', { weekday: 'long', year: 'numeric', month: 'long', day: 'numeric' });
        </script>
