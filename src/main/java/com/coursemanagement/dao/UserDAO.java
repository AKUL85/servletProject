package com.coursemanagement.dao;

import com.coursemanagement.model.User;
import com.coursemanagement.util.DatabaseUtil;
import com.mongodb.client.MongoCollection;
import com.mongodb.client.MongoDatabase;
import org.bson.Document;
import org.bson.types.ObjectId;
import org.mindrot.jbcrypt.BCrypt;

import java.util.ArrayList;
import java.util.List;

import static com.mongodb.client.model.Filters.*;

public class UserDAO {
    private MongoCollection<Document> usersCollection;
    
    public UserDAO() {
        MongoDatabase database = DatabaseUtil.getDatabase();
        this.usersCollection = database.getCollection("users");
    }
    
    public User authenticate(String username, String password) {
        try {
            Document userDoc = usersCollection.find(eq("username", username)).first();
            
            if (userDoc != null) {
                String storedPassword = userDoc.getString("password");
                
                System.out.println("DEBUG: Fetched user = " + userDoc.toJson());
                System.out.println("DEBUG: Input password = " + password);
                System.out.println("DEBUG: Stored password = " + storedPassword);

                boolean match = false;

                // Check if stored password looks like a bcrypt hash
                if (storedPassword != null && 
                   (storedPassword.startsWith("$2a$") || storedPassword.startsWith("$2b$"))) {
                    match = BCrypt.checkpw(password, storedPassword);
                } else {
                    // Fall back to plain text comparison
                    match = password.equals(storedPassword);
                }

                if (match) {
                    System.out.println("DEBUG: Authentication SUCCESS for user " + username);
                    return new User(userDoc);
                } else {
                    System.out.println("DEBUG: Authentication FAILED (password mismatch).");
                }
            } else {
                System.out.println("DEBUG: No user found with username: " + username);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return null;
    }
    
    public List<User> getTeachers() {
        List<User> teachers = new ArrayList<>();
        
        try {
            for (Document doc : usersCollection.find(eq("role", "TEACHER"))) {
                teachers.add(new User(doc));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return teachers;
    }
    
    public User getUserById(String id) {
        try {
            Document userDoc = usersCollection.find(eq("_id", new ObjectId(id))).first();
            if (userDoc != null) {
                return new User(userDoc);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return null;
    }
    
    public boolean createUser(User user) {
        try {
            // Always hash new user passwords
            String hashedPassword = BCrypt.hashpw(user.getPassword(), BCrypt.gensalt());
            user.setPassword(hashedPassword);
            
            Document userDoc = user.toDocument();
            usersCollection.insertOne(userDoc);
            return true;
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return false;
    }
    
    public boolean userExists(String username) {
        try {
            return usersCollection.find(eq("username", username)).first() != null;
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        return false;
    }
}
