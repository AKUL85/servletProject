package com.coursemanagement.model;

import org.bson.Document;
import org.bson.types.ObjectId;

public class Course {
    private String id;
    private String name;
    private String description;
    private String teacherId;
    private String teacherName;
    private int credits;
    private String schedule;
    
    public Course() {}
    
    public Course(String id, String name, String description, String teacherId, String teacherName, int credits, String schedule) {
        this.id = id;
        this.name = name;
        this.description = description;
        this.teacherId = teacherId;
        this.teacherName = teacherName;
        this.credits = credits;
        this.schedule = schedule;
    }
    
    // Constructor from MongoDB Document
    public Course(Document doc) {
        this.id = doc.getObjectId("_id").toString();
        this.name = doc.getString("name");
        this.description = doc.getString("description");
        this.teacherId = doc.getString("teacherId");
        this.teacherName = doc.getString("teacherName");
        this.credits = doc.getInteger("credits", 3);
        this.schedule = doc.getString("schedule");
    }
    
    // Convert to MongoDB Document
    public Document toDocument() {
        Document doc = new Document();
        if (id != null && !id.isEmpty()) {
            doc.append("_id", new ObjectId(id));
        }
        doc.append("name", name)
           .append("description", description)
           .append("teacherId", teacherId)
           .append("teacherName", teacherName)
           .append("credits", credits)
           .append("schedule", schedule)
           .append("createdAt", new java.util.Date());
        return doc;
    }
    
    // Getters and Setters
    public String getId() { return id; }
    public void setId(String id) { this.id = id; }
    
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    
    public String getTeacherId() { return teacherId; }
    public void setTeacherId(String teacherId) { this.teacherId = teacherId; }
    
    public String getTeacherName() { return teacherName; }
    public void setTeacherName(String teacherName) { this.teacherName = teacherName; }
    
    public int getCredits() { return credits; }
    public void setCredits(int credits) { this.credits = credits; }
    
    public String getSchedule() { return schedule; }
    public void setSchedule(String schedule) { this.schedule = schedule; }
}