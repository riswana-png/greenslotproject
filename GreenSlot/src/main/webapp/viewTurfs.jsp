<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.greenslot.bean.TurfBean, com.greenslot.dao.TurfDAO" %>
<%
    String role = (String) session.getAttribute("utype");
    if (role == null || !"Customer".equalsIgnoreCase(role)) {
        response.sendRedirect("login.jsp");
        return;
    }

    TurfDAO dao = new TurfDAO();
    List<TurfBean> turfs = dao.getAllTurfs();
    String name = (String) session.getAttribute("uname");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Available Turfs - GreenSlot</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f4f7f9;
            margin: 0;
            padding: 0;
        }

        /* ===== Navbar ===== */
        .navbar {
            background: linear-gradient(135deg, #4caf50, #81c784);
            color: white;
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 15px 50px;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
        }
        .navbar h2 { margin: 0; font-size: 1.8em; }
        .navbar a {
            color: white;
            text-decoration: none;
            margin-left: 20px;
            font-weight: 600;
            transition: 0.3s;
        }
        .navbar a:hover { text-decoration: underline; }

        /* ===== Welcome ===== */
        .welcome {
            text-align: center;
            margin: 20px 0;
            font-size: 1.2em;
            color: #333;
        }
        .welcome b { color: #4caf50; }

        /* ===== Page title ===== */
        h2.page-title {
            text-align: center;
            margin: 30px auto;
            color: #4caf50;
        }

        /* ===== Grid layout for turfs ===== */
        .turf-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 25px;
            max-width: 1200px;
            margin: 0 auto 50px auto;
            padding: 0 20px;
        }

        /* ===== Card styling ===== */
        .turf-card {
            background: white;
            border-radius: 15px;
            box-shadow: 0 6px 15px rgba(0,0,0,0.1);
            padding: 20px;
            transition: transform 0.3s, box-shadow 0.3s;
        }
        .turf-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 20px rgba(0,0,0,0.15);
        }
        .turf-card h3 {
            margin-bottom: 10px;
            color: #333;
        }
        .turf-card p {
            margin: 5px 0;
            color: #555;
        }
        .price { font-weight: bold; color: #4caf50; margin: 10px 0; }
        .facilities { font-size: 0.9em; color: #777; }

        .book-btn {
            display: inline-block;
            margin-top: 15px;
            padding: 10px 20px;
            background-color: #28a745;
            color: white;
            text-decoration: none;
            border-radius: 8px;
            font-weight: 600;
            transition: background-color 0.3s, transform 0.3s;
        }
        .book-btn:hover {
            background-color: #1e7e34;
            transform: translateY(-2px);
        }

        @media (max-width: 500px) {
            .turf-card { padding: 15px; }
            .book-btn { padding: 8px 15px; font-size: 0.9em; }
            .navbar { flex-direction: column; gap: 10px; padding: 15px 20px; }
        }
    </style>
</head>
<body>
    <!-- Navbar -->
    <div class="navbar">
        <h2>GreenSlot</h2>
        <div>
            <a href="customer_dashboard.jsp">Home</a>
            <a href="my_bookings.jsp">My Bookings</a>
            <a href="payment_history.jsp">Payment History</a>
            <a href="logout.jsp">Logout</a>
        </div>
    </div>

    <!-- Welcome -->
    <div class="welcome">
        Welcome, <b><%= name %></b>!
    </div>

    <!-- Page title -->
    <h2 class="page-title">Available Turfs</h2>

    <!-- Turf cards grid -->
    <div class="turf-grid">
        <%
            for (TurfBean turf : turfs) {
        %>
        <div class="turf-card">
            <h3><%= turf.getName() %></h3>
            <p><strong>Location:</strong> <%= turf.getLocation() %></p>
            <p class="price">₹<%= turf.getPrice_per_hour() %> per hour</p>
            <p class="facilities"><strong>Facilities:</strong> <%= turf.getFacilities() %></p>
            <a class="book-btn" href="bookSlot.jsp?turf_id=<%= turf.getTurf_id() %>">Book Slot</a>
        </div>
        <%
            }
        %>
    </div>
</body>
</html>
