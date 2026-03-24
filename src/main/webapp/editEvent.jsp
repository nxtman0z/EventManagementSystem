<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.ems.model.Event" %>
<%@ page import="com.ems.dao.EventDAO" %>
<%
    String userName = (String) session.getAttribute("userName");
    Integer userId = (Integer) session.getAttribute("userId");
    if (userName == null || userId == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String eventIdStr = request.getParameter("id");
    Event event = null;
    
    if (eventIdStr != null && !eventIdStr.trim().isEmpty()) {
        try {
            int eventId = Integer.parseInt(eventIdStr);
            EventDAO eventDAO = new EventDAO();
            event = eventDAO.getEventById(eventId);
            
            // Check if user is the creator
            if (event == null || event.getCreatedBy() != userId) {
                response.sendRedirect("myEvents.jsp");
                return;
            }
        } catch (NumberFormatException e) {
            response.sendRedirect("myEvents.jsp");
            return;
        }
    } else {
        response.sendRedirect("myEvents.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Event - Event Management System</title>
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
            text-align: center;
        }
        
        .page-header h1 {
            font-size: 2rem;
            font-weight: 700;
            margin: 0;
        }
        
        .form-container {
            background: white;
            padding: 2rem;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.08);
            max-width: 800px;
            margin: 0 auto;
        }
        
        .form-section {
            margin-bottom: 2rem;
        }
        
        .form-section-title {
            font-size: 1.2rem;
            font-weight: 700;
            color: var(--primary-color);
            margin-bottom: 1rem;
            padding-bottom: 0.5rem;
            border-bottom: 2px solid var(--secondary-color);
        }
        
        .form-group {
            margin-bottom: 1.5rem;
        }
        
        .form-label {
            font-weight: 600;
            color: var(--text-dark);
            margin-bottom: 0.5rem;
            display: block;
        }
        
        .required {
            color: #dc3545;
        }
        
        .form-control {
            border: 2px solid #e0e0e0;
            border-radius: 10px;
            padding: 12px 15px;
            font-size: 0.95rem;
            transition: all 0.3s ease;
        }
        
        .form-control:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 0.2rem rgba(108, 99, 255, 0.25);
            outline: none;
        }
        
        .form-select {
            border: 2px solid #e0e0e0;
            border-radius: 10px;
            padding: 12px 15px;
            font-size: 0.95rem;
            transition: all 0.3s ease;
        }
        
        .form-select:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 0.2rem rgba(108, 99, 255, 0.25);
        }
        
        textarea.form-control {
            min-height: 120px;
            resize: vertical;
        }
        
        .form-text {
            font-size: 0.85rem;
            color: var(--text-light);
            margin-top: 0.5rem;
        }
        
        .button-group {
            display: flex;
            gap: 1rem;
            margin-top: 2rem;
        }
        
        .btn-submit {
            background: linear-gradient(135deg, var(--primary-color) 0%, #8b85ff 100%);
            color: white;
            border: none;
            padding: 12px 30px;
            border-radius: 10px;
            font-weight: 600;
            font-size: 1rem;
            transition: all 0.3s ease;
            flex: 1;
        }
        
        .btn-submit:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(108, 99, 255, 0.3);
            color: white;
        }
        
        .btn-cancel {
            background-color: #e9ecef;
            color: var(--text-dark);
            border: none;
            padding: 12px 30px;
            border-radius: 10px;
            font-weight: 600;
            font-size: 1rem;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }
        
        .btn-cancel:hover {
            background-color: #dee2e6;
            color: var(--text-dark);
        }
        
        .alert {
            border-radius: 10px;
            border: none;
            margin-bottom: 1.5rem;
        }
        
        .alert-danger {
            background-color: #fee;
            color: #c00;
        }
        
        .alert-success {
            background-color: #efe;
            color: #060;
        }
        
        .info-box {
            background: var(--secondary-color);
            border-left: 4px solid var(--primary-color);
            padding: 1rem;
            border-radius: 8px;
            margin-bottom: 2rem;
        }
        
        .info-box p {
            margin: 0;
            color: var(--text-dark);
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
        <!-- Page Header -->
        <div class="page-header">
            <h1><i class="fas fa-edit"></i> Edit Event</h1>
        </div>
        
        <!-- Form -->
        <div class="form-container">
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
            
            <div class="info-box">
                <p><i class="fas fa-info-circle"></i> Update the event details below. Note: Attendee registrations cannot be changed.</p>
            </div>
            
            <form id="editEventForm" method="post" action="editEvent" novalidate>
                <input type="hidden" name="eventId" value="<%= event.getId() %>">
                
                <!-- Event Details Section -->
                <div class="form-section">
                    <div class="form-section-title">
                        <i class="fas fa-details"></i> Event Details
                    </div>
                    <div class="row">
                        <div class="col-md-6">
                            <div class="form-group">
                                <label class="form-label">Event Name<span class="required">*</span></label>
                                <input type="text" class="form-control" name="title"
                                       value="<%= event.getTitle() %>" placeholder="Enter event name" required>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="form-group">
                                <label class="form-label">Category<span class="required">*</span></label>
                                <select class="form-select" name="category" required>
                                    <option value="">Select a category</option>
                                    <option value="Tech" <%= event.getCategory().equals("Tech") ? "selected" : "" %>>Tech</option>
                                    <option value="Music" <%= event.getCategory().equals("Music") ? "selected" : "" %>>Music</option>
                                    <option value="Sports" <%= event.getCategory().equals("Sports") ? "selected" : "" %>>Sports</option>
                                    <option value="Food" <%= event.getCategory().equals("Food") ? "selected" : "" %>>Food</option>
                                    <option value="Art" <%= event.getCategory().equals("Art") ? "selected" : "" %>>Art</option>
                                    <option value="Business" <%= event.getCategory().equals("Business") ? "selected" : "" %>>Business</option>
                                </select>
                            </div>
                        </div>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label">Description<span class="required">*</span></label>
                        <textarea class="form-control" name="description"
                                  placeholder="Enter event description" required><%= event.getDescription() %></textarea>
                    </div>
                </div>
                
                <!-- Event Logistics -->
                <div class="form-section">
                    <div class="form-section-title">
                        <i class="fas fa-map-marker-alt"></i> Event Logistics
                    </div>
                    <div class="row">
                        <div class="col-md-6">
                            <div class="form-group">
                                <label class="form-label">Date<span class="required">*</span></label>
                                <input type="date" class="form-control" name="date"
                                       value="<%= event.getDate() %>" required>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="form-group">
                                <label class="form-label">Time<span class="required">*</span></label>
                                <input type="time" class="form-control" name="time"
                                       value="<%= event.getTime() %>" required>
                            </div>
                        </div>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label">Location<span class="required">*</span></label>
                        <input type="text" class="form-control" name="location"
                               value="<%= event.getLocation() %>" placeholder="Enter event location" required>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label">Max Attendees<span class="required">*</span></label>
                        <input type="number" class="form-control" name="maxAttendees"
                               value="<%= event.getMaxAttendees() %>" min="1" placeholder="Enter max attendees" required>
                        <small class="form-text">Current registrations: <%= event.getAttendeeCount() %> / <%= event.getMaxAttendees() %></small>
                    </div>
                </div>
                
                <!-- Image Section -->
                <div class="form-section">
                    <div class="form-section-title">
                        <i class="fas fa-image"></i> Event Image
                    </div>
                    <div class="form-group">
                        <label class="form-label">Image URL (Optional)</label>
                        <input type="url" class="form-control" name="imageUrl"
                               value="<%= event.getImageUrl() != null ? event.getImageUrl() : "" %>" 
                               placeholder="https://example.com/image.jpg">
                        <small class="form-text">Leave empty for default placeholder</small>
                    </div>
                    
                    <% if (event.getImageUrl() != null && !event.getImageUrl().isEmpty()) { %>
                    <div class="form-group">
                        <label class="form-label">Current Image Preview:</label>
                        <img src="<%= event.getImageUrl() %>" alt="<%= event.getTitle() %>" 
                             style="max-width: 300px; height: auto; border-radius: 10px;">
                    </div>
                    <% } %>
                </div>
                
                <!-- Buttons -->
                <div class="button-group">
                    <button type="submit" class="btn-submit">
                        <i class="fas fa-save"></i> Save Changes
                    </button>
                    <a href="myEvents.jsp" class="btn-cancel">
                        <i class="fas fa-times"></i> Cancel
                    </a>
                </div>
            </form>
        </div>
    </div>
    
    <!-- Footer -->
    <footer>
        <div class="container">
            <p>&copy; 2026 EventHub. All rights reserved.</p>
        </div>
    </footer>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
