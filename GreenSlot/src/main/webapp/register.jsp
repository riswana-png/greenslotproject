<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    String message = "";
    String msgColor = "red"; // default color for error
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String uname = request.getParameter("name");
        String email = request.getParameter("email");
        String pass = request.getParameter("password");
        String role = request.getParameter("role");

        Connection conn = null;
        PreparedStatement ps = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/greenslot", "root", "Riswana@123");

            String sql = "INSERT INTO users (name, email, password, role) VALUES (?, ?, ?, ?)";
            ps = conn.prepareStatement(sql);
            ps.setString(1, uname);
            ps.setString(2, email);
            ps.setString(3, pass);
            ps.setString(4, role);

            int row = ps.executeUpdate();
            if (row > 0) {
                message = "Registration successful! <a href='login.jsp'>Login here</a>";
                msgColor = "green";
            } else {
                message = "Something went wrong. Please try again.";
            }

        } catch(Exception e) {
            message = "Error: " + e.getMessage();
        } finally {
            try { if (ps != null) ps.close(); } catch(SQLException ex) {}
            try { if (conn != null) conn.close(); } catch(SQLException ex) {}
        }
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Register - GreenSlot</title>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap');

        body {
            font-family: 'Roboto', sans-serif;
            background: linear-gradient(135deg, #81c784, #66bb6a);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }

        .container {
            background: #fff;
            padding: 40px 30px;
            border-radius: 15px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.2);
            width: 380px;
            transition: transform 0.3s ease;
        }

        .container:hover {
            transform: translateY(-5px);
        }

        h2 {
            text-align: center;
            color: #2e7d32;
            margin-bottom: 25px;
            font-weight: 700;
        }

        input, select {
            width: 100%;
            padding: 12px 15px;
            margin: 10px 0;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 14px;
            transition: all 0.3s ease;
        }

        input:focus, select:focus {
            border-color: #4caf50;
            box-shadow: 0 0 5px rgba(76, 175, 80, 0.4);
            outline: none;
        }

        button {
            width: 100%;
            padding: 12px;
            margin-top: 15px;
            background: linear-gradient(to right, #4caf50, #388e3c);
            border: none;
            color: #fff;
            font-size: 16px;
            font-weight: 500;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        button:hover {
            background: linear-gradient(to right, #388e3c, #2e7d32);
            transform: translateY(-2px);
        }

        .msg {
            margin-top: 15px;
            text-align: center;
            font-size: 14px;
            color: <%= msgColor %>;
        }

        a {
            color: #2e7d32;
            text-decoration: none;
            font-weight: 500;
        }

        a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Register</h2>
        <form method="post">
            <input type="text" name="name" placeholder="Enter Username" required>
            <input type="email" name="email" placeholder="Enter Email" required>
            <input type="password" name="password" placeholder="Enter Password" required>
            <select name="role" required>
                <option value="">-- Select Role --</option>
                <option value="Customer">Customer</option>
                <option value="Vendor">Owner</option>
            </select>
            <button type="submit">Register</button>
        </form>
        <div class="msg"><%= message %></div>
    </div>
</body>
</html>
