<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.util.*" %>
<%
    Object userIdObj = session.getAttribute("user_id");
    String role = (String) session.getAttribute("utype");

    if(userIdObj == null || !"Customer".equalsIgnoreCase(role)){
        response.sendRedirect("login.jsp");
        return;
    }

    int userId = (Integer) userIdObj;

    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Payment History</title>
    <style>
        body { font-family: 'Segoe UI', sans-serif; background: #f5f5f5; padding: 20px; }
        .container { max-width: 900px; margin: 50px auto; background: white; padding: 30px; border-radius: 12px; box-shadow: 0 4px 15px rgba(0,0,0,0.1);}
        h2 { text-align: center; margin-bottom: 25px; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { padding: 12px; border-bottom: 1px solid #ddd; text-align: center; }
        th { background-color: #00796b; color: white; }
        tr:hover { background-color: #f1f1f1; }
        .back-link { display: block; margin-top: 20px; text-align: center; text-decoration: none; color: #007BFF; font-weight: bold; }
    </style>
</head>
<body>
    <div class="container">
        <h2>My Payment History</h2>

        <%
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/greenslot","root","Riswana@123");

                String sql = "SELECT p.payment_id, b.booking_id, t.turf_name, b.booking_date, b.time_slot, p.amount, p.payment_mode, p.payment_date " +
                             "FROM payment p " +
                             "JOIN bookings b ON p.booking_id = b.booking_id " +
                             "JOIN turf t ON b.turf_id = t.turf_id " +
                             "WHERE b.customer_id = ? " +
                             "ORDER BY p.payment_date DESC";

                ps = conn.prepareStatement(sql);
                ps.setInt(1, userId);
                rs = ps.executeQuery();

                if(!rs.isBeforeFirst()){
                    out.println("<p style='text-align:center; font-weight:bold;'>No payments found!</p>");
                } else {
        %>
                    <table>
                        <tr>
                            <th>Payment ID</th>
                            <th>Booking ID</th>
                            <th>Turf Name</th>
                            <th>Date</th>
                            <th>Time Slot</th>
                            <th>Amount Paid (₹)</th>
                            <th>Payment Mode</th>
                            <th>Payment Date</th>
                        </tr>
                        <%
                            while(rs.next()){
                        %>
                            <tr>
                                <td><%= rs.getInt("payment_id") %></td>
                                <td><%= rs.getInt("booking_id") %></td>
                                <td><%= rs.getString("turf_name") %></td>
                                <td><%= rs.getDate("booking_date") %></td>
                                <td><%= rs.getString("time_slot") %></td>
                                <td><%= rs.getInt("amount") %></td>
                                <td><%= rs.getString("payment_mode") %></td>
                                <td><%= rs.getTimestamp("payment_date") %></td>
                            </tr>
                        <%
                            }
                        %>
                    </table>
        <%
                }

            } catch(Exception e){
                out.println("<p style='color:red; text-align:center;'>Error: " + e.getMessage() + "</p>");
            } finally{
                if(rs != null) rs.close();
                if(ps != null) ps.close();
                if(conn != null) conn.close();
            }
        %>

        <a class="back-link" href="viewBookings.jsp">Back to My Bookings</a>
    </div>
</body>
</html>
