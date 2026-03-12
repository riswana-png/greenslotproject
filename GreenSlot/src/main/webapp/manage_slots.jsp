<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    // ✅ Check if admin is logged in
    String role = (String) session.getAttribute("utype");
    if (role == null || !"Admin".equalsIgnoreCase(role)) {
        response.sendRedirect("login.jsp");
        return;
    }
    String adminName = (String) session.getAttribute("uname");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Turfs - GreenSlot</title>
    <style>
        body { margin: 0; font-family: Arial, sans-serif; background: #f5f5f5; }
        .dashboard { display: grid; grid-template-areas: "header header" "sidebar main"; grid-template-columns: 250px 1fr; grid-template-rows: 70px 1fr; height: 100vh; }
        .header { grid-area: header; background: #4CAF50; color: white; display:flex; align-items:center; justify-content:space-between; padding: 0 20px; font-size:20px; font-weight:bold; }
        .sidebar { grid-area: sidebar; background: #2E7D32; display:flex; flex-direction:column; padding:20px; }
        .sidebar a { text-decoration:none; color:white; padding:10px; margin:5px 0; border-radius:5px; font-weight:bold; transition:background .3s; }
        .sidebar a:hover { background:#4CAF50; }
        .main { grid-area: main; padding:20px; overflow-y:auto; }
        h2 { color:#2E7D32; }
        table { width:100%; border-collapse:collapse; margin-top:20px; background:white; box-shadow:0 2px 5px rgba(0,0,0,0.1); }
        th, td { padding:12px 15px; text-align:left; border-bottom:1px solid #ddd; }
        th { background:#4CAF50; color:white; }
        tr:hover { background-color:#e8f5e9; }
        .action-btn { padding:6px 12px; margin-right:5px; border:none; border-radius:5px; cursor:pointer; color:white; }
        .approve-btn { background-color:#1976D2; }
        .reject-btn { background-color:#D32F2F; }
    </style>
</head>
<body>
    <div class="dashboard">
        <div class="header">
            <div>Admin Dashboard</div>
            <div>Welcome, <b><%= adminName %></b></div>
        </div>

        <div class="sidebar">
            <a href="admin_dashboard.jsp">Home</a>
        </div>

        <div class="main">
            <h2>All Turfs</h2>

            <table>
                <tr>
                    <th>Turf ID</th>
                    <th>Owner ID</th>
                    <th>Turf Name</th>
                    <th>Location</th>
                    <th>Price</th>
                    <th>Facilities</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>
                <%
                    Connection conn = null;
                    Statement stmt = null;
                    ResultSet rs = null;
                    try {
                        Class.forName("com.mysql.cj.jdbc.Driver");
                        conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/greenslot", "root", "Riswana@123");
                        stmt = conn.createStatement();

                        String sql = "SELECT turf_id, owner_id, name, location, price_per_hour, facilities, status FROM turf";
                        rs = stmt.executeQuery(sql);

                        while(rs.next()) {
                            int turfId = rs.getInt("turf_id");
                            int ownerId = rs.getInt("owner_id");
                            String turfName = rs.getString("name");
                            String location = rs.getString("location");
                            double price = rs.getDouble("price_per_hour");
                            String facilities = rs.getString("facilities");
                            String status = rs.getString("status");
                %>
                <tr>
                    <td><%= turfId %></td>
                    <td><%= ownerId %></td>
                    <td><%= turfName %></td>
                    <td><%= location %></td>
                    <td><%= price %></td>
                    <td><%= facilities %></td>
                    <td><%= status %></td>
                    <td>
                        <% if("Pending".equalsIgnoreCase(status)) { %>
                            <form action="updateTurfStatus.jsp" method="post" style="display:inline;">
                                <input type="hidden" name="turf_id" value="<%= turfId %>">
                                <input type="hidden" name="action" value="approve">
                                <button type="submit" class="action-btn approve-btn">Approve</button>
                            </form>
                            <form action="updateTurfStatus.jsp" method="post" style="display:inline;">
                                <input type="hidden" name="turf_id" value="<%= turfId %>">
                                <input type="hidden" name="action" value="reject">
                                <button type="submit" class="action-btn reject-btn">Reject</button>
                            </form>
                        <% } else { %>
                            <span><%= status %></span>
                        <% } %>
                    </td>
                </tr>
                <%
                        }
                    } catch(Exception e) {
                        out.println("Error: " + e.getMessage());
                    } finally {
                        try { if (rs != null) rs.close(); } catch(SQLException ex) {}
                        try { if (stmt != null) stmt.close(); } catch(SQLException ex) {}
                        try { if (conn != null) conn.close(); } catch(SQLException ex) {}
                    }
                %>
            </table>
        </div>
    </div>
</body>
</html>
