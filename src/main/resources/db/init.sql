-- Create database
CREATE DATABASE IF NOT EXISTS telasoluna_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE telasoluna_db;

-- Create users table
CREATE TABLE IF NOT EXISTS users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100) NOT NULL,
    enabled BOOLEAN DEFAULT TRUE,
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_username (username)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert sample users (password: password123 - hashed with BCrypt)
INSERT INTO users (username, password, email, enabled) VALUES 
('admin', '$2a$10$slYQmyNdGzin7olVN3p0HeJJzXcvPvMJGf3CYCLc3k1J8l5x0jK42', 'admin@example.com', TRUE),
('user', '$2a$10$5TQK2Y.QbhZn3HqXp/qJteI9C0H5XqKFy8L0P5/F/yYj8YZ8WCy3m', 'user@example.com', TRUE);
