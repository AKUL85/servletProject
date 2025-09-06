package com.coursemanagement.listener;

import com.coursemanagement.util.DatabaseUtil;

import javax.servlet.ServletContext;
import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import javax.servlet.annotation.WebListener;

@WebListener
public class AppContextListener implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        ServletContext context = sce.getServletContext();
        // Initialize MongoDB connection
        DatabaseUtil.initialize(context);
        System.out.println("AppContextListener: MongoDB connection initialized.");
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        // Close MongoDB connection when app shuts down
        DatabaseUtil.close();
        System.out.println("AppContextListener: MongoDB connection closed.");
    }
}
