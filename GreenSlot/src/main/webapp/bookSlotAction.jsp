<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.greenslot.bean.BookingBean, com.greenslot.dao.BookingDAO, java.sql.Date" %>
<%
    String role = (String) session.getAttribute("utype");
    if (role == null || !"Customer".equalsIgnoreCase(role)) {
        response.sendRedirect("login.jsp");
        return;
    }

    int turf_id = Integer.parseInt(request.getParameter("turf_id"));
    String booking_date = request.getParameter("booking_date");
    String time_slot = request.getParameter("time_slot");
    int user_id = (Integer) session.getAttribute("user_id");

    BookingBean booking = new BookingBean();
    booking.setUsers_id(user_id);
    booking.setCustomer_id(user_id);
    booking.setTurf_id(turf_id);
    booking.setBooking_date(Date.valueOf(booking_date));
    booking.setTime_slot(time_slot);
    booking.setStatus("Pending");

    BookingDAO dao = new BookingDAO();
    boolean success = dao.addBooking(booking);
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Booking Confirmation</title>
<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background-color: #f4f6f8;
        margin: 0;
        padding: 0;
    }

    .container {
        max-width: 600px;
        margin: 50px auto;
        background: #ffffff;
        border-radius: 10px;
        box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        padding: 30px;
        text-align: center;
    }

    h2 {
        color: #2c3e50;
        margin-bottom: 20px;
    }

    p {
        font-size: 16px;
        color: #34495e;
        margin: 10px 0;
    }

    .success {
        color: #27ae60;
        font-weight: bold;
    }

    .failed {
        color: #c0392b;
        font-weight: bold;
    }

    a {
        display: inline-block;
        margin-top: 20px;
        text-decoration: none;
        background-color: #3498db;
        color: #fff;
        padding: 10px 25px;
        border-radius: 5px;
        transition: background-color 0.3s ease;
    }

    a:hover {
        background-color: #2980b9;
    }

    .details {
        margin-top: 20px;
        text-align: left;
        background: #ecf0f1;
        padding: 15px;
        border-radius: 8px;
    }

    .details p {
        margin: 8px 0;
    }
</style>
</head>
<body>
<div class="container">
<%
    if(success) {
%>
    <h2 class="success">Booking Confirmed!</h2>
    <div class="details">
        <p><strong>Booking ID:</strong> <%= booking.getBooking_id() %></p>
        <p><strong>Turf ID:</strong> <%= booking.getTurf_id() %></p>
        <p><strong>Date:</strong> <%= booking_date %></p>
        <p><strong>Time Slot:</strong> <%= time_slot %></p>
        <p><strong>Status:</strong> Pending</p>
    </div>
    <a href="viewBookings.jsp?booking_id=<%= booking.getBooking_id() %>">View Bookings</a>
<%
    } else {
%>
    <h2 class="failed">Booking Failed!</h2>
    <p>Slot already booked or an error occurred. Please try again.</p>
    <a href="viewTurfs.jsp">Back to Turfs</a>
<%
    }
%>
</div>
</body>
</html>
