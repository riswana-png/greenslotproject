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

    // DB connection
    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/greenslot", "root", "Riswana@123");

        String sql = "SELECT turf_id, name, location, price_per_hour, status FROM turf WHERE owner_id=?";
        ps = conn.prepareStatement(sql);
        ps.setInt(1, ownerId);
        rs = ps.executeQuery();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Turfs</title>
    <style>
        /* Navbar styles */
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f5f5f5;
        }
        .navbar {
            background-color: #4CAF50;
            overflow: hidden;
        }
        .navbar a {
            float: left;
            display: block;
            color: white;
            text-align: center;
            padding: 14px 20px;
            text-decoration: none;
            font-weight: bold;
        }
        .navbar a:hover {
            background-color: #45a049;
        }

        /* Table styles */
        table {
            width: 90%;
            margin: 20px auto;
            border-collapse: collapse;
            text-align: left;
            background-color: white;
        }
        th, td {
            padding: 12px;
            border: 1px solid #ccc;
        }
        th {
            background-color: #4CAF50;
            color: white;
        }
        tr:nth-child(even){background-color: #f2f2f2;}
        h2 {
            text-align: center;
            margin-top: 20px;
        }
    </style>
</head>
<body>
    <!-- Navbar -->
    <div class="navbar">
        <a href="owner_dashboard.jsp">Home</a>
        <a href="add_turf.jsp">Add Turf</a>
        <a href="view_turf_owner.jsp">My Turfs</a>
        <a href="logout.jsp">Logout</a>
    </div>

    <h2>My Turfs</h2>
    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Location</th>
            <th>Price_per_hour</th>
            <th>Status</th>
            <th>Action</th>
        </tr>
        <%
            while(rs.next()) {
        %>
        <tr>
            <td><%= rs.getInt("turf_id") %></td>
            <td><%= rs.getString("name") %></td>
            <td><%= rs.getString("location") %></td>
            <td><%= rs.getDouble("price_per_hour") %></td>
            <td><%= rs.getString("status") %></td>
            <td>
                <a href="edit_turf.jsp?turf_id=<%= rs.getInt("turf_id") %>">Edit</a> |
                <a href="delete_turf.jsp?turf_id=<%= rs.getInt("turf_id") %>" onclick="return confirm('Are you sure?')">Delete</a>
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
