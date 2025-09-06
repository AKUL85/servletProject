package com.coursemanagement.servlet;

import com.coursemanagement.dao.CourseDAO;
import com.coursemanagement.dao.UserDAO;
import com.coursemanagement.model.Course;
import com.coursemanagement.model.User;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

public class DashboardServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login");
            return;
        }
        
        User user = (User) session.getAttribute("user");
        CourseDAO courseDAO = new CourseDAO();
        UserDAO userDAO = new UserDAO();
        
        switch (user.getRole()) {
            case "ADMIN":
                List<Course> allCourses = courseDAO.getAllCourses();
                List<User> teachers = userDAO.getTeachers();
                request.setAttribute("courses", allCourses);
                request.setAttribute("teachers", teachers);
                request.getRequestDispatcher("/admin-dashboard.jsp").forward(request, response);
                break;
                
            case "TEACHER":
                List<Course> teacherCourses = courseDAO.getCoursesByTeacher(user.getId());
                request.setAttribute("courses", teacherCourses);
                request.getRequestDispatcher("/teacher-dashboard.jsp").forward(request, response);
                break;
                
            case "STUDENT":
                List<Course> studentCourses = courseDAO.getCoursesByStudent(user.getId());
                List<Course> availableCourses = courseDAO.getAllCourses();
                request.setAttribute("enrolledCourses", studentCourses);
                request.setAttribute("availableCourses", availableCourses);
                request.getRequestDispatcher("/student-dashboard.jsp").forward(request, response);
                break;
                
            default:
                response.sendRedirect("login");
        }
    }
}