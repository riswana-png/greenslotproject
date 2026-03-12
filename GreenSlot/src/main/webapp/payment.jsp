<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.util.*" %>
<%
    Object userIdObj = session.getAttribute("user_id");
    String role = (String) session.getAttribute("utype");
    if(userIdObj == null || !"Customer".equalsIgnoreCase(role)) {
        response.sendRedirect("login.jsp");
        return;
    }

    int userId = (Integer) userIdObj;
    int bookingId = 0;
    if(request.getParameter("booking_id") != null){
        bookingId = Integer.parseInt(request.getParameter("booking_id"));
    } else {
        response.sendRedirect("viewBookings.jsp");
        return;
    }

    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
    String message = "";
    boolean isPaid = false;
    int price = 0;
    String turfName = "";
    String timeSlot = "";
    java.sql.Date bookingDate = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/greenslot","root","Riswana@123");

        // Fetch booking and turf details
        String sql = "SELECT b.turf_id, b.time_slot, b.booking_date, b.status, t.name, t.price_per_hour " +
                     "FROM bookings b JOIN turf t ON b.turf_id = t.turf_id " +
                     "WHERE b.booking_id = ? AND b.customer_id = ?";
        ps = conn.prepareStatement(sql);
        ps.setInt(1, bookingId);
        ps.setInt(2, userId);
        rs = ps.executeQuery();

        if(rs.next()){
            turfName = rs.getString("name");
            timeSlot = rs.getString("time_slot");
            bookingDate = rs.getDate("booking_date");
            String status = rs.getString("status");
            price = rs.getInt("price_per_hour");

            if(status != null && status.equalsIgnoreCase("Paid")){
                isPaid = true;
            }

            // Handle payment submission
            if("POST".equalsIgnoreCase(request.getMethod()) && !isPaid){
                String paymentMode = request.getParameter("payment_mode");
                String insertSql = "INSERT INTO payments (booking_id, payment_date, amount, payment_status, payment_mode) " +
                                   "VALUES (?, NOW(), ?, 'Paid', ?)";
                PreparedStatement psPay = conn.prepareStatement(insertSql);
                psPay.setInt(1, bookingId);
                psPay.setInt(2, price);
                psPay.setString(3, paymentMode);
                int n = psPay.executeUpdate();

                if(n > 0){
                    String updateBooking = "UPDATE bookings SET status='Paid' WHERE booking_id=?";
                    PreparedStatement psUpdate = conn.prepareStatement(updateBooking);
                    psUpdate.setInt(1, bookingId);
                    psUpdate.executeUpdate();

                    response.sendRedirect("paymentSuccess.jsp?booking_id=" + bookingId);
                    return;
                } else {
                    message = "Payment Failed!";
                }
            }

        } else {
            out.println("Booking not found or not authorized!");
            return;
        }

    } catch(Exception e){
        out.println("Error: " + e.getMessage());
    } finally{
        if(rs != null) rs.close();
        if(ps != null) ps.close();
        if(conn != null) conn.close();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Payment</title>
    <style>
        body { font-family: 'Segoe UI', sans-serif; background: #f5f5f5; padding: 20px; }
        .container { max-width: 500px; margin: 50px auto; background: white; padding: 30px; border-radius: 12px; box-shadow: 0 4px 15px rgba(0,0,0,0.1);}
        h2 { text-align: center; margin-bottom: 25px; }
        .details { margin-bottom: 20px; }
        .details p { font-size: 16px; margin: 8px 0; }
        select, button { width: 100%; padding: 10px; margin-top: 10px; border-radius: 8px; border: 1px solid #ccc; font-size: 15px; }
        button { background: linear-gradient(45deg,#ff6a00,#ee0979); color: white; font-weight: bold; border: none; cursor: pointer; transition: 0.3s; }
        button:hover { background: linear-gradient(45deg,#ee0979,#ff6a00); transform: scale(1.03); }
        button:disabled { background: #ccc; cursor: not-allowed; }
        .message { text-align: center; font-weight: bold; margin-top: 20px; color: green; }
        .back-link { display: block; margin-top: 20px; text-align: center; text-decoration: none; color: #007BFF; font-weight: bold; }
    </style>
</head>
<body>
    <div class="container">
        <h2>Payment for Booking #<%= bookingId %></h2>
        <div class="details">
            <p><strong>Turf:</strong> <%= turfName %></p>
            <p><strong>Time Slot:</strong> <%= timeSlot %></p>
            <p><strong>Date:</strong> <%= bookingDate %></p>
            <p><strong>Amount:</strong> ₹<%= price %></p>
        </div>

        <% if(!isPaid){ %>
            <form method="post">
                <label for="payment_mode">Select Payment Mode:</label>
                <select name="payment_mode" id="payment_mode" required>
                    <option value="">--Choose--</option>
                    <option value="Credit Card">Credit Card</option>
                    <option value="Debit Card">Debit Card</option>
                    <option value="UPI">UPI</option>
                    <option value="Net Banking">Net Banking</option>
                </select>
                <button type="submit">Pay Now</button>
            </form>
        <% } else { %>
            <div class="message">Already Paid ✅</div>
        <% } %>

        <% if(!message.isEmpty()){ %>
            <div class="message"><%= message %></div>
        <% } %>

        <a class="back-link" href="viewBookings.jsp">Back to My Bookings</a>
    </div>
</body>
</html>
