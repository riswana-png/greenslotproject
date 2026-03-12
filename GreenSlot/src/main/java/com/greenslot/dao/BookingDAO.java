package com.greenslot.dao;

import com.greenslot.bean.BookingBean;
import java.sql.*;

public class BookingDAO {

    private String url = "jdbc:mysql://localhost:3306/greenslot?useSSL=false&allowPublicKeyRetrieval=true";
    private String user = "root";
    private String password = "Riswana@123";

    public BookingDAO() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
    }

    public boolean addBooking(BookingBean booking) {
        boolean status = false;

        String checkQuery = "SELECT COUNT(*) FROM bookings WHERE turf_id=? AND booking_date=? AND time_slot=?";
        String insertQuery = "INSERT INTO bookings (users_id, customer_id, turf_id, booking_date, time_slot, status) VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection conn = DriverManager.getConnection(url, user, password)) {

            // Check if slot already booked
            try (PreparedStatement psCheck = conn.prepareStatement(checkQuery)) {
                psCheck.setInt(1, booking.getTurf_id());
                psCheck.setDate(2, booking.getBooking_date());
                psCheck.setString(3, booking.getTime_slot());
                try (ResultSet rs = psCheck.executeQuery()) {
                    if (rs.next() && rs.getInt(1) > 0) {
                        return false; // slot already booked
                    }
                }
            }

            // Insert booking
            try (PreparedStatement psInsert = conn.prepareStatement(insertQuery, Statement.RETURN_GENERATED_KEYS)) {
                psInsert.setInt(1, booking.getUsers_id());
                psInsert.setInt(2, booking.getCustomer_id());
                psInsert.setInt(3, booking.getTurf_id());
                psInsert.setDate(4, booking.getBooking_date());
                psInsert.setString(5, booking.getTime_slot());
                psInsert.setString(6, booking.getStatus());

                int rows = psInsert.executeUpdate();
                if (rows > 0) {
                    try (ResultSet rsKeys = psInsert.getGeneratedKeys()) {
                        if (rsKeys.next()) booking.setBooking_id(rsKeys.getInt(1));
                    }
                    status = true;
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
            status = false;
        }

        return status;
    }
}
