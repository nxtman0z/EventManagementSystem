-- =========================================
-- Event Management System - Complete Database Setup
-- =========================================
-- MySQL Version: 5.7+
-- JDBC Driver: mysql-connector-j-8.0.33
-- Database: event_management
-- =========================================

-- Drop existing database if exists (for fresh setup)
DROP DATABASE IF EXISTS event_management;

-- Create Database with UTF-8 support
CREATE DATABASE event_management CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE event_management;

-- =========================================
-- Users Table
-- =========================================
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_email (email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =========================================
-- Events Table
-- =========================================
CREATE TABLE events (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    description LONGTEXT NOT NULL,
    date DATE NOT NULL,
    time TIME NOT NULL,
    location VARCHAR(255) NOT NULL,
    category VARCHAR(50) NOT NULL,
    max_attendees INT NOT NULL,
    image_url LONGTEXT,
    created_by INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (created_by) REFERENCES users(id) ON DELETE CASCADE,
    INDEX idx_event_category (category),
    INDEX idx_event_created_by (created_by),
    INDEX idx_event_date (date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =========================================
-- Registrations Table
-- =========================================
CREATE TABLE registrations (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    event_id INT NOT NULL,
    registered_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (event_id) REFERENCES events(id) ON DELETE CASCADE,
    UNIQUE KEY unique_registration (user_id, event_id),
    INDEX idx_registration_user (user_id),
    INDEX idx_registration_event (event_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =========================================
-- Sample Data Insertion
-- =========================================

-- Insert Test Users (Password: password123)
INSERT INTO users (full_name, email, password, phone) VALUES 
('John Doe', 'john@example.com', 'password123', '1234567890'),
('Jane Smith', 'jane@example.com', 'password123', '0987654321'),
('Admin User', 'admin@example.com', 'admin123', '5555555555');

-- Insert Sample Events
INSERT INTO events (title, description, date, time, location, category, max_attendees, image_url, created_by) VALUES 
('Tech Conference 2026', 'A comprehensive conference on latest technology trends and innovations in AI, Cloud Computing, and Web Development. Learn from industry experts and network with fellow professionals.', '2026-04-15', '09:00:00', 'Convention Center, Downtown', 'Tech', 150, 'https://images.unsplash.com/photo-1552664730-d307ca884978?w=400&h=250&fit=crop', 1),

('Music Festival 2026', 'An exciting music festival featuring international and local artists performing live performances. Multiple stages, food courts, and entertainment throughout the day.', '2026-05-20', '18:00:00', 'Central Park, Open Ground', 'Music', 500, 'https://images.unsplash.com/photo-1459749411175-04bf5292ceea?w=400&h=250&fit=crop', 1),

('Sports Tournament 2026', 'Annual sports tournament with multiple events and competitions including cricket, football, athletics, and more. Winners will be announced and awarded prizes.', '2026-06-10', '08:00:00', 'Sports Complex, Stadium', 'Sports', 200, 'https://images.unsplash.com/photo-1517836357463-d25ddfcbf042?w=400&h=250&fit=crop', 2),

('Web Development Workshop', 'Learn modern web development with hands-on projects and expert guidance from industry professionals. Topics include HTML, CSS, JavaScript, React, and deployment.', '2026-07-01', '10:00:00', 'Tech Hub, Building A', 'Tech', 50, 'https://images.unsplash.com/photo-1517694712202-14dd9538aa97?w=400&h=250&fit=crop', 3),

('Food Festival 2026', 'International food festival showcasing cuisines from around the world with live cooking demonstrations and tastings. Experience flavors from Asia, Europe, Americas, and Africa. Food vendors, cooking competitions, and family-friendly entertainment.', '2026-08-05', '11:00:00', 'Food Court, Plaza', 'Food', 300, 'https://images.unsplash.com/photo-1555939594-58d7cb561281?w=400&h=250&fit=crop', 2);

-- Insert Sample Registrations
INSERT INTO registrations (user_id, event_id, registered_at) VALUES 
(1, 2, NOW()),
(1, 3, NOW()),
(2, 1, NOW()),
(2, 4, NOW()),
(3, 5, NOW());
