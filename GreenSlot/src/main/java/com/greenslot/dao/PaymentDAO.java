package com.greenslot.dao;

import com.greenslot.bean.PaymentBean;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PaymentDAO {

    private Connection conn;

    // Constructor: establish DB connection
    public PaymentDAO() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            String url = "jdbc:mysql://localhost:3306/greenslot";
            String username = "root";
            String password = "Riswana@123";
            conn = DriverManager.getConnection(url, username, password);
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
    }

    // Add new payment
    public boolean addPayment(PaymentBean payment) {
        boolean result = false;
        String sql = "INSERT INTO payments(booking_id, amount, payment_date, payment_status) VALUES (?, ?, ?, ?)";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, payment.getBooking_id());
            ps.setDouble(2, payment.getAmount());
            ps.setDate(3, payment.getPayment_date());
            ps.setString(4, payment.getPayment_status());

            int i = ps.executeUpdate();
            result = (i > 0);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return result;
    }

    // Get payment by ID
    public PaymentBean getPaymentById(int payment_id) {
        PaymentBean payment = null;
        String sql = "SELECT * FROM payments WHERE payment_id=?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, payment_id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                payment = new PaymentBean();
                payment.setPayment_id(rs.getInt("payment_id"));
                payment.setBooking_id(rs.getInt("booking_id"));
                payment.setAmount(rs.getDouble("amount"));
                payment.setPayment_date(rs.getDate("payment_date"));
                payment.setPayment_status(rs.getString("payment_status"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return payment;
    }

    // Get all payments
    public List<PaymentBean> getAllPayments() {
        List<PaymentBean> list = new ArrayList<>();
        String sql = "SELECT * FROM payments";
        try (Statement st = conn.createStatement(); ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                PaymentBean payment = new PaymentBean();
                payment.setPayment_id(rs.getInt("payment_id"));
                payment.setBooking_id(rs.getInt("booking_id"));
                payment.setAmount(rs.getDouble("amount"));
                payment.setPayment_date(rs.getDate("payment_date"));
                payment.setPayment_status(rs.getString("payment_status"));
                list.add(payment);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    // Update payment status
    public boolean updatePaymentStatus(int payment_id, String status) {
        boolean result = false;
        String sql = "UPDATE payments SET payment_status=? WHERE payment_id=?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, payment_id);
            int i = ps.executeUpdate();
            result = (i > 0);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return result;
    }

    // Delete payment
    public boolean deletePayment(int payment_id) {
        boolean result = false;
        String sql = "DELETE FROM payments WHERE payment_id=?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, payment_id);
            int i = ps.executeUpdate();
            result = (i > 0);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return result;
    }
}
