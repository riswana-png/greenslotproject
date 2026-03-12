<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    String bookingIdParam = request.getParameter("booking_id");
    if (bookingIdParam == null || bookingIdParam.isEmpty()) {
        response.sendRedirect("paymentPages.jsp"); // redirect if booking_id missing
        return;
    }
    int bookingId = Integer.parseInt(bookingIdParam);
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Payment Processing</title>
    <style>
        body { font-family: "Segoe UI", Arial, sans-serif; background: #f5f5f5; margin:0; padding:0; }
        .container {
            max-width: 500px; margin: 80px auto; background: #fff; padding: 30px;
            border-radius: 12px; box-shadow: 0 8px 20px rgba(0,0,0,0.1); text-align: center;
        }
        h2 { color: #28a745; }
        label { display:block; margin-top:15px; font-weight:bold; text-align:left; }
        input { width:100%; padding:10px; margin-top:5px; border-radius:5px; border:1px solid #ccc; }
        .btn { margin-top:20px; padding:12px 25px; background-color:#007bff; color:#fff; text-decoration:none; border:none; border-radius:6px; cursor:pointer; font-weight:bold; }
        .btn:hover { background-color:#0056b3; }
        .message { margin-top:20px; font-size:16px; }
    </style>
</head>
<body>
<div class="container">
    <h2>Payment for Booking ID: <%= bookingId %></h2>

<%
    if("POST".equalsIgnoreCase(request.getMethod())) {
        // form submitted, process payment
        String cardNumber = request.getParameter("card_number");
        String cardHolder = request.getParameter("card_holder");
        String amountParam = request.getParameter("amount");
        double amount = Double.parseDouble(amountParam);

        Connection conn = null;
        PreparedStatement ps = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            String url = "jdbc:mysql://localhost:3306/greenslot?useSSL=false&allowPublicKeyRetrieval=true";
            conn = DriverManager.getConnection(url, "root", "Riswana@123");

            // Insert payment record
            String sql = "INSERT INTO payments (booking_id, amount, payment_date, payment_status) VALUES (?, ?, NOW(), ?)";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, bookingId);
            ps.setDouble(2, amount);
            ps.setString(3, "Paid");

            int inserted = ps.executeUpdate();
            if(inserted > 0) {
%>
                <h2>Payment Successful!</h2>
                <div class="message">Amount Paid: ₹<%= amount %></div>
                <a href="viewBookings.jsp" class="btn">Back to Bookings</a>
<%
            } else {
%>
                <h3>Payment Failed. Try again.</h3>
                <a href="payment.jsp?booking_id=<%= bookingId %>" class="btn">Retry Payment</a>
<%
            }
        } catch(Exception e) {
%>
            <h3>Error: <%= e.getMessage() %></h3>
<%
            e.printStackTrace();
        } finally {
            try { if(ps!=null) ps.close(); } catch(SQLException e) {}
            try { if(conn!=null) conn.close(); } catch(SQLException e) {}
        }
    } else {
        // show payment form
%>
    <form method="post">
        <label>Card/ATM Number</label>
        <input type="text" name="card_number" placeholder="Enter card number" required>

        <label>Card Holder Name</label>
        <input type="text" name="card_holder" placeholder="Enter name on card" required>

        <label>Amount (₹)</label>
        <input type="number" name="amount" value="500" readonly>

        <button type="submit" class="btn">Pay Now</button>
    </form>
<%
    }
%>
</div>
</body>
</html>
