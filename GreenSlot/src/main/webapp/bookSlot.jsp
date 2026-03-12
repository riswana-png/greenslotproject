<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.greenslot.bean.TurfBean, com.greenslot.dao.TurfDAO" %>
<%
    String role = (String) session.getAttribute("utype");
    if (role == null || !"Customer".equalsIgnoreCase(role)) {
        response.sendRedirect("login.jsp");
        return;
    }

    int turf_id = Integer.parseInt(request.getParameter("turf_id"));
    TurfDAO dao = new TurfDAO();
    TurfBean turf = dao.getTurfById(turf_id);
    String name = (String) session.getAttribute("uname");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Book Slot - <%= turf.getName() %></title>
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

        /* ===== Booking Card ===== */
        .booking-card {
            max-width: 500px;
            margin: 40px auto;
            background: white;
            padding: 25px;
            border-radius: 15px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.1);
            transition: transform 0.3s, box-shadow 0.3s;
        }
        .booking-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 25px rgba(0,0,0,0.15);
        }
        .booking-card h2 {
            text-align: center;
            color: #4caf50;
            margin-bottom: 25px;
        }

        label {
            display: block;
            margin-top: 12px;
            font-weight: bold;
            color: #555;
        }
        input, select {
            width: 100%;
            padding: 10px;
            margin-top: 5px;
            border-radius: 8px;
            border: 1px solid #ccc;
            font-size: 1em;
        }
        input[readonly] {
            background-color: #f1f1f1;
            color: #555;
        }

        button {
            width: 100%;
            padding: 12px;
            margin-top: 25px;
            background-color: #28a745;
            color: white;
            font-weight: 600;
            border: none;
            border-radius: 10px;
            cursor: pointer;
            font-size: 1em;
            transition: background-color 0.3s, transform 0.3s;
        }
        button:hover {
            background-color: #1e7e34;
            transform: translateY(-2px);
        }

        /* Responsive */
        @media (max-width: 550px) {
            .navbar { flex-direction: column; gap: 10px; padding: 15px 20px; }
            .booking-card { padding: 20px; margin: 30px 15px; }
            button { padding: 10px; font-size: 0.95em; }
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

    <!-- Booking Form Card -->
    <div class="booking-card">
        <h2>Book Turf: <%= turf.getName() %></h2>
        <form action="bookSlotAction.jsp" method="post">
            <input type="hidden" name="turf_id" value="<%= turf.getTurf_id() %>">

            <label>Location:</label>
            <input type="text" value="<%= turf.getLocation() %>" readonly>

            <label>Price per Hour:</label>
            <input type="text" value="₹<%= turf.getPrice_per_hour() %>" readonly>

            <label>Facilities:</label>
            <input type="text" value="<%= turf.getFacilities() %>" readonly>

            <label>Booking Date:</label>
            <input type="date" name="booking_date" required>

            <label>Time Slot:</label>
            <select name="time_slot" required>
                <option value="06:00-07:00">06:00-07:00</option>
                <option value="07:00-08:00">07:00-08:00</option>
                <option value="08:00-09:00">08:00-09:00</option>
                <option value="09:00-10:00">09:00-10:00</option>
                <option value="10:00-11:00">10:00-11:00</option>
            </select>

            <button type="submit">Book Now</button>
        </form>
    </div>
</body>
</html>
