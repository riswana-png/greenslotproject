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

    String bookingIdParam = request.getParameter("booking_id");
    String status = request.getParameter("status");

    if (bookingIdParam == null || status == null ||
        bookingIdParam.isEmpty() || status.isEmpty()) {
        out.println("<h3>Error: Invalid parameters!</h3>");
        return;
    }

    int bookingId = Integer.parseInt(bookingIdParam);

    Connection conn = null;
    PreparedStatement ps = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/greenslot", "root", "Riswana@123");

        // Update booking status
        String sql = "UPDATE bookings b JOIN turf t ON b.turf_id = t.turf_id " +
                     "SET b.status=? WHERE b.booking_id=? AND t.owner_id=?";
        ps = conn.prepareStatement(sql);
        ps.setString(1, status);
        ps.setInt(2, bookingId);
        ps.setInt(3, ownerId);

        int updated = ps.executeUpdate();
        if (updated > 0) {
            response.sendRedirect("booking_requests.jsp");
        } else {
            out.println("<h3>Error: Unable to update status. Either booking not found or you are not authorized.</h3>");
        }

    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    } finally {
        try { if(ps != null) ps.close(); } catch(Exception e) {}
        try { if(conn != null) conn.close(); } catch(Exception e) {}
    }
%>
