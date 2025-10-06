package com.code.entity;

import java.sql.Timestamp;

public class User {
    private int userId;
    private String username;
    private String password;
    private String phoneNumber;
    private String email;
    private String fullAddress;
    private Timestamp createdAt;

    public User() {}

    public User(String username, String password, String phoneNumber, String email, String fullAddress) {
        this.username = username;
        this.password = password;
        this.phoneNumber = phoneNumber;
        this.email = email;
        this.fullAddress = fullAddress;
    }

    public User(int userId, String username, String password, String phoneNumber, String email, String fullAddress, Timestamp createdAt) {
        this.userId = userId;
        this.username = username;
        this.password = password;
        this.phoneNumber = phoneNumber;
        this.email = email;
        this.fullAddress = fullAddress;
        this.createdAt = createdAt;
    }


    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }

    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }

    public String getPhoneNumber() { return phoneNumber; }
    public void setPhoneNumber(String phoneNumber) { this.phoneNumber = phoneNumber; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getFullAddress() { return fullAddress; }
    public void setFullAddress(String fullAddress) { this.fullAddress = fullAddress; }

    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }
}
