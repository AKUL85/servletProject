package com.coursemanagement.servlet;

import com.coursemanagement.dao.EnrollmentDAO;
import com.coursemanagement.model.User;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

public class EnrollmentServlet extends HttpServlet {
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login");
            return;
        }
        
        User user = (User) session.getAttribute("user");
        if (!"STUDENT".equals(user.getRole())) {
            response.sendRedirect("dashboard");
            return;
        }
        
        String courseIdStr = request.getParameter("courseId");
        
        if (courseIdStr != null) {
            try {
                EnrollmentDAO enrollmentDAO = new EnrollmentDAO();
                
                if (enrollmentDAO.enrollStudent(user.getId(), courseIdStr)) {
                    request.getSession().setAttribute("success", "Successfully enrolled in course!");
                } else {
                    request.getSession().setAttribute("error", "Failed to enroll. You may already be enrolled in this course.");
                }
            } catch (Exception e) {
                request.getSession().setAttribute("error", "Invalid course selection");
                e.printStackTrace();
            }
        } else {
            request.getSession().setAttribute("error", "Please select a course to enroll");
        }
        
        response.sendRedirect("dashboard");
    }
}