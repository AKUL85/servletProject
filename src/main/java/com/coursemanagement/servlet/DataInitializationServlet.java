package com.coursemanagement.servlet;

import com.coursemanagement.dao.UserDAO;
import com.coursemanagement.dao.CourseDAO;
import com.coursemanagement.dao.EnrollmentDAO;
import com.coursemanagement.model.User;
import com.coursemanagement.model.Course;

import org.mindrot.jbcrypt.BCrypt;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

public class DataInitializationServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();
        
        try {
            initializeSampleData();
            out.println("<h2>Sample data initialized successfully!</h2>");
            out.println("<p><a href='login.jsp'>Go to Login</a></p>");
            out.println("<h3>Demo Credentials:</h3>");
            out.println("<ul>");
            out.println("<li><strong>Admin:</strong> admin / admin123</li>");
            out.println("<li><strong>Teacher:</strong> teacher / teacher123</li>");
            out.println("<li><strong>Student:</strong> student / student123</li>");
            out.println("</ul>");
        } catch (Exception e) {
            out.println("<h2>Error initializing data: " + e.getMessage() + "</h2>");
            e.printStackTrace();
        }
    }
    
    private void initializeSampleData() {
        UserDAO userDAO = new UserDAO();
        CourseDAO courseDAO = new CourseDAO();
        EnrollmentDAO enrollmentDAO = new EnrollmentDAO();
        
        // Create sample users with hashed passwords
        User[] users = {
            new User(null, "admin", BCrypt.hashpw("admin123", BCrypt.gensalt()), "admin@eduflow.com", "System Administrator", "ADMIN"),
            new User(null, "teacher", BCrypt.hashpw("teacher123", BCrypt.gensalt()), "john.smith@eduflow.com", "Dr. John Smith", "TEACHER"),
            new User(null, "teacher2", BCrypt.hashpw("teacher123", BCrypt.gensalt()), "jane.doe@eduflow.com", "Prof. Jane Doe", "TEACHER"),
            new User(null, "teacher3", BCrypt.hashpw("teacher123", BCrypt.gensalt()), "mike.wilson@eduflow.com", "Dr. Mike Wilson", "TEACHER"),
            new User(null, "student", BCrypt.hashpw("student123", BCrypt.gensalt()), "alice.johnson@student.edu", "Alice Johnson", "STUDENT"),
            new User(null, "student2", BCrypt.hashpw("student123", BCrypt.gensalt()), "bob.brown@student.edu", "Bob Brown", "STUDENT"),
            new User(null, "student3", BCrypt.hashpw("student123", BCrypt.gensalt()), "carol.davis@student.edu", "Carol Davis", "STUDENT"),
            new User(null, "student4", BCrypt.hashpw("student123", BCrypt.gensalt()), "david.miller@student.edu", "David Miller", "STUDENT"),
            new User(null, "student5", BCrypt.hashpw("student123", BCrypt.gensalt()), "eva.garcia@student.edu", "Eva Garcia", "STUDENT")
        };
        
        // Insert users if they don't exist
        for (User user : users) {
            if (!userDAO.userExists(user.getUsername())) {
                userDAO.createUser(user);
            }
        }
        
        // Get teacher IDs for course creation
        User teacher1 = userDAO.authenticate("teacher", "teacher123");
        User teacher2 = userDAO.authenticate("teacher2", "teacher123");
        User teacher3 = userDAO.authenticate("teacher3", "teacher123");
        
        if (teacher1 != null && teacher2 != null && teacher3 != null) {
            // Create sample courses
            Course[] courses = {
                new Course(null, "Introduction to Computer Science", 
                    "Fundamentals of computer science including programming basics, algorithms, and data structures.", 
                    teacher1.getId(), teacher1.getFullName(), 4, "MWF 9:00-10:00 AM"),
                new Course(null, "Web Development Fundamentals", 
                    "Learn HTML, CSS, JavaScript, and modern web development practices.", 
                    teacher1.getId(), teacher1.getFullName(), 3, "TTh 2:00-3:30 PM"),
                new Course(null, "Database Design & Management", 
                    "Comprehensive course covering database design, SQL, and database administration.", 
                    teacher2.getId(), teacher2.getFullName(), 3, "MWF 11:00-12:00 PM"),
                new Course(null, "Data Structures and Algorithms", 
                    "Advanced study of data structures, algorithms, and their applications.", 
                    teacher2.getId(), teacher2.getFullName(), 4, "TTh 10:00-11:30 AM"),
                new Course(null, "Software Engineering Principles", 
                    "Software development lifecycle, design patterns, and project management.", 
                    teacher3.getId(), teacher3.getFullName(), 3, "MWF 1:00-2:00 PM"),
                new Course(null, "Mobile App Development", 
                    "Native and cross-platform mobile application development.", 
                    teacher3.getId(), teacher3.getFullName(), 3, "TTh 3:30-5:00 PM"),
                new Course(null, "Machine Learning Basics", 
                    "Introduction to machine learning algorithms and applications.", 
                    teacher1.getId(), teacher1.getFullName(), 4, "MWF 10:00-11:00 AM"),
                new Course(null, "Cybersecurity Fundamentals", 
                    "Network security, cryptography, and information security principles.", 
                    teacher2.getId(), teacher2.getFullName(), 3, "TTh 1:00-2:30 PM")
            };
            
            for (Course course : courses) {
                courseDAO.addCourse(course);
            }
            
            // Create sample enrollments
            User student1 = userDAO.authenticate("student", "student123");
            User student2 = userDAO.authenticate("student2", "student123");
            
            if (student1 != null && student2 != null) {
                List<Course> allCourses = courseDAO.getAllCourses();
                if (allCourses.size() >= 3) {
                    enrollmentDAO.enrollStudent(student1.getId(), allCourses.get(0).getId());
                    enrollmentDAO.enrollStudent(student1.getId(), allCourses.get(1).getId());
                    enrollmentDAO.enrollStudent(student2.getId(), allCourses.get(0).getId());
                    enrollmentDAO.enrollStudent(student2.getId(), allCourses.get(2).getId());
                }
            }
        }
    }
}
