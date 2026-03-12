<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <title>Add Turf</title>
    <style>
        :root {
          --bg: #f5f7fa;
          --card: #ffffff;
          --primary: #2563eb;
          --muted: #6b7280;
          --success: #16a34a;
          --danger: #dc2626;
          --radius: 12px;
          --max-width: 780px;
          --gap: 16px;
          font-family: "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif;
        }

        * { box-sizing: border-box; margin: 0; padding: 0; }

        body {
          margin: 0;
          background: linear-gradient(135deg, #eef2ff, #f9fafb);
          color: #111827;
          display: flex;
          justify-content: center;
          align-items: flex-start;
          min-height: 100vh;
        }

        /* Navbar */
        .navbar {
          position: fixed;
          top: 0;
          left: 0;
          width: 100%;
          background: var(--primary);
          color: white;
          display: flex;
          justify-content: space-between;
          align-items: center;
          padding: 14px 24px;
          box-shadow: 0 3px 12px rgba(0,0,0,0.12);
          z-index: 1000;
        }

        .navbar h1 {
          font-size: 20px;
          font-weight: 600;
        }

        .navbar a {
          color: white;
          text-decoration: none;
          margin-left: 18px;
          font-size: 15px;
          transition: opacity 0.2s;
        }
        .navbar a:hover { opacity: 0.8; }

        /* Container */
        .container {
          margin-top: 90px;
          width: 100%;
          max-width: var(--max-width);
          background: var(--card);
          border-radius: var(--radius);
          padding: 32px;
          box-shadow: 0 8px 30px rgba(12, 30, 60, 0.08);
          border: 1px solid rgba(15, 40, 80, 0.06);
        }

        .container h2 {
          margin-bottom: 12px;
          font-size: 22px;
          font-weight: 600;
          color: #1f2937;
        }

        form {
          margin-top: 18px;
          display: grid;
          grid-template-columns: 1fr;
          gap: var(--gap);
        }

        label {
          font-size: 13px;
          color: var(--muted);
          margin-bottom: 6px;
          display: block;
        }

        input[type="text"],
        input[type="number"],
        textarea {
          width: 100%;
          padding: 10px 12px;
          border-radius: 8px;
          border: 1px solid #d1d5db;
          background: #f9fafb;
          font-size: 14px;
          outline: none;
          transition: box-shadow 0.15s, border-color 0.15s;
        }

        input:focus, textarea:focus {
          border-color: var(--primary);
          box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.2);
        }

        textarea {
          min-height: 90px;
          resize: vertical;
        }

        .small { max-width: 220px; }

        input[type="submit"] {
          cursor: pointer;
          padding: 12px 18px;
          border-radius: 10px;
          border: 0;
          background: linear-gradient(90deg, var(--primary), #1d4ed8);
          color: white;
          font-weight: 600;
          font-size: 15px;
          box-shadow: 0 6px 20px rgba(37, 99, 235, 0.25);
          transition: transform 0.1s ease, box-shadow 0.15s;
        }

        input[type="submit"]:hover { transform: translateY(-2px); }
        input[type="submit"]:active { transform: translateY(0); }

        .message {
          padding: 12px 14px;
          border-radius: 8px;
          font-size: 14px;
          margin-top: 16px;
        }

        .success { background: rgba(22,163,74,0.08); color: var(--success); border: 1px solid rgba(22,163,74,0.12); }
        .error { background: rgba(220,38,38,0.06); color: var(--danger); border: 1px solid rgba(220,38,38,0.08); }

        @media (min-width: 720px) {
          form {
            grid-template-columns: 1fr 1fr;
            gap: 18px;
          }
          .span-2 { grid-column: 1 / -1; }
          .actions { grid-column: 1 / -1; display: flex; justify-content: flex-end; }
        }
    </style>
</head>
<body>
  <!-- Navbar -->
  <div class="navbar">
    <h1>GreenSlot</h1>
    <div>
      <a href="owner_dashboard.jsp">Home</a>
      <a href="view_turf_owner.jsp">My Turfs</a>
      <a href="logout.jsp">Logout</a>
    </div>
  </div>

  <!-- Main Content -->
  <div class="container">
    <h2>Add Turf Details</h2>
    <form action="add_turf.jsp" method="post">
      <div>
        <label>Turf Name:</label>
        <input type="text" name="name" required>
      </div>

      <div>
        <label>Location:</label>
        <input type="text" name="location" required>
      </div>

      <div>
        <label>Price per Hour:</label>
        <input type="number" name="price_per_hour" required class="small">
      </div>

      <div>
        <label>Owner ID:</label>
        <input type="number" name="owner_id" required class="small">
      </div>

      <div class="span-2">
        <label>Facilities:</label>
        <textarea name="facilities"></textarea>
      </div>

      <div class="actions">
        <input type="submit" value="Add Turf">
      </div>
    </form>

    <%
        String name = request.getParameter("name");
        String location = request.getParameter("location");
        String priceStr = request.getParameter("price_per_hour");
        String facilities = request.getParameter("facilities");
        String ownerIdStr = request.getParameter("owner_id");

        if (name != null && location != null && priceStr != null && ownerIdStr != null) {
            int price = Integer.parseInt(priceStr);
            int ownerId = Integer.parseInt(ownerIdStr);

            Connection con = null;
            PreparedStatement ps = null;
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/greenslot", "root", "Riswana@123");

                String sql = "INSERT INTO turf (owner_id, name, location, price_per_hour, facilities) VALUES (?, ?, ?, ?, ?)";
                ps = con.prepareStatement(sql);
                ps.setInt(1, ownerId);
                ps.setString(2, name);
                ps.setString(3, location);
                ps.setInt(4, price);
                ps.setString(5, facilities);

                int result = ps.executeUpdate();
                if (result > 0) {
                    out.println("<div class='message success'>Turf added successfully!</div>");
                } else {
                    out.println("<div class='message error'>Failed to add turf!</div>");
                }

            } catch (Exception e) {
                out.println("<div class='message error'>Error: " + e.getMessage() + "</div>");
            } finally {
                if (ps != null) try { ps.close(); } catch (Exception ex) {}
                if (con != null) try { con.close(); } catch (Exception ex) {}
            }
        }
    %>
  </div>
</body>
</html>
