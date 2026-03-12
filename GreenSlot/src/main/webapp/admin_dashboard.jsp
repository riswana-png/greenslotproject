<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Check if admin is logged in
    String role = (String) session.getAttribute("utype");
    if (role == null || !"Admin".equalsIgnoreCase(role)) {
        response.sendRedirect("login.jsp");
        return;
    }
    String name = (String) session.getAttribute("uname");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard - GreenSlot</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            background: #f5f5f5;
        }

        .dashboard {
            display: grid;
            grid-template-areas:
                "header header"
                "sidebar main";
            grid-template-columns: 250px 1fr;
            grid-template-rows: 70px 1fr;
            height: 100vh;
        }

        .header {
            grid-area: header;
            background: #4CAF50;
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
            font-weight: bold;
        }

        .sidebar {
            grid-area: sidebar;
            background: #2E7D32;
            padding: 20px;
            display: flex;
            flex-direction: column;
        }

        .sidebar a {
            text-decoration: none;
            color: white;
            padding: 10px;
            margin: 5px 0;
            border-radius: 5px;
            transition: background 0.3s;
        }

        .sidebar a:hover {
            background: #4CAF50;
        }

        .main {
            grid-area: main;
            padding: 20px;
            background: white;
        }

        .welcome {
            margin-bottom: 20px;
            font-size: 18px;
        }

        .cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
        }

        .card {
            background: #e8f5e9;
            padding: 20px;
            border-radius: 10px;
            text-align: center;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            transition: transform 0.3s;
        }

        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 4px 10px rgba(0,0,0,0.2);
        }
    </style>
</head>
<body>
    <div class="dashboard">
        <div class="header">
            Admin Dashboard
        </div>
        
        <div class="sidebar">
            <a href="manage_users.jsp">Manage Users</a>
            <a href="manage_slots.jsp">Manage Turf</a>
            <a href="viewBookings.jsp">View Bookings</a>
            <a href="viewpayment.jsp">View Payment</a>
            <a href="logout.jsp">Logout</a>
        </div>
        
        <div class="main">
            <div class="welcome">
                Welcome, <b><%= name %></b>!
            </div>

            <div class="cards">
                <div class="card">Total Users</div>
                <div class="card">Total Slots</div>
                <div class="card">Bookings Today</div>
                <div class="card">Reports</div>
            </div>
        </div>
    </div>
</body>
</html>
