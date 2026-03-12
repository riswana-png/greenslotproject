<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    String userId = request.getParameter("users_id");

    if (userId != null && !userId.isEmpty()) {
        Connection conn = null;
        PreparedStatement ps = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/greenslot", "root", "Riswana@123");

            // ✅ First delete related bookings/payments if foreign key constraint exists
            String deleteBookings = "DELETE FROM bookings WHERE users_id=?";
            ps = conn.prepareStatement(deleteBookings);
            ps.setInt(1, Integer.parseInt(userId));
            ps.executeUpdate();
            ps.close();

            // ✅ Then delete the user
            String deleteUser = "DELETE FROM users WHERE users_id=?";
            ps = conn.prepareStatement(deleteUser);
            ps.setInt(1, Integer.parseInt(userId));

            int rows = ps.executeUpdate();
            if (rows > 0) {
                response.sendRedirect("manage_users.jsp?msg=User+Deleted+Successfully");
            } else {
                response.sendRedirect("manage_users.jsp?msg=User+Not+Found");
            }
        } catch (Exception e) {
            out.println("<h3 style='color:red;'>Error: " + e.getMessage() + "</h3>");
        } finally {
            if (ps != null) ps.close();
            if (conn != null) conn.close();
        }
    } else {
        response.sendRedirect("manage_users.jsp?msg=Invalid+User+ID");
    }
%>
