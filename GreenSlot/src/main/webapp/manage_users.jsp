<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    // Check if admin is logged in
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
    <title>Manage Users - GreenSlot</title>
    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f5f5f5;
        }

        .dashboard {
            display: grid;
            grid-template-areas:
                "header header"
                "sidebar main";
            grid-template-columns: 250px 1fr;
            grid-template-rows: 70px 1fr;
            height: 100vh;
        }

        .header {
            grid-area: header;
            background: #4CAF50;
            color: white;
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 20px;
            font-size: 20px;
            font-weight: bold;
        }

        .sidebar {
            grid-area: sidebar;
            background: #2E7D32;
            display: flex;
            flex-direction: column;
            padding: 20px;
        }

        .sidebar a {
            text-decoration: none;
            color: white;
            padding: 10px;
            margin: 5px 0;
            border-radius: 5px;
            font-weight: bold;
            transition: background 0.3s;
        }

        .sidebar a:hover {
            background: #4CAF50;
        }

        .main {
            grid-area: main;
            padding: 20px;
            overflow-y: auto;
        }

        h2 {
            color: #2E7D32;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            background: white;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }

        th, td {
            padding: 12px 15px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }

        th {
            background: #4CAF50;
            color: white;
        }

        tr:hover {
            background-color: #e8f5e9;
        }

        .action-btn {
            padding: 6px 12px;
            margin-right: 5px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            color: white;
        }

        .edit-btn {
            background-color: #1976D2;
        }

        .delete-btn {
            background-color: #D32F2F;
        }

        .utype-customer {
            color: #1976D2;
            font-weight: bold;
        }

        .utype-turfowner {
            color: #D32F2F;
            font-weight: bold;
        }
    </style>
</head>
<body>
    <div class="dashboard">
        <div class="header">
            <div>Admin Dashboard</div>
            <div>Welcome, <b><%= adminName %></b></div>
        </div>

        <div class="sidebar">
            <!-- ✅ Only show Home -->
            <a href="admin_dashboard.jsp">Home</a>
        </div>

        <div class="main">
            <h2>All Registered Users</h2>

            <table>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>User Type</th>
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
                        String sql = "SELECT * FROM users";
                        rs = stmt.executeQuery(sql);
                        while(rs.next()) {
                            int id = rs.getInt("users_id");
                            String name = rs.getString("name");
                            String email = rs.getString("email");
                            String utype = rs.getString("role");
                %>
                <tr>
                    <td><%= id %></td>
                    <td><%= name %></td>
                    <td><%= email %></td>
                    <td class="<%= "Customer".equalsIgnoreCase(utype) ? "utype-customer" : "utype-turfowner" %>">
                        <%= utype %>
                    </td>
                    <td>
                       
                        <a href="delete_user.jsp?users_id=<%= id %>" onclick="return confirm('Are you sure you want to delete this user?');">
                            <button class="action-btn delete-btn">Delete</button>
                        </a>
                    </td>
                </tr>
                <%
                        }
                    } catch(Exception e) {
                        out.println("Error: " + e.getMessage());
                    } finally {
                        if(rs != null) rs.close();
                        if(stmt != null) stmt.close();
                        if(conn != null) conn.close();
                    }
                %>
            </table>
        </div>
    </div>
</body>
</html>
