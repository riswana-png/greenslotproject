<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    // ✅ Check if customer is logged in
    Object userIdObj = session.getAttribute("user_id");
    String role = (String) session.getAttribute("utype");
    if (userIdObj == null || !"Customer".equalsIgnoreCase(role)) {
        response.sendRedirect("login.jsp");
        return;
    }

    int userId = (Integer) userIdObj;

    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/greenslot", "root", "Riswana@123");

        // Fetch bookings for this customer
        String sql = "SELECT booking_id, turf_id, time_slot, booking_date, status " +
                     "FROM bookings " +
                     "WHERE customer_id=? " +
                     "ORDER BY booking_date DESC";

        ps = conn.prepareStatement(sql);
        ps.setInt(1, userId);
        rs = ps.executeQuery();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Bookings</title>
    <style>
        body { font-family: 'Segoe UI', Arial, sans-serif; background-color: #f9fafb; margin:0; padding:0; }
        .navbar { background-color: #4CAF50; overflow: hidden; box-shadow: 0 2px 6px rgba(0,0,0,0.2);}
        .navbar a { float: left; display: block; color: white; text-align: center; padding: 14px 20px; text-decoration: none; font-weight:bold; transition: 0.3s; }
        .navbar a:hover { background-color: #45a049; }
        h2 { text-align: center; margin: 30px 0; color: #333; font-size: 28px; }
        
        table { width: 95%; margin: 0 auto 40px auto; border-collapse: collapse; background-color: white; box-shadow: 0 4px 10px rgba(0,0,0,0.1); border-radius: 10px; overflow: hidden; }
        th, td { padding: 14px; border: 1px solid #ddd; text-align: center; font-size: 15px; }
        th { background: linear-gradient(45deg,#4CAF50,#45a049); color: white; font-size: 16px; letter-spacing: 1px; }
        tr:nth-child(even){ background-color: #f8f9fa; }
        
        .status-pending { color: #856404; background-color: #fff3cd; padding: 6px 10px; border-radius: 20px; font-weight: bold; display:inline-block; }
        .status-approved { color: #155724; background-color: #d4edda; padding: 6px 10px; border-radius: 20px; font-weight: bold; display:inline-block; }
        .status-rejected { color: #721c24; background-color: #f8d7da; padding: 6px 10px; border-radius: 20px; font-weight: bold; display:inline-block; }

        /* E-commerce like buttons */
        .btn { text-decoration: none; padding: 10px 18px; border-radius: 25px; font-weight: bold; transition: 0.3s; font-size: 14px; }
        .btn-message { background: #007BFF; color: white; }
        .btn-message:hover { background: #0056b3; }
        .btn-pay { background: linear-gradient(45deg,#ff6a00,#ee0979); color: white; box-shadow: 0 3px 6px rgba(0,0,0,0.2); }
        .btn-pay:hover { background: linear-gradient(45deg,#ee0979,#ff6a00); transform: scale(1.05); }
        .btn-disabled { background: #ccc; color: #666; cursor: not-allowed; }
    </style>
</head>
<body>
    <!-- Navbar -->
    <div class="navbar">
        <a href="customer_dashboard.jsp">Home</a>
        <a href="viewTurfs.jsp">Book Turf</a>
        <a href="viewBookings.jsp">My Bookings</a>
        <a href="logout.jsp">Logout</a>
    </div>

    <h2>My Bookings</h2>
    <table>
        <tr>
            <th>Booking ID</th>
            <th>Turf ID</th>
            <th>Time Slot</th>
            <th>Date</th>
            <th>Status</th>
            <th>Action</th>
        </tr>
        <%
            while(rs.next()) {
                int bookingId = rs.getInt("booking_id");
                String status = rs.getString("status");
                String statusClass = "";
                if("Approved".equalsIgnoreCase(status)) statusClass = "status-approved";
                else if("Rejected".equalsIgnoreCase(status)) statusClass = "status-rejected";
                else statusClass = "status-pending";
        %>
        <tr>
            <td><%= bookingId %></td>
            <td><%= rs.getInt("turf_id") %></td>
            <td><%= rs.getString("time_slot") %></td>
            <td><%= rs.getDate("booking_date") %></td>
            <td><span class="<%= statusClass %>"><%= status %></span></td>
            <td>
                <%
                    if("Approved".equalsIgnoreCase(status)){
                %>
                    <a class="btn btn-message" href="send_message.jsp?booking_id=<%= bookingId %>">Send Message</a>
                    <a class="btn btn-pay" href="payment.jsp?booking_id=<%= bookingId %>">Pay Now</a>
                <%
                    } else {
                %>
                    <span class="btn btn-disabled">Not allowed</span>
                <%
                    }
                %>
            </td>
        </tr>
        <%
            }
        %>
    </table>
</body>
</html>
<%
    } catch(Exception e){
        out.println("Error: " + e.getMessage());
    } finally {
        if(rs != null) rs.close();
        if(ps != null) ps.close();
        if(conn != null) conn.close();
    }
%>
