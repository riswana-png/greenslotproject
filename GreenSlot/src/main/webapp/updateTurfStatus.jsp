<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    String turfId = request.getParameter("turf_id");
    String action = request.getParameter("action");

    if (turfId != null && action != null) {
        Connection conn = null;
        PreparedStatement pstmt = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/greenslot", "root", "Riswana@123");

            String newStatus = action.equals("approve") ? "Approved" : "Rejected";
            String sql = "UPDATE turf SET status=? WHERE turf_id=?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, newStatus);
            pstmt.setInt(2, Integer.parseInt(turfId));
            pstmt.executeUpdate();

            response.sendRedirect("manage_slots.jsp");
        } catch(Exception e) {
            out.println("Error: " + e.getMessage());
        } finally {
            try { if(pstmt!=null) pstmt.close(); } catch(SQLException ex){}
            try { if(conn!=null) conn.close(); } catch(SQLException ex){}
        }
    }
%>
