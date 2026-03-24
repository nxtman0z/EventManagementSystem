<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.ems.model.Event" %>
<%@ page import="com.ems.dao.EventDAO" %>
<%
    String userName = (String) session.getAttribute("userName");
    Integer userId = (Integer) session.getAttribute("userId");
    if (userName == null || userId == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    EventDAO eventDAO = new EventDAO();
    List<Event> events = eventDAO.getEventsByCreator(userId);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Events - Event Management System</title>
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
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .page-header h1 {
            font-size: 2rem;
            font-weight: 700;
            margin: 0;
        }
        
        .btn-create {
            background-color: white;
            color: var(--primary-color);
            border: none;
            padding: 10px 25px;
            border-radius: 25px;
            font-weight: 600;
            transition: all 0.3s ease;
            text-decoration: none;
        }
        
        .btn-create:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
        }
        
        .event-table {
            background: white;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.08);
        }
        
        .table {
            margin-bottom: 0;
        }
        
        .table thead {
            background-color: var(--secondary-color);
            border-bottom: 2px solid #e0e0e0;
        }
        
        .table thead th {
            font-weight: 700;
            color: var(--primary-color);
            padding: 1.5rem;
            border: none;
        }
        
        .table tbody td {
            padding: 1.5rem;
            vertical-align: middle;
            border-color: #f0f0f0;
        }
        
        .event-info {
            display: flex;
            align-items: center;
            gap: 15px;
        }
        
        .event-thumbnail {
            width: 60px;
            height: 60px;
            border-radius: 8px;
            object-fit: cover;
        }
        
        .event-details h5 {
            margin: 0;
            font-weight: 700;
            color: var(--text-dark);
        }
        
        .event-details p {
            margin: 0;
            font-size: 0.85rem;
            color: var(--text-light);
        }
        
        .event-category {
            display: inline-block;
            background-color: var(--secondary-color);
            color: var(--primary-color);
            padding: 4px 10px;
            border-radius: 15px;
            font-size: 0.8rem;
            font-weight: 600;
        }
        
        .attendee-badge {
            background-color: var(--secondary-color);
            color: var(--primary-color);
            padding: 6px 12px;
            border-radius: 8px;
            font-weight: 600;
            font-size: 0.9rem;
        }
        
        .action-buttons {
            display: flex;
            gap: 8px;
        }
        
        .btn-action {
            padding: 6px 12px;
            border: none;
            border-radius: 6px;
            font-size: 0.85rem;
            font-weight: 600;
            transition: all 0.3s ease;
            text-decoration: none;
            cursor: pointer;
        }
        
        .btn-view-details {
            background-color: var(--primary-color);
            color: white;
        }
        
        .btn-view-details:hover {
            background-color: #5551e1;
            color: white;
        }
        
        .btn-delete {
            background-color: #dc3545;
            color: white;
        }
        
        .btn-delete:hover {
            background-color: #c82333;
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
        
        .alert {
            border-radius: 10px;
            border: none;
            margin-bottom: 1.5rem;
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
                        <a class="nav-link active" href="myEvents.jsp">My Events</a>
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
            <div>
                <h1><i class="fas fa-list-check"></i> My Events</h1>
                <p style="margin: 0; opacity: 0.95;">Manage your created events</p>
            </div>
            <a href="createEvent.jsp" class="btn-create">
                <i class="fas fa-plus"></i> Create New Event
            </a>
        </div>
        
        <% String success = (String) request.getAttribute("success");
           if (success != null) { %>
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            <i class="fas fa-check-circle"></i> <%= success %>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
        <% } %>
        
        <!-- Events List -->
        <% if (events != null && !events.isEmpty()) { %>
        <div class="event-table">
            <table class="table">
                <thead>
                    <tr>
                        <th>Event Name</th>
                        <th>Category</th>
                        <th>Date & Time</th>
                        <th>Location</th>
                        <th>Attendees</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (Event event : events) { %>
                    <tr>
                        <td>
                            <div class="event-info">
                                <img src="<%= event.getImageUrl() %>" alt="<%= event.getTitle() %>" class="event-thumbnail">
                                <div class="event-details">
                                    <h5><%= event.getTitle() %></h5>
                                    <p><%= event.getDescription().substring(0, Math.min(50, event.getDescription().length())) %>...</p>
                                </div>
                            </div>
                        </td>
                        <td>
                            <span class="event-category"><%= event.getCategory() %></span>
                        </td>
                        <td>
                            <div>
                                <p style="margin: 0; font-weight: 600;"><%= event.getDate() %></p>
                                <p style="margin: 0; color: var(--text-light); font-size: 0.85rem;"><%= event.getTime() %></p>
                            </div>
                        </td>
                        <td>
                            <p style="margin: 0;"><%= event.getLocation() %></p>
                        </td>
                        <td>
                            <span class="attendee-badge"><%= event.getAttendeeCount() %>/<%= event.getMaxAttendees() %></span>
                        </td>
                        <td>
                            <div class="action-buttons">
                                <a href="eventDetails.jsp?id=<%= event.getId() %>" class="btn-action btn-view-details">
                                    <i class="fas fa-eye"></i> View
                                </a>
                                <a href="eventRegistrations.jsp?id=<%= event.getId() %>" class="btn-action" 
                                   style="background-color: #28a745; color: white;">
                                    <i class="fas fa-users"></i> Registrations
                                </a>
                                <a href="editEvent.jsp?id=<%= event.getId() %>" class="btn-action" 
                                   style="background-color: #17a2b8; color: white;">
                                    <i class="fas fa-edit"></i> Edit
                                </a>
                                <a href="deleteEvent?id=<%= event.getId() %>" class="btn-action btn-delete" 
                                   onclick="return confirm('Are you sure you want to delete this event?');">
                                    <i class="fas fa-trash"></i> Delete
                                </a>
                            </div>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
        <% } else { %>
        <div class="empty-state">
            <i class="fas fa-calendar-times"></i>
            <h2>No Events Created Yet</h2>
            <p>You haven't created any events yet. Start by creating your first event and inviting people to join!</p>
            <a href="createEvent.jsp" class="btn-create" style="display: inline-block; color: var(--primary-color);">
                <i class="fas fa-plus"></i> Create Your First Event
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
