-- =========================================
-- Event Management System - Sample Data
-- =========================================
-- Use this script to insert additional sample data after database setup
-- =========================================

USE event_management;

-- Insert Additional Test Users
INSERT INTO users (full_name, email, password, phone) VALUES 
('John Doe', 'john@example.com', 'password123', '1234567890'),
('Jane Smith', 'jane@example.com', 'password123', '0987654321'),
('Admin User', 'admin@example.com', 'admin123', '5555555555'),
('Sarah Johnson', 'sarah@example.com', 'password123', '9876543210'),
('Mike Brown', 'mike@example.com', 'password123', '5555555555');

-- Insert Sample Events with Unsplash Images
INSERT INTO events (title, description, date, time, location, category, max_attendees, image_url, created_by) VALUES 

('Tech Conference 2026', 
'A comprehensive conference on latest technology trends and innovations in AI, Cloud Computing, and Web Development. Learn from industry experts and network with fellow professionals. Keynote speakers from top tech companies will share insights on emerging technologies.', 
'2026-04-15', '09:00:00', 'Convention Center, Downtown', 'Tech', 150, 
'https://images.unsplash.com/photo-1552664730-d307ca884978?w=400&h=250&fit=crop', 1),

('Music Festival 2026', 
'An exciting music festival featuring international and local artists performing live performances. Multiple stages, food courts, and entertainment throughout the day. Experience various genres from rock to classical.', 
'2026-05-20', '18:00:00', 'Central Park, Open Ground', 'Music', 500, 
'https://images.unsplash.com/photo-1459749411175-04bf5292ceea?w=400&h=250&fit=crop', 1),

('Sports Tournament 2026', 
'Annual sports tournament with multiple events and competitions including cricket, football, athletics, and more. Winners will be announced and awarded prizes. Teams from across the region will participate.', 
'2026-06-10', '08:00:00', 'Sports Complex, Stadium', 'Sports', 200, 
'https://images.unsplash.com/photo-1517836357463-d25ddfcbf042?w=400&h=250&fit=crop', 2),

('Web Development Workshop', 
'Learn modern web development with hands-on projects and expert guidance from industry professionals. Topics include HTML, CSS, JavaScript, React, Node.js, and deployment strategies. Perfect for beginners and intermediate developers.', 
'2026-07-01', '10:00:00', 'Tech Hub, Building A', 'Tech', 50, 
'https://images.unsplash.com/photo-1517694712202-14dd9538aa97?w=400&h=250&fit=crop', 3),

('Food Festival 2026', 
'International food festival showcasing cuisines from around the world with live cooking demonstrations and tastings. Experience flavors from Asia, Europe, Americas, and Africa. Food vendors, cooking competitions, and family-friendly entertainment. Vegetarian and vegan options available.', 
'2026-08-05', '11:00:00', 'Food Court, Plaza', 'Food', 300, 
'https://images.unsplash.com/photo-1555939594-58d7cb561281?w=400&h=250&fit=crop', 2),

('Java Programming Bootcamp', 
'Intensive Java programming bootcamp covering fundamentals, object-oriented programming, collections, threads, and database connectivity. Hands-on labs and real-world projects. Certificate of completion provided.', 
'2026-07-15', '09:00:00', 'Tech Academy, Room 301', 'Tech', 40, 
'https://images.unsplash.com/photo-1517694712202-14dd9538aa97?w=400&h=250&fit=crop', 1),

('Art Exhibition 2026', 
'Contemporary art exhibition featuring works from emerging and established artists. Paintings, sculptures, digital art, and installations. Opening ceremony with artist meet and greet. All welcome.', 
'2026-06-20', '14:00:00', 'Art Gallery, Downtown', 'Art', 100, 
'https://images.unsplash.com/photo-1578301978162-7aae4d755744?w=400&h=250&fit=crop', 3),

('Business Networking Event', 
'Network with entrepreneurs, startup founders, and business professionals. Discuss business opportunities, partnerships, and growth strategies. Light refreshments and cocktails. No registration fee.', 
'2026-05-10', '17:00:00', 'Business Hub, Conference Room', 'Business', 80, 
'https://images.unsplash.com/photo-1552664730-d307ca884978?w=400&h=250&fit=crop', 2);

-- Insert Sample Registrations
INSERT INTO registrations (user_id, event_id, registered_at) VALUES 
(1, 2, NOW()),
(1, 3, NOW()),
(1, 5, NOW()),
(2, 1, NOW()),
(2, 4, NOW()),
(2, 6, NOW()),
(3, 5, NOW()),
(3, 7, NOW()),
(4, 1, NOW()),
(4, 2, NOW()),
(4, 8, NOW()),
(5, 3, NOW()),
(5, 5, NOW()),
(5, 6, NOW());
