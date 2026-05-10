package com.hrms.model;

import java.sql.Timestamp;

public class Notification {
    private int id;
    private String message;
    private String type;
    private Timestamp createdAt;

    public Notification() {}

    public Notification(int id, String message, String type, Timestamp createdAt) {
        this.id = id;
        this.message = message;
        this.type = type;
        this.createdAt = createdAt;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getMessage() { return message; }
    public void setMessage(String message) { this.message = message; }

    public String getType() { return type; }
    public void setType(String type) { this.type = type; }

    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }
}
