package com.coursemanagement.servlet;

import com.coursemanagement.dao.CourseDAO;
import com.coursemanagement.model.Course;
import com.coursemanagement.model.User;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

public class CourseServlet extends HttpServlet {
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login");
            return;
        }
        
        User user = (User) session.getAttribute("user");
        if (!"ADMIN".equals(user.getRole())) {
            response.sendRedirect("dashboard");
            return;
        }
        
        String action = request.getParameter("action");
        
        if ("add".equals(action)) {
            String name = request.getParameter("courseName");
            String description = request.getParameter("courseDescription");
            String teacherIdStr = request.getParameter("teacherId");
            String creditsStr = request.getParameter("credits");
            String schedule = request.getParameter("schedule");
            
            if (name != null && description != null && teacherIdStr != null && 
                creditsStr != null && schedule != null) {
                
                try {
                    Course course = new Course();
                    course.setName(name);
                    course.setDescription(description);
                    course.setTeacherId(teacherIdStr);
                    course.setCredits(Integer.parseInt(creditsStr));
                    course.setSchedule(schedule);
                    
                    CourseDAO courseDAO = new CourseDAO();
                    if (courseDAO.addCourse(course)) {
                        request.setAttribute("success", "Course added successfully!");
                    } else {
                        request.setAttribute("error", "Failed to add course");
                    }
                } catch (Exception e) {
                    request.setAttribute("error", "Invalid input format: " + e.getMessage());
                }
            } else {
                request.setAttribute("error", "All fields are required");
            }
        }
        
        response.sendRedirect("dashboard");
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login");
            return;
        }
        
        User user = (User) session.getAttribute("user");
        String action = request.getParameter("action");
        String courseIdStr = request.getParameter("courseId");
        
        if ("viewStudents".equals(action) && courseIdStr != null && "TEACHER".equals(user.getRole())) {
            try {
                CourseDAO courseDAO = new CourseDAO();
                List<User> students = courseDAO.getStudentsByCourse(courseIdStr);
                
                request.setAttribute("students", students);
                request.setAttribute("courseId", courseIdStr);
                request.getRequestDispatcher("/course-students.jsp").forward(request, response);
                return;
            } catch (Exception e) {
                // Handle invalid courseId
                e.printStackTrace();
            }
        }
        
        response.sendRedirect("dashboard");
    }
}