package com.coursemanagement.servlet;

import com.coursemanagement.dao.UserDAO;
import com.coursemanagement.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private UserDAO userDAO;

    @Override
    public void init() {
        userDAO = new UserDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String role = request.getParameter("role");

        if (userDAO.userExists(username)) {
            request.getSession().setAttribute("error", "Username already exists!");
            response.sendRedirect("signup.jsp");
            return;
        }

        User newUser = new User();
        newUser.setFullName(fullName);
        newUser.setEmail(email);
        newUser.setUsername(username);
        newUser.setPassword(password);
        newUser.setRole(role);

        boolean success = userDAO.createUser(newUser);

        if (success) {
            request.getSession().setAttribute("success", "Registration successful! Please login.");
            response.sendRedirect("login.jsp");
        } else {
            request.getSession().setAttribute("error", "Registration failed! Try again.");
            response.sendRedirect("signup.jsp");
        }
    }
}
