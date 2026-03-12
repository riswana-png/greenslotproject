<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    // ✅ Check if turf owner is logged in
    String role = (String) session.getAttribute("utype");
    Integer ownerId = (Integer) session.getAttribute("user_id");

    if (ownerId == null || !"Owner".equalsIgnoreCase(role)) {
        response.sendRedirect("login.jsp");
        return;
    }

    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/greenslot", "root", "Riswana@123");

        // Fetch bookings for turfs owned by this owner
        String sql = "SELECT b.booking_id, b.turf_id, b.customer_id, b.time_slot, b.booking_date, b.status " +
                     "FROM bookings b " +
                     "JOIN turf t ON b.turf_id = t.turf_id " +
                     "WHERE t.owner_id = ? " +
                     "ORDER BY b.booking_date DESC";

        ps = conn.prepareStatement(sql);
        ps.setInt(1, ownerId);
        rs = ps.executeQuery();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Booking Requests</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #f5f5f5; margin:0; padding:0; }
        .navbar { background-color: #4CAF50; overflow: hidden; }
        .navbar a { float: left; display: block; color: white; text-align: center; padding: 14px 20px; text-decoration: none; font-weight:bold; }
        .navbar a:hover { background-color: #45a049; }
        h2 { text-align: center; margin: 20px 0; }
        table { width: 95%; margin: 0 auto 20px auto; border-collapse: collapse; background-color: white; }
        th, td { padding: 12px; border: 1px solid #ccc; text-align: left; }
        th { background-color: #4CAF50; color: white; }
        tr:nth-child(even){ background-color: #f2f2f2; }
        .action-links a { margin-right: 10px; text-decoration: none; color: #007BFF; font-weight:bold; }
        .action-links a:hover { text-decoration: underline; }

        /* Status badges */
        .status-pending { color: #856404; background-color: #fff3cd; padding: 4px 8px; border-radius: 4px; font-weight: bold; }
        .status-approved { color: #155724; background-color: #d4edda; padding: 4px 8px; border-radius: 4px; font-weight: bold; }
        .status-rejected { color: #721c24; background-color: #f8d7da; padding: 4px 8px; border-radius: 4px; font-weight: bold; }
    </style>
</head>
<body>
    <!-- Navbar -->
    <div class="navbar">
        <a href="owner_dashboard.jsp">Home</a>
        <a href="add_turf.jsp">Add Turf</a>
        <a href="view_turf_owner.jsp">My Turfs</a>
        <a href="booking_requests.jsp">Booking Requests</a>
        <a href="logout.jsp">Logout</a>
    </div>

    <h2>Booking Requests</h2>
    <table>
        <tr>
            <th>Booking ID</th>
            <th>Turf ID</th>
            <th>Customer ID</th>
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
            <td><%= rs.getInt("customer_id") %></td>
            <td><%= rs.getString("time_slot") %></td>
            <td><%= rs.getDate("booking_date") %></td>
            <td><span class="<%= statusClass %>"><%= status %></span></td>
            <td class="action-links">
            <%
                if(!"Approved".equalsIgnoreCase(status)) {
            %>
                <a href="update_booking_status.jsp?booking_id=<%= bookingId %>&status=Approved">Approve</a>
                <a href="update_booking_status.jsp?booking_id=<%= bookingId %>&status=Rejected">Reject</a>
            <%
                } else {
                    out.print("No actions");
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
    } catch(Exception e) {
        out.println("Error: " + e.getMessage());
    } finally {
        if(rs != null) rs.close();
        if(ps != null) ps.close();
        if(conn != null) conn.close();
    }
%>
