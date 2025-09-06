package com.coursemanagement.dao;

import com.coursemanagement.util.DatabaseUtil;
import com.mongodb.client.MongoCollection;
import com.mongodb.client.MongoDatabase;
import org.bson.Document;

import java.util.Date;

import static com.mongodb.client.model.Filters.*;

public class EnrollmentDAO {
    private MongoCollection<Document> enrollmentsCollection;
    
    public EnrollmentDAO() {
        MongoDatabase database = DatabaseUtil.getDatabase();
        this.enrollmentsCollection = database.getCollection("enrollments");
    }
    
    public boolean enrollStudent(String studentId, String courseId) {
        // Check if already enrolled
        if (isAlreadyEnrolled(studentId, courseId)) {
            return false;
        }
        
        try {
            Document enrollment = new Document()
                .append("studentId", studentId)
                .append("courseId", courseId)
                .append("enrollmentDate", new Date());
            
            enrollmentsCollection.insertOne(enrollment);
            return true;
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return false;
    }
    
    public boolean isAlreadyEnrolled(String studentId, String courseId) {
        try {
            Document enrollment = enrollmentsCollection.find(
                and(eq("studentId", studentId), eq("courseId", courseId))
            ).first();
            
            return enrollment != null;
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return false;
    }
    
    public boolean unenrollStudent(String studentId, String courseId) {
        try {
            return enrollmentsCollection.deleteOne(
                and(eq("studentId", studentId), eq("courseId", courseId))
            ).getDeletedCount() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return false;
    }
}