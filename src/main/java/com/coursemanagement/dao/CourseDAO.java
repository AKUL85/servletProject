package com.coursemanagement.dao;

import com.coursemanagement.model.Course;
import com.coursemanagement.model.User;
import com.coursemanagement.util.DatabaseUtil;
import com.mongodb.client.MongoCollection;
import com.mongodb.client.MongoDatabase;
import org.bson.Document;
import org.bson.types.ObjectId;

import java.util.ArrayList;
import java.util.List;

import static com.mongodb.client.model.Filters.*;
import static com.mongodb.client.model.Aggregates.*;

public class CourseDAO {
    private MongoCollection<Document> coursesCollection;
    private MongoCollection<Document> usersCollection;
    private MongoCollection<Document> enrollmentsCollection;
    
    public CourseDAO() {
        MongoDatabase database = DatabaseUtil.getDatabase();
        this.coursesCollection = database.getCollection("courses");
        this.usersCollection = database.getCollection("users");
        this.enrollmentsCollection = database.getCollection("enrollments");
    }
    
    public boolean addCourse(Course course) {
        try {
            // Get teacher name
            Document teacherDoc = usersCollection.find(eq("_id", new ObjectId(course.getTeacherId()))).first();
            if (teacherDoc != null) {
                course.setTeacherName(teacherDoc.getString("fullName"));
            }
            
            Document courseDoc = course.toDocument();
            coursesCollection.insertOne(courseDoc);
            return true;
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return false;
    }
    
    public List<Course> getAllCourses() {
        List<Course> courses = new ArrayList<>();
        
        try {
            for (Document doc : coursesCollection.find()) {
                courses.add(new Course(doc));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return courses;
    }
    
    public List<Course> getCoursesByTeacher(String teacherId) {
        List<Course> courses = new ArrayList<>();
        
        try {
            for (Document doc : coursesCollection.find(eq("teacherId", teacherId))) {
                courses.add(new Course(doc));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return courses;
    }
    
    public List<Course> getCoursesByStudent(String studentId) {
        List<Course> courses = new ArrayList<>();
        
        try {
            // Get enrolled course IDs
            List<String> courseIds = new ArrayList<>();
            for (Document enrollment : enrollmentsCollection.find(eq("studentId", studentId))) {
                courseIds.add(enrollment.getString("courseId"));
            }
            
            // Get courses by IDs
            if (!courseIds.isEmpty()) {
                List<ObjectId> objectIds = new ArrayList<>();
                for (String courseId : courseIds) {
                    objectIds.add(new ObjectId(courseId));
                }
                
                for (Document doc : coursesCollection.find(in("_id", objectIds))) {
                    courses.add(new Course(doc));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return courses;
    }
    
    public List<User> getStudentsByCourse(String courseId) {
        List<User> students = new ArrayList<>();
        
        try {
            // Get enrolled student IDs
            List<String> studentIds = new ArrayList<>();
            for (Document enrollment : enrollmentsCollection.find(eq("courseId", courseId))) {
                studentIds.add(enrollment.getString("studentId"));
            }
            
            // Get students by IDs
            if (!studentIds.isEmpty()) {
                List<ObjectId> objectIds = new ArrayList<>();
                for (String studentId : studentIds) {
                    objectIds.add(new ObjectId(studentId));
                }
                
                for (Document doc : usersCollection.find(in("_id", objectIds))) {
                    students.add(new User(doc));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return students;
    }
    
    public Course getCourseById(String courseId) {
        try {
            Document courseDoc = coursesCollection.find(eq("_id", new ObjectId(courseId))).first();
            if (courseDoc != null) {
                return new Course(courseDoc);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return null;
    }
}