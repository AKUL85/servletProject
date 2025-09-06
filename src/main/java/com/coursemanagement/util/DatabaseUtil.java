package com.coursemanagement.util;

import com.mongodb.client.MongoClient;
import com.mongodb.client.MongoClients;
import com.mongodb.client.MongoDatabase;
import javax.servlet.ServletContext;

public class DatabaseUtil {
    private static MongoClient mongoClient;
    private static MongoDatabase database;
    
    public static void initialize(ServletContext context) {
        String mongoUri = context.getInitParameter("mongodb.uri");
        String databaseName = context.getInitParameter("mongodb.database");
        
        try {
            mongoClient = MongoClients.create(mongoUri);
            database = mongoClient.getDatabase(databaseName);
            System.out.println("Connected to MongoDB Atlas successfully!");
        } catch (Exception e) {
            System.err.println("Failed to connect to MongoDB: " + e.getMessage());
            e.printStackTrace();
        }
    }
    
    public static MongoDatabase getDatabase() {
        return database;
    }
    
    public static void close() {
        if (mongoClient != null) {
            mongoClient.close();
        }
    }
}