<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    int bookingId = 0;
    if(request.getParameter("booking_id") != null){
        bookingId = Integer.parseInt(request.getParameter("booking_id"));
    } else {
        response.sendRedirect("viewBookings.jsp");
        return;
    }

    String turfName = "";
    Date bookingDate = null;
    String timeSlot = "";
    int amount = 0;

    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/greenslot","root","Riswana@123");

        // Fetch booking, turf, and payment details
        String sql = "SELECT b.booking_date, b.time_slot, t.name, t.price_per_hour, p.amount " +
                     "FROM bookings b " +
                     "JOIN turf t ON b.turf_id = t.turf_id " +
                     "JOIN payments p ON b.booking_id = p.booking_id " +
                     "WHERE b.booking_id = ?";
        ps = conn.prepareStatement(sql);
        ps.setInt(1, bookingId);
        rs = ps.executeQuery();

        if(rs.next()){
            bookingDate = rs.getDate("booking_date");
            timeSlot = rs.getString("time_slot");
            turfName = rs.getString("name");
            amount = rs.getInt("amount");
        } else {
            out.println("Booking not found!");
            return;
        }

    } catch(Exception e){
        out.println("Error: "+e.getMessage());
    } finally{
        if(rs!=null) rs.close();
        if(ps!=null) ps.close();
        if(conn!=null) conn.close();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Payment Successful</title>
    <style>
        body { font-family: 'Segoe UI', sans-serif; background: #e0f7fa; padding: 20px; }
        .container { max-width: 500px; margin: 50px auto; background: white; padding: 30px; border-radius: 12px; box-shadow: 0 4px 15px rgba(0,0,0,0.1); text-align: center;}
        h2 { color: #00796b; }
        p { font-size: 16px; margin: 10px 0; }
        .back-link { display: block; margin-top: 20px; text-decoration: none; color: #007BFF; font-weight: bold; }
    </style>
</head>
<body>
    <div class="container">
        <h2>Payment Successful!</h2>
        <p><strong>Booking ID:</strong> <%= bookingId %></p>
        <p><strong>Turf:</strong> <%= turfName %></p>
        <p><strong>Date:</strong> <%= bookingDate %></p>
        <p><strong>Time Slot:</strong> <%= timeSlot %></p>
        <p><strong>Amount Paid:</strong> ₹<%= amount %></p>

        <a class="back-link" href="viewBookings.jsp">Back to My Bookings</a>
    </div>
</body>
</html>
