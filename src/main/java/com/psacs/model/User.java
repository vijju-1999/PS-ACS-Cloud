package com.psacs.model;

import java.sql.Timestamp;

public class User {
    private int id;
    private String username;
    private String password;
    private String role; // DATA_OWNER, CLOUD_SERVER, USER
    private String domainType; // PSD, PUD
    private String email;
    private String publicKey;
    private Timestamp createdAt;

    public User() {}

    public User(int id, String username, String role, String domainType, String email) {
        this.id = id;
        this.username = username;
        this.role = role;
        this.domainType = domainType;
        this.email = email;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    
    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }
    
    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }
    
    public String getRole() { return role; }
    public void setRole(String role) { this.role = role; }
    
    public String getDomainType() { return domainType; }
    public void setDomainType(String domainType) { this.domainType = domainType; }
    
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    
    public String getPublicKey() { return publicKey; }
    public void setPublicKey(String publicKey) { this.publicKey = publicKey; }
    
    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }
}
