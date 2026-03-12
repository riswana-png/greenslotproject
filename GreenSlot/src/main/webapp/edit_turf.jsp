<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <title>Edit Turf</title>
    <style>
        body {
            font-family: "Segoe UI", Roboto, Arial, sans-serif;
            background: #f6f8fb;
            margin: 0;
            padding: 32px;
            display: flex;
            justify-content: center;
        }
        .container {
            width: 100%;
            max-width: 600px;
            background: #fff;
            padding: 24px;
            border-radius: 10px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.08);
        }
        h2 {
            margin-top: 0;
            margin-bottom: 20px;
            color: #0f62fe;
            font-size: 22px;
        }
        label {
            display: block;
            margin-top: 12px;
            font-weight: 500;
        }
        input, textarea {
            width: 100%;
            padding: 10px;
            margin-top: 6px;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-size: 14px;
        }
        .btn {
            margin-top: 20px;
            padding: 10px 16px;
            border: none;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 500;
            cursor: pointer;
        }
        .btn-save {
            background: #2563eb;
            color: white;
        }
        .btn-save:hover { background: #1d4ed8; }
        .btn-cancel {
            background: #6b7280;
            color: white;
            margin-left: 10px;
        }
        .btn-cancel:hover { background: #4b5563; }
    </style>
</head>
<body>
<div class="container">
    <h2>Edit Turf</h2>

    <%
        String turfId = request.getParameter("turf_id");
        String name = "", location = "", facilities = "";
        int price = 0;

        if ("POST".equalsIgnoreCase(request.getMethod())) {
            // ✅ Update turf
            name = request.getParameter("name");
            location = request.getParameter("location");
            facilities = request.getParameter("facilities");
            price = Integer.parseInt(request.getParameter("price_per_hour"));

            Connection con = null;
            PreparedStatement ps = null;
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/greenslot", "root", "Riswana@123");

                String sql = "UPDATE turf SET name=?, location=?, price_per_hour=?, facilities=? WHERE turf_id=?";
                ps = con.prepareStatement(sql);
                ps.setString(1, name);
                ps.setString(2, location);
                ps.setInt(3, price);
                ps.setString(4, facilities);
                ps.setInt(5, Integer.parseInt(turfId));

                int rows = ps.executeUpdate();
                if (rows > 0) {
                    response.sendRedirect("view_turf_owner.jsp"); // ✅ back to list after update
                } else {
                    out.println("<p style='color:red'>Update failed.</p>");
                }
            } catch (Exception e) {
                out.println("<p style='color:red'>Error: " + e.getMessage() + "</p>");
            } finally {
                if (ps != null) try { ps.close(); } catch (Exception ex) {}
                if (con != null) try { con.close(); } catch (Exception ex) {}
            }
        } else {
            // ✅ Load turf details
            Connection con = null;
            PreparedStatement ps = null;
            ResultSet rs = null;
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/greenslot", "root", "Riswana@123");

                String sql = "SELECT * FROM turf WHERE turf_id=?";
                ps = con.prepareStatement(sql);
                ps.setInt(1, Integer.parseInt(turfId));
                rs = ps.executeQuery();

                if (rs.next()) {
                    name = rs.getString("name");
                    location = rs.getString("location");
                    price = rs.getInt("price_per_hour");
                    facilities = rs.getString("facilities");
                } else {
                    out.println("<p style='color:red'>Turf not found!</p>");
                }
            } catch (Exception e) {
                out.println("<p style='color:red'>Error: " + e.getMessage() + "</p>");
            } finally {
                if (rs != null) try { rs.close(); } catch (Exception ex) {}
                if (ps != null) try { ps.close(); } catch (Exception ex) {}
                if (con != null) try { con.close(); } catch (Exception ex) {}
            }
        }
    %>

    <!-- Turf Edit Form -->
    <form method="post">
        <input type="hidden" name="turf_id" value="<%= turfId %>">

        <label for="name">Turf Name:</label>
        <input type="text" name="name" value="<%= name %>" required>

        <label for="location">Location:</label>
        <input type="text" name="location" value="<%= location %>" required>

        <label for="price_per_hour">Price per Hour:</label>
        <input type="number" name="price_per_hour" value="<%= price %>" required>

        <label for="facilities">Facilities:</label>
        <textarea name="facilities" rows="3"><%= facilities %></textarea>

        <button type="submit" class="btn btn-save">Save Changes</button>
        <a href="view_turf_owner.jsp" class="btn btn-cancel">Cancel</a>
    </form>
</div>
</body>
</html>
