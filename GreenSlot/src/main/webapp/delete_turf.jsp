<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%
    String turfId = request.getParameter("turf_id");

    if (turfId != null && !turfId.isEmpty()) {
        Connection con = null;
        PreparedStatement ps = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/greenslot", "root", "Riswana@123");

            String sql = "DELETE FROM turf WHERE turf_id=?";
            ps = con.prepareStatement(sql);
            ps.setInt(1, Integer.parseInt(turfId));

            int rows = ps.executeUpdate();
            if (rows > 0) {
                response.sendRedirect("view_turf_owner.jsp?msg=deleted");
            } else {
                out.println("<p style='color:red'>Turf not found or could not be deleted.</p>");
            }
        } catch (Exception e) {
            out.println("<p style='color:red'>Error: " + e.getMessage() + "</p>");
        } finally {
            if (ps != null) try { ps.close(); } catch (Exception ex) {}
            if (con != null) try { con.close(); } catch (Exception ex) {}
        }
    } else {
        out.println("<p style='color:red'>Invalid turf ID.</p>");
    }
%>
