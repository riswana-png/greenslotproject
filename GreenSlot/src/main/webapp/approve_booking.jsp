<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    String bookingId = request.getParameter("booking_id");
    String action = request.getParameter("action");  // approve/reject

    if (bookingId != null && action != null) {
        Connection con = null;
        PreparedStatement ps = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/greenslot", "root", "Riswana@123");

            if ("approve".equalsIgnoreCase(action)) {
                // 1️⃣ Update booking status
                String sqlBooking = "UPDATE bookings SET status='Confirmed' WHERE booking_id=?";
                ps = con.prepareStatement(sqlBooking);
                ps.setInt(1, Integer.parseInt(bookingId));
                ps.executeUpdate();
                ps.close();

                // 2️⃣ Insert payment
                // Assuming a fixed turf price, or you can fetch from turf table
                double amount = 500.00; // replace with dynamic price if needed
                String sqlPayment = "INSERT INTO payments (booking_id, amount, payment_status) VALUES (?, ?, 'Pending')";
                ps = con.prepareStatement(sqlPayment);
                ps.setInt(1, Integer.parseInt(bookingId));
                ps.setDouble(2, amount);
                ps.executeUpdate();
                
                out.println("<script>alert('Booking Confirmed and Payment Created!'); window.location='booking_requests.jsp';</script>");
            } else if ("reject".equalsIgnoreCase(action)) {
                String sqlBooking = "UPDATE bookings SET status='Rejected' WHERE booking_id=?";
                ps = con.prepareStatement(sqlBooking);
                ps.setInt(1, Integer.parseInt(bookingId));
                ps.executeUpdate();
                
                out.println("<script>alert('Booking Rejected!'); window.location='booking_requests.jsp';</script>");
            }
        } catch(Exception e) {
            out.println("<p style='color:red'>Error: " + e.getMessage() + "</p>");
        } finally {
            if(ps != null) try { ps.close(); } catch(Exception ex) {}
            if(con != null) try { con.close(); } catch(Exception ex) {}
        }
    } else {
        out.println("<script>alert('Invalid request!'); window.location='booking_requests.jsp';</script>");
    }
%>
