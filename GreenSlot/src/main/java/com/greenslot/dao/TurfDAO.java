package com.greenslot.dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import com.greenslot.bean.TurfBean;

public class TurfDAO {

    private Connection conn;

    // Constructor: establish DB connection
    public TurfDAO() {
        try {
            // 1. Load JDBC driver
            Class.forName("com.mysql.cj.jdbc.Driver"); // MySQL 8+

            // 2. Connect to DB
            String url = "jdbc:mysql://localhost:3306/greenslot"; // Replace 'greenslot' with your DB name
            String username = "root";   // Your DB username
            String password = "Riswana@123";   // Your DB password
            conn = DriverManager.getConnection(url, username, password);

        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
    }

    // Add new turf
    public boolean addTurf(TurfBean turf) {
        boolean result = false;
        String sql = "INSERT INTO turf(owner_id, name, location, price_per_hour, facilities) VALUES (?, ?, ?, ?, ?)";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, turf.getOwner_id());
            ps.setString(2, turf.getName());
            ps.setString(3, turf.getLocation());
            ps.setInt(4, turf.getPrice_per_hour());
            ps.setString(5, turf.getFacilities());

            int i = ps.executeUpdate();
            result = (i > 0);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return result;
    }

    // Update existing turf
    public boolean updateTurf(TurfBean turf) {
        boolean result = false;
        String sql = "UPDATE turf SET name=?, location=?, price_per_hour=?, facilities=? WHERE turf_id=?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, turf.getName());
            ps.setString(2, turf.getLocation());
            ps.setInt(3, turf.getPrice_per_hour());
            ps.setString(4, turf.getFacilities());
            ps.setInt(5, turf.getTurf_id());

            int i = ps.executeUpdate();
            result = (i > 0);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return result;
    }

    // Delete turf
    public boolean deleteTurf(int turf_id) {
        boolean result = false;
        String sql = "DELETE FROM turf WHERE turf_id=?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, turf_id);
            int i = ps.executeUpdate();
            result = (i > 0);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return result;
    }

    // Get turf by ID
    public TurfBean getTurfById(int turf_id) {
        TurfBean turf = null;
        String sql = "SELECT * FROM turf WHERE turf_id=?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, turf_id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                turf = new TurfBean();
                turf.setTurf_id(rs.getInt("turf_id"));
                turf.setOwner_id(rs.getInt("owner_id"));
                turf.setName(rs.getString("name"));
                turf.setLocation(rs.getString("location"));
                turf.setPrice_per_hour(rs.getInt("price_per_hour"));
                turf.setFacilities(rs.getString("facilities"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return turf;
    }

    // Get all turfs
    public List<TurfBean> getAllTurfs() {
        List<TurfBean> list = new ArrayList<>();
        String sql = "SELECT * FROM turf";
        try (Statement st = conn.createStatement(); ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                TurfBean turf = new TurfBean();
                turf.setTurf_id(rs.getInt("turf_id"));
                turf.setOwner_id(rs.getInt("owner_id"));
                turf.setName(rs.getString("name"));
                turf.setLocation(rs.getString("location"));
                turf.setPrice_per_hour(rs.getInt("price_per_hour"));
                turf.setFacilities(rs.getString("facilities"));
                list.add(turf);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    // Close connection (optional)
    public void closeConnection() {
        try {
            if (conn != null && !conn.isClosed())
                conn.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
