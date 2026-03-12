<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Check if owner is logged in
    String role = (String) session.getAttribute("utype");
    if (role == null || !"Owner".equalsIgnoreCase(role)) {
        response.sendRedirect("login.jsp");
        return;
    }
    String name = (String) session.getAttribute("uname");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Owner Dashboard - GreenSlot</title>
    <style>
        /* ===== Reset & Fonts ===== */
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', Tahoma, Geneva, sans-serif; }

        body {
            background: #f4f6f8;
            color: #333;
            min-height: 100vh;
        }

        /* ===== Header ===== */
        .header {
            background: linear-gradient(135deg, #FF9800, #F57C00);
            color: white;
            padding: 20px 0;
            text-align: center;
            position: sticky;
            top: 0;
            z-index: 1000;
            box-shadow: 0 4px 12px rgba(0,0,0,0.15);
            border-bottom-left-radius: 10px;
            border-bottom-right-radius: 10px;
        }
        .header h1 {
            font-size: 2rem;
            letter-spacing: 1px;
        }

        /* ===== Welcome Text ===== */
        .welcome {
            text-align: center;
            margin: 25px auto;
            font-size: 1.2rem;
            color: #444;
        }
        .welcome b { color: #FF9800; }

        /* ===== Navigation Cards ===== */
        .nav {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
            gap: 20px;
            max-width: 900px;
            margin: 20px auto 40px auto;
        }
        .nav a {
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding: 20px;
            background: white;
            border-radius: 15px;
            text-decoration: none;
            color: #FF9800;
            font-weight: 600;
            font-size: 1rem;
            box-shadow: 0 6px 15px rgba(0,0,0,0.1);
            transition: all 0.3s ease;
            text-align: center;
            position: relative;
        }
        .nav a:hover {
            background: #FF9800;
            color: white;
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(255,152,0,0.3);
        }
        .nav a span {
            font-size: 1.5rem;
            margin-bottom: 8px;
        }

        /* ===== Content ===== */
        .content {
            max-width: 900px;
            margin: 0 auto 50px auto;
            padding: 30px;
            background: white;
            border-radius: 15px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.08);
            text-align: center;
            font-size: 1.1rem;
            line-height: 1.6;
            color: #555;
        }

        /* ===== Responsive ===== */
        @media (max-width: 768px) {
            .header h1 { font-size: 1.6rem; }
            .nav a { padding: 15px; font-size: 0.95rem; }
            .nav a span { font-size: 1.3rem; }
            .content { margin: 15px; padding: 20px; }
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>Owner GreenSlot</h1>
    </div>

    <div class="welcome">
        👋 Welcome, <b><%= name %></b>!
    </div>

    <div class="nav">
        <a href="index.html"><span>🏠</span> Home</a>
        <a href="add_turf.jsp"><span>➕</span> Add Turf</a>
        <a href="view_turf_owner.jsp"><span>👀</span> View Turf</a>
        <a href="booking_requests.jsp"><span>📋</span> Booking Requests</a>
        <a href="payment_history_owner.jsp"><span>💰</span> Payment</a>
        
        <a href="reports_owner.jsp"><span>📊</span> Reports</a>
        <a href="logout.jsp"><span>🚪</span> Logout</a>
    </div>

    <div class="content">
        <p>
            Manage your turfs, check booking requests, track payments, and view reports — 
            everything you need as an <b>Owner</b> in one place. 🚀
        </p>
    </div>
</body>
</html>
