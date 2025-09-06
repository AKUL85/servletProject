package com.coursemanagement.model;

import org.bson.Document;
import org.bson.types.ObjectId;

public class User {
    private String id;
    private String username;
    private String password;
    private String email;
    private String fullName;
    private String role; // ADMIN, TEACHER, STUDENT
    
    public User() {}
    
    public User(String id, String username, String password, String email, String fullName, String role) {
        this.id = id;
        this.username = username;
        this.password = password;
        this.email = email;
        this.fullName = fullName;
        this.role = role;
    }
    
    // Constructor from MongoDB Document
    public User(Document doc) {
        this.id = doc.getObjectId("_id").toString();
        this.username = doc.getString("username");
        this.password = doc.getString("password");
        this.email = doc.getString("email");
        this.fullName = doc.getString("fullName");
        this.role = doc.getString("role");
    }
    
    // Convert to MongoDB Document
    public Document toDocument() {
        Document doc = new Document();
        if (id != null && !id.isEmpty()) {
            doc.append("_id", new ObjectId(id));
        }
        doc.append("username", username)
           .append("password", password)
           .append("email", email)
           .append("fullName", fullName)
           .append("role", role)
           .append("createdAt", new java.util.Date());
        return doc;
    }
    
    // Getters and Setters
    public String getId() { return id; }
    public void setId(String id) { this.id = id; }
    
    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }
    
    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }
    
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    
    public String getFullName() { return fullName; }
    public void setFullName(String fullName) { this.fullName = fullName; }
    
    public String getRole() { return role; }
    public void setRole(String role) { this.role = role; }
}