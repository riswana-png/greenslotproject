package com.greenslot.dao;

import java.sql.*;

import com.greenslot.bean.UserBean;

public class UserDAO {
    
    private Connection getConnection() throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/greenslot?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC",
            "root", "Riswana@123" // change to your DB username/password
        );
    }

    // Login method using email + password
    public UserBean login(String email, String password) {
        UserBean user = null;
        try (Connection con = getConnection()) {
            String sql = "SELECT * FROM users WHERE email=? AND password=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, email);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                user = new UserBean();
                user.setUsersId(rs.getInt("users_id"));
                user.setName(rs.getString("name"));
                user.setEmail(rs.getString("email"));
                user.setPassword(rs.getString("password"));
                user.setRole(rs.getString("role"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return user;
    }
}
