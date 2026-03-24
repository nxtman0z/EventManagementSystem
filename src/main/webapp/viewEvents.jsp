<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.ems.model.Event" %>
<%
    String userName = (String) session.getAttribute("userName");
    if (userName == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    List<Event> events = (List<Event>) request.getAttribute("events");
    String selectedCategory = (String) request.getAttribute("selectedCategory");
    if (selectedCategory == null) selectedCategory = "all";
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Browse Events - Event Management System</title>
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
        
        .page-header {
            background: linear-gradient(135deg, var(--primary-color) 0%, #8b85ff 100%);
            color: white;
            padding: 2rem;
            border-radius: 15px;
            margin-bottom: 2rem;
        }
        
        .page-header h1 {
            font-size: 2rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
        }
        
        .filter-section {
            background: white;
            padding: 1.5rem;
            border-radius: 12px;
            margin-bottom: 2rem;
            box-shadow: 0 3px 10px rgba(0, 0, 0, 0.08);
        }
        
        .filter-title {
            font-weight: 600;
            margin-bottom: 1rem;
            color: var(--text-dark);
        }
        
        .form-select {
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            padding: 10px 15px;
            transition: all 0.3s ease;
        }
        
        .form-select:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 0.2rem rgba(108, 99, 255, 0.25);
            outline: none;
        }
        
        .event-card {
            background: white;
            border: none;
            border-radius: 15px;
            overflow: hidden;
            transition: all 0.3s ease;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.08);
            height: 100%;
            display: flex;
            flex-direction: column;
        }
        
        .event-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 15px 40px rgba(108, 99, 255, 0.15);
        }
        
        .event-image {
            height: 200px;
            object-fit: cover;
            transition: transform 0.3s ease;
        }
        
        .event-card:hover .event-image {
            transform: scale(1.05);
        }
        
        .event-card-body {
            padding: 1.5rem;
            flex-grow: 1;
            display: flex;
            flex-direction: column;
        }
        
        .event-category {
            display: inline-block;
            background-color: var(--secondary-color);
            color: var(--primary-color);
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 0.75rem;
            font-weight: 600;
            margin-bottom: 0.8rem;
            width: fit-content;
        }
        
        .event-title {
            font-weight: 700;
            color: var(--text-dark);
            margin-bottom: 0.8rem;
            font-size: 1.2rem;
            line-height: 1.4;
        }
        
        .event-meta {
            font-size: 0.9rem;
            color: var(--text-light);
            margin-bottom: 0.5rem;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        
        .event-meta i {
            color: var(--primary-color);
            min-width: 20px;
        }
        
        .event-description {
            color: var(--text-light);
            font-size: 0.9rem;
            margin: 1rem 0;
            flex-grow: 1;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }
        
        .event-attendees {
            background-color: var(--secondary-color);
            padding: 0.8rem;
            border-radius: 8px;
            margin: 1rem 0;
            text-align: center;
        }
        
        .event-attendees p {
            margin: 0;
            color: var(--text-dark);
            font-weight: 600;
            font-size: 0.95rem;
        }
        
        .btn-register {
            background: linear-gradient(135deg, var(--primary-color) 0%, #8b85ff 100%);
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 8px;
            font-weight: 600;
            transition: all 0.3s ease;
            text-decoration: none;
            display: block;
            text-align: center;
        }
        
        .btn-register:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(108, 99, 255, 0.3);
            color: white;
        }
        
        .btn-view {
            background-color: var(--secondary-color);
            color: var(--primary-color);
            border: 2px solid var(--primary-color);
            padding: 10px 20px;
            border-radius: 8px;
            font-weight: 600;
            transition: all 0.3s ease;
            text-decoration: none;
            display: block;
            text-align: center;
            margin-bottom: 0.5rem;
        }
        
        .btn-view:hover {
            background-color: var(--primary-color);
            color: white;
        }
        
        .empty-state {
            text-align: center;
            padding: 3rem 1rem;
            background: white;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.08);
        }
        
        .empty-state i {
            font-size: 4rem;
            color: var(--primary-color);
            margin-bottom: 1rem;
            opacity: 0.5;
        }
        
        .empty-state h2 {
            color: var(--text-dark);
            margin-bottom: 0.5rem;
        }
        
        .empty-state p {
            color: var(--text-light);
            margin-bottom: 1.5rem;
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
                        <a class="nav-link active" href="viewEvents.jsp">Browse Events</a>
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
        <div class="page-header">
            <h1><i class="fas fa-search"></i> Browse All Events</h1>
            <p>Discover and register for amazing events happening around you</p>
        </div>
        
        <!-- Filter Section -->
        <div class="filter-section">
            <form method="get" action="viewEvents">
                <div class="row align-items-end">
                    <div class="col-md-8">
                        <label class="filter-title">Filter by Category:</label>
                        <select class="form-select" name="category" onchange="this.form.submit();">
                            <option value="all" <%= selectedCategory.equals("all") ? "selected" : "" %>>All Categories</option>
                            <option value="Music" <%= selectedCategory.equals("Music") ? "selected" : "" %>>Music</option>
                            <option value="Sports" <%= selectedCategory.equals("Sports") ? "selected" : "" %>>Sports</option>
                            <option value="Tech" <%= selectedCategory.equals("Tech") ? "selected" : "" %>>Tech</option>
                            <option value="Food" <%= selectedCategory.equals("Food") ? "selected" : "" %>>Food</option>
                            <option value="Art" <%= selectedCategory.equals("Art") ? "selected" : "" %>>Art</option>
                            <option value="Other" <%= selectedCategory.equals("Other") ? "selected" : "" %>>Other</option>
                        </select>
                    </div>
                    <div class="col-md-4">
                        <p style="text-align: right; color: var(--text-light); margin: 0;">
                            <strong><%= events != null ? events.size() : 0 %></strong> event(s) found
                        </p>
                    </div>
                </div>
            </form>
        </div>
        
        <!-- Events Grid -->
        <% if (events != null && !events.isEmpty()) { %>
        <div class="row g-4">
            <% for (Event event : events) { %>
            <div class="col-md-6 col-lg-4">
                <div class="event-card">
                    <img src="<%= event.getImageUrl() %>" alt="<%= event.getTitle() %>" class="event-image">
                    <div class="event-card-body">
                        <span class="event-category"><%= event.getCategory() %></span>
                        <h5 class="event-title"><%= event.getTitle() %></h5>
                        
                        <div class="event-meta">
                            <i class="fas fa-calendar"></i>
                            <span><%= event.getDate() %></span>
                        </div>
                        <div class="event-meta">
                            <i class="fas fa-clock"></i>
                            <span><%= event.getTime() %></span>
                        </div>
                        <div class="event-meta">
                            <i class="fas fa-map-marker-alt"></i>
                            <span><%= event.getLocation() %></span>
                        </div>
                        
                        <p class="event-description"><%= event.getDescription() %></p>
                        
                        <div class="event-attendees">
                            <p><i class="fas fa-users"></i> <%= event.getAttendeeCount() %>/<%= event.getMaxAttendees() %> Registered</p>
                        </div>
                        
                        <div style="margin-top: auto; display: flex; gap: 10px;">
                            <a href="eventDetails.jsp?id=<%= event.getId() %>" class="btn-view" style="flex: 1;">View Details</a>
                            <form method="post" action="registerEvent" style="flex: 1; margin: 0;">
                                <input type="hidden" name="eventId" value="<%= event.getId() %>">
                                <button type="submit" class="btn-register" style="width: 100%;">Register</button>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
            <% } %>
        </div>
        <% } else { %>
        <div class="empty-state">
            <i class="fas fa-calendar-times"></i>
            <h2>No Events Found</h2>
            <p>There are no events in the selected category. Try selecting a different category or create your own event!</p>
            <a href="createEvent.jsp" class="btn-register" style="display: inline-block;">
                <i class="fas fa-plus"></i> Create Event
            </a>
        </div>
        <% } %>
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
