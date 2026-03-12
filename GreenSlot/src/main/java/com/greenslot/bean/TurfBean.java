package com.greenslot.bean;

public class TurfBean {
    private int turf_id;
    private int owner_id;
    private String name;
    private String location;
    private int price_per_hour;
    private String facilities;

    // Default constructor
    public TurfBean() {}

    // Constructor with basic fields
    public TurfBean(int turf_id, String name, String location) {
        this.turf_id = turf_id;
        this.name = name;
        this.location = location;
    }

    // Getter and Setter for turf_id
    public int getTurf_id() {
        return turf_id;
    }
    public void setTurf_id(int turf_id) {
        this.turf_id = turf_id;
    }

    // Getter and Setter for owner_id
    public int getOwner_id() {
        return owner_id;
    }
    public void setOwner_id(int owner_id) {
        this.owner_id = owner_id;
    }

    // Getter and Setter for name
    public String getName() {
        return name;
    }
    public void setName(String name) {
        this.name = name;
    }

    // Getter and Setter for location
    public String getLocation() {
        return location;
    }
    public void setLocation(String location) {
        this.location = location;
    }

    // Getter and Setter for price_per_hour
    public int getPrice_per_hour() {
        return price_per_hour;
    }
    public void setPrice_per_hour(int price_per_hour) {
        this.price_per_hour = price_per_hour;
    }

    // Getter and Setter for facilities
    public String getFacilities() {
        return facilities;
    }
    public void setFacilities(String facilities) {
        this.facilities = facilities;
    }
}
