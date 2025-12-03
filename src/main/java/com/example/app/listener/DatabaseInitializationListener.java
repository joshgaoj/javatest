package com.example.app.listener;

import org.springframework.context.ApplicationListener;
import org.springframework.context.event.ContextRefreshedEvent;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Component;

/**
 * Database Initialization Listener
 * Automatically creates tables and inserts sample data on application startup
 */
@Component
public class DatabaseInitializationListener implements ApplicationListener<ContextRefreshedEvent> {

    private final JdbcTemplate jdbcTemplate;
    private static boolean initialized = false;

    public DatabaseInitializationListener(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    @Override
    public void onApplicationEvent(ContextRefreshedEvent event) {
        if (!initialized) {
            initializeDatabase();
            initialized = true;
        }
    }

    private void initializeDatabase() {
        try {
            // Create table for H2 database
            String createTableSQL = "CREATE TABLE IF NOT EXISTS users (" +
                    "id INTEGER PRIMARY KEY AUTO_INCREMENT," +
                    "username VARCHAR(50) NOT NULL UNIQUE," +
                    "password VARCHAR(255) NOT NULL," +
                    "email VARCHAR(100) NOT NULL," +
                    "enabled BOOLEAN DEFAULT TRUE," +
                    "created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP," +
                    "updated_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP" +
                    ")";
            
            jdbcTemplate.execute(createTableSQL);
            System.out.println("✓ Users table created or already exists");

            // Check if users exist
            Integer count = jdbcTemplate.queryForObject("SELECT COUNT(*) FROM users", Integer.class);
            if (count == null || count == 0) {
                // Insert sample users with PLAIN TEXT passwords for easier testing
                String insertSQL = "INSERT INTO users (username, password, email, enabled) VALUES (?, ?, ?, ?)";
                
                // admin / password123 (plain text)
                jdbcTemplate.update(insertSQL,
                        "admin",
                        "password123",
                        "admin@example.com",
                        true);
                
                // user / password123 (plain text)
                jdbcTemplate.update(insertSQL,
                        "user",
                        "password123",
                        "user@example.com",
                        true);
                
                System.out.println("✓ Sample users inserted successfully");
                System.out.println("  admin / password123");
                System.out.println("  user / password123");
            } else {
                System.out.println("✓ Users already exist in database");
            }
        } catch (Exception e) {
            System.err.println("✗ Error initializing database: " + e.getMessage());
            e.printStackTrace();
        }
    }
}
