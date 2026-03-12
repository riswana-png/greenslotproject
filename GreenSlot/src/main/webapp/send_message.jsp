<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    String message = "";
    if(request.getMethod().equalsIgnoreCase("POST")) {
        String sender = request.getParameter("sender");
        String receiver = request.getParameter("receiver");
        String msgText = request.getParameter("message");

        Connection conn = null;
        PreparedStatement ps = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/greenslot", "root", "Riswana@123");

            String sql = "INSERT INTO messages (sender, receiver, message, sent_date) VALUES (?, ?, ?, NOW())";
            ps = conn.prepareStatement(sql);
            ps.setString(1, sender);
            ps.setString(2, receiver);
            ps.setString(3, msgText);

            int rows = ps.executeUpdate();
            if(rows > 0){
                message = "Message sent successfully!";
            } else {
                message = "Failed to send message.";
            }

        } catch(Exception e){
            message = "Error: " + e.getMessage();
        } finally {
            if(ps != null) ps.close();
            if(conn != null) conn.close();
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Send Message</title>
    <style>
        body { font-family: 'Segoe UI', sans-serif; background: #f0f4f7; padding: 20px; }
        .container { max-width: 500px; margin: 50px auto; background: white; padding: 30px; border-radius: 12px; box-shadow: 0 4px 15px rgba(0,0,0,0.1);}
        input, textarea { width: 100%; padding: 10px; margin: 8px 0; border-radius: 6px; border: 1px solid #ccc; }
        button { background-color: #007BFF; color: white; padding: 10px 20px; border: none; border-radius: 6px; cursor: pointer; }
        button:hover { background-color: #0056b3; }
        .message { margin-top: 15px; color: green; }
    </style>
</head>
<body>
    <div class="container">
        <h2>Send Message</h2>
        <form method="post" action="send_message.jsp">
            <label for="sender">Your Name:</label>
            <input type="text" name="sender" id="sender" required>

            <label for="receiver">Receiver:</label>
            <input type="text" name="receiver" id="receiver" required>

            <label for="message">Message:</label>
            <textarea name="message" id="message" rows="5" required></textarea>

            <button type="submit">Send</button>
        </form>
        <div class="message"><%= message %></div>
    </div>
</body>
</html>
