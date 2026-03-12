package com.greenslot.bean;

import java.sql.Date;

public class PaymentBean {

    private int payment_id;
    private int booking_id;
    private double amount;
    private Date payment_date;
    private String payment_status;

    // Default constructor
    public PaymentBean() {}

    // Constructor with fields
    public PaymentBean(int payment_id, int booking_id, double amount, Date payment_date, String payment_status) {
        this.payment_id = payment_id;
        this.booking_id = booking_id;
        this.amount = amount;
        this.payment_date = payment_date;
        this.payment_status = payment_status;
    }

    // Getters and Setters
    public int getPayment_id() {
        return payment_id;
    }
    public void setPayment_id(int payment_id) {
        this.payment_id = payment_id;
    }

    public int getBooking_id() {
        return booking_id;
    }
    public void setBooking_id(int booking_id) {
        this.booking_id = booking_id;
    }

    public double getAmount() {
        return amount;
    }
    public void setAmount(double amount) {
        this.amount = amount;
    }

    public Date getPayment_date() {
        return payment_date;
    }
    public void setPayment_date(Date payment_date) {
        this.payment_date = payment_date;
    }

    public String getPayment_status() {
        return payment_status;
    }
    public void setPayment_status(String payment_status) {
        this.payment_status = payment_status;
    }
}
