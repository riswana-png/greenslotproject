package com.greenslot.bean;

import java.sql.Date;

public class BookingBean {
    private int booking_id;
    private int users_id;
    private int customer_id;
    private int turf_id;
    private Date booking_date;
    private String time_slot;
    private String status;

    // ✅ New field
    private String turf_name;

    // Existing getters/setters...
    public int getBooking_id() {
        return booking_id;
    }
    public void setBooking_id(int booking_id) {
        this.booking_id = booking_id;
    }

    public int getUsers_id() {
        return users_id;
    }
    public void setUsers_id(int users_id) {
        this.users_id = users_id;
    }

    public int getCustomer_id() {
        return customer_id;
    }
    public void setCustomer_id(int customer_id) {
        this.customer_id = customer_id;
    }

    public int getTurf_id() {
        return turf_id;
    }
    public void setTurf_id(int turf_id) {
        this.turf_id = turf_id;
    }

    public Date getBooking_date() {
        return booking_date;
    }
    public void setBooking_date(Date booking_date) {
        this.booking_date = booking_date;
    }

    public String getTime_slot() {
        return time_slot;
    }
    public void setTime_slot(String time_slot) {
        this.time_slot = time_slot;
    }

    public String getStatus() {
        return status;
    }
    public void setStatus(String status) {
        this.status = status;
    }

    // ✅ Turf name getter & setter
    public String getTurf_name() {
        return turf_name;
    }
    public void setTurf_name(String turf_name) {
        this.turf_name = turf_name;
    }
}
