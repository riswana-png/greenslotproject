<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String role = (String) session.getAttribute("utype");
    if (role == null || !"Customer".equalsIgnoreCase(role)) {
        response.sendRedirect("login.jsp");
        return;
    }
    String name = (String) session.getAttribute("uname");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Customer Dashboard - GreenSlot</title>
    <style>
        /* ===== Reset & General ===== */
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #f2f6f8; color: #333; }

        /* ===== Header ===== */
        .header {
            background: linear-gradient(135deg, #4caf50, #81c784);
            color: white;
            padding: 25px 0;
            text-align: center;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
            border-bottom-left-radius: 15px;
            border-bottom-right-radius: 15px;
        }
        .header h1 { font-size: 2.5em; letter-spacing: 1px; }

        /* ===== Welcome ===== */
        .welcome {
            text-align: center;
            margin: 30px auto;
            font-size: 1.3em;
            color: #444;
        }
        .welcome b { color: #4caf50; }

        /* ===== Navigation Cards ===== */
        .nav {
            display: flex;
            justify-content: center;
            flex-wrap: wrap;
            gap: 25px;
            max-width: 950px;
            margin: 20px auto 50px auto;
        }
        .nav a {
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            width: 180px;
            height: 140px;
            background: white;
            border-radius: 15px;
            text-decoration: none;
            color: #4caf50;
            font-weight: 600;
            font-size: 1.1em;
            box-shadow: 0 6px 12px rgba(0,0,0,0.1);
            transition: 0.3s all;
            position: relative;
            overflow: hidden;
        }
        .nav a:hover {
            background: #4caf50;
            color: white;
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0,0,0,0.15);
        }
        .nav a::after {
            content: '→';
            position: absolute;
            font-size: 1.5em;
            right: 15px;
            opacity: 0;
            transition: 0.3s;
        }
        .nav a:hover::after { opacity: 1; right: 10px; }

        /* ===== Content Area ===== */
        .content {
            max-width: 850px;
            margin: 0 auto 50px auto;
            padding: 25px;
            background: white;
            border-radius: 15px;
            box-shadow: 0 6px 12px rgba(0,0,0,0.05);
            text-align: center;
            font-size: 1.2em;
            color: #555;
        }

        /* ===== Responsive ===== */
        @media (max-width: 650px) {
            .nav { flex-direction: column; gap: 15px; }
            .nav a { width: 100%; height: 120px; font-size: 1em; }
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>GREENSLOT</h1>
    </div>

    <div class="welcome">
        Welcome, <b><%= name %></b>!
    </div>

    <div class="nav">
        <a href="index.html">Home</a>
        <a href="viewTurfs.jsp">View Turfs</a>
        <a href="viewBookings.jsp">My Bookings</a>
        <a href="payment_history.jsp">Payment History</a>
        <a href="logout.jsp">Logout</a>
    </div>
</body>
</html>
