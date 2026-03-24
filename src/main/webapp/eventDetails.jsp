<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.ems.model.Event" %>
<%@ page import="com.ems.dao.EventDAO" %>
<%@ page import="com.ems.util.DBConnection" %>
<%@ page import="java.sql.*" %>
<%
    String userName = (String) session.getAttribute("userName");
    if (userName == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String eventIdStr = request.getParameter("id");
    if (eventIdStr == null || eventIdStr.trim().isEmpty()) {
        response.sendRedirect("viewEvents.jsp");
        return;
    }
    
    try {
        int eventId = Integer.parseInt(eventIdStr);
        EventDAO eventDAO = new EventDAO();
        Event event = eventDAO.getEventById(eventId);
        
        if (event == null) {
            response.sendRedirect("viewEvents.jsp");
            return;
        }
        
        // Check if current user is already registered
        Integer userId = (Integer) session.getAttribute("userId");
        boolean isRegistered = false;
        if (userId != null) {
            String sql = "SELECT id FROM registrations WHERE user_id = ? AND event_id = ?";
            try (Connection conn = DBConnection.getConnection();
                 PreparedStatement stmt = conn.prepareStatement(sql)) {
                stmt.setInt(1, userId);
                stmt.setInt(2, eventId);
                ResultSet rs = stmt.executeQuery();
                isRegistered = rs.next();
            }
        }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= event.getTitle() %> - Event Management System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        * {
            font-family: 'Poppins', sans-serif;
        }
        
        :root {
            --primary-color: #6C63FF;
            --secondary-color: #F3F0FF;
            --text-dark: #333;
            --text-light: #666;
        }
        
        body {
            background-color: #f8f9fa;
            color: var(--text-dark);
        }
        
        .navbar {
            background: linear-gradient(135deg, var(--primary-color) 0%, #7c7aff 100%);
            box-shadow: 0 4px 15px rgba(108, 99, 255, 0.1);
        }
        
        .navbar-brand {
            font-weight: 700;
            font-size: 1.5rem;
            color: white !important;
        }
        
        .navbar .nav-link {
            color: rgba(255, 255, 255, 0.9) !important;
            margin: 0 8px;
            transition: all 0.3s ease;
        }
        
        .navbar .nav-link:hover {
            color: white !important;
        }
        
        .btn-logout {
            background-color: rgba(255, 255, 255, 0.2);
            border: 2px solid white;
            color: white;
            border-radius: 25px;
            padding: 6px 20px;
            font-weight: 600;
            transition: all 0.3s ease;
            text-decoration: none;
        }
        
        .btn-logout:hover {
            background-color: white;
            color: var(--primary-color);
        }
        
        .event-hero {
            position: relative;
            height: 400px;
            background: linear-gradient(135deg, var(--primary-color) 0%, #8b85ff 100%);
            border-radius: 15px;
            overflow: hidden;
            margin-bottom: 2rem;
            box-shadow: 0 10px 40px rgba(108, 99, 255, 0.2);
        }
        
        .event-image-container {
            width: 100%;
            height: 100%;
            position: relative;
        }
        
        .event-image-container img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }
        
        .event-image-overlay {
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: linear-gradient(to right, rgba(0, 0, 0, 0.6), transparent);
            display: flex;
            align-items: flex-end;
            padding: 2rem;
            color: white;
        }
        
        .event-hero-title {
            font-size: 2.5rem;
            font-weight: 700;
            margin: 0;
        }
        
        .event-info-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1rem;
            margin-bottom: 2rem;
        }
        
        .info-card {
            background: white;
            padding: 1.5rem;
            border-radius: 12px;
            box-shadow: 0 3px 10px rgba(0, 0, 0, 0.08);
        }
        
        .info-card-icon {
            color: var(--primary-color);
            font-size: 1.5rem;
            margin-bottom: 0.5rem;
        }
        
        .info-card-label {
            color: var(--text-light);
            font-size: 0.85rem;
            margin-bottom: 0.3rem;
        }
        
        .info-card-value {
            font-weight: 700;
            font-size: 1.1rem;
            color: var(--text-dark);
        }
        
        .event-content {
            background: white;
            border-radius: 15px;
            padding: 2rem;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.08);
            margin-bottom: 2rem;
        }
        
        .section-title {
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--text-dark);
            margin-bottom: 1.5rem;
            padding-bottom: 1rem;
            border-bottom: 2px solid var(--secondary-color);
        }
        
        .description-text {
            line-height: 1.8;
            color: var(--text-light);
            margin-bottom: 2rem;
        }
        
        .attendees-info {
            background: linear-gradient(135deg, var(--primary-color) 0%, #8b85ff 100%);
            color: white;
            padding: 2rem;
            border-radius: 12px;
            text-align: center;
            margin-bottom: 2rem;
        }
        
        .attendees-count {
            font-size: 3rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
        }
        
        .attendees-label {
            font-size: 1.1rem;
            opacity: 0.95;
        }
        
        .event-category {
            display: inline-block;
            background-color: var(--secondary-color);
            color: var(--primary-color);
            padding: 8px 20px;
            border-radius: 25px;
            font-weight: 600;
            margin-bottom: 1rem;
        }
        
        .action-buttons {
            display: flex;
            gap: 1rem;
            flex-wrap: wrap;
            margin-top: 2rem;
        }
        
        .btn-register {
            background: linear-gradient(135deg, var(--primary-color) 0%, #8b85ff 100%);
            color: white;
            border: none;
            padding: 12px 30px;
            border-radius: 25px;
            font-weight: 600;
            font-size: 1rem;
            transition: all 0.3s ease;
            cursor: pointer;
            text-decoration: none;
        }
        
        .btn-register:hover:not(:disabled) {
            transform: translateY(-3px);
            box-shadow: 0 10px 30px rgba(108, 99, 255, 0.3);
            color: white;
        }
        
        .btn-register:disabled {
            opacity: 0.6;
            cursor: not-allowed;
        }
        
        .btn-back {
            background-color: #e0e0e0;
            color: var(--text-dark);
            border: none;
            padding: 12px 30px;
            border-radius: 25px;
            font-weight: 600;
            text-decoration: none;
            transition: all 0.3s ease;
        }
        
        .btn-back:hover {
            background-color: #d0d0d0;
            color: var(--text-dark);
        }
        
        .alert {
            border-radius: 10px;
            border: none;
        }
        
        .alert-danger {
            background-color: #fee;
            color: #c00;
        }
        
        .alert-success {
            background-color: #efe;
            color: #060;
        }
        
        footer {
            background: linear-gradient(135deg, var(--primary-color) 0%, #7c7aff 100%);
            color: white;
            padding: 2rem 0;
            margin-top: 3rem;
            text-align: center;
        }
    </style>
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg">
        <div class="container">
            <a class="navbar-brand" href="index.jsp">
                <i class="fas fa-calendar-alt"></i> EventHub
            </a>
            <button class="navbar-toggler bg-light" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <a class="nav-link" href="viewEvents.jsp">Browse Events</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="myEvents.jsp">My Events</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="dashboard.jsp">Dashboard</a>
                    </li>
                    <li class="nav-item">
                        <span class="nav-link">Welcome, <%= userName %></span>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link btn-logout" href="logout">
                            <i class="fas fa-sign-out-alt"></i> Logout
                        </a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>
    
    <!-- Main Content -->
    <div class="container" style="padding: 2rem 0;">
        <% String error = (String) request.getAttribute("error");
           String success = (String) request.getAttribute("success");
           if (error != null) { %>
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            <i class="fas fa-exclamation-circle"></i> <%= error %>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
        <% }
           if (success != null) { %>
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            <i class="fas fa-check-circle"></i> <%= success %>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
        <% } %>
        
        <!-- Event Hero -->
        <div class="event-hero">
            <div class="event-image-container">
                <img src="<%= event.getImageUrl() %>" alt="<%= event.getTitle() %>">
                <div class="event-image-overlay">
                    <div>
                        <h1 class="event-hero-title"><%= event.getTitle() %></h1>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- Event Info Grid -->
        <div class="event-info-grid">
            <div class="info-card">
                <div class="info-card-icon">
                    <i class="fas fa-calendar-alt"></i>
                </div>
                <div class="info-card-label">Date</div>
                <div class="info-card-value"><%= event.getDate() %></div>
            </div>
            <div class="info-card">
                <div class="info-card-icon">
                    <i class="fas fa-clock"></i>
                </div>
                <div class="info-card-label">Time</div>
                <div class="info-card-value"><%= event.getTime() %></div>
            </div>
            <div class="info-card">
                <div class="info-card-icon">
                    <i class="fas fa-map-marker-alt"></i>
                </div>
                <div class="info-card-label">Location</div>
                <div class="info-card-value"><%= event.getLocation() %></div>
            </div>
            <div class="info-card">
                <div class="info-card-icon">
                    <i class="fas fa-tag"></i>
                </div>
                <div class="info-card-label">Category</div>
                <div class="info-card-value"><%= event.getCategory() %></div>
            </div>
        </div>
        
        <!-- Event Content -->
        <div class="event-content">
            <span class="event-category"><%= event.getCategory() %></span>
            
            <h2 class="section-title">About This Event</h2>
            <p class="description-text"><%= event.getDescription() %></p>
            
            <h2 class="section-title">Attendees</h2>
            <div class="attendees-info">
                <div class="attendees-count"><%= event.getAttendeeCount() %> / <%= event.getMaxAttendees() %></div>
                <div class="attendees-label">People Registered</div>
            </div>
            
            <% if (event.getAttendeeCount() < event.getMaxAttendees()) { %>
            <p style="color: var(--primary-color); font-weight: 600;">
                <i class="fas fa-info-circle"></i> <%= event.getMaxAttendees() - event.getAttendeeCount() %> spot(s) remaining
            </p>
            <% } else { %>
            <p style="color: #dc3545; font-weight: 600;">
                <i class="fas fa-exclamation-triangle"></i> This event is fully booked!
            </p>
            <% } %>
            
            <!-- Action Buttons -->
            <div class="action-buttons">
                <% if (!isRegistered && event.getAttendeeCount() < event.getMaxAttendees()) { %>
                <form method="post" action="registerEvent" style="margin: 0;">
                    <input type="hidden" name="eventId" value="<%= event.getId() %>">
                    <button type="submit" class="btn-register">
                        <i class="fas fa-check"></i> Register Now
                    </button>
                </form>
                <% } else if (isRegistered) { %>
                <button class="btn-register" disabled>
                    <i class="fas fa-check"></i> Already Registered
                </button>
                <% } else { %>
                <button class="btn-register" disabled>
                    <i class="fas fa-ban"></i> Event Full
                </button>
                <% } %>
                <a href="viewEvents.jsp" class="btn-back">
                    <i class="fas fa-arrow-left"></i> Back to Events
                </a>
            </div>
        </div>
    </div>
    
    <!-- Footer -->
    <footer>
        <div class="container">
            <p>&copy; 2024 EventHub. All rights reserved.</p>
        </div>
    </footer>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
<%
    } catch (NumberFormatException e) {
        response.sendRedirect("viewEvents.jsp");
    }
%>
