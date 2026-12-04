package com.rbac.model;

import java.sql.Timestamp;

public class AuditLog {
    private int id;
    private String username;
    private String action;
    private String ipAddress;
    private Timestamp createdAt;

    public AuditLog(int id, String username, String action, String ipAddress, Timestamp createdAt) {
        this.id = id;
        this.username = username;
        this.action = action;
        this.ipAddress = ipAddress;
        this.createdAt = createdAt;
    }

    public int getId() { return id; }
    public String getUsername() { return username; }
    public String getAction() { return action; }
    public String getIpAddress() { return ipAddress; }
    public Timestamp getCreatedAt() { return createdAt; }
}