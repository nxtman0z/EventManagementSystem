<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="com.ems.model.User" %>
<%@ page import="com.ems.model.Event" %>
<%@ page import="com.ems.dao.EventDAO" %>
<%@ page import="java.sql.*" %>
<%@ page import="com.ems.util.DBConnection" %>
<%
    String userName = (String) session.getAttribute("userName");
    Integer userId = (Integer) session.getAttribute("userId");
    if (userName == null || userId == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String eventIdStr = request.getParameter("id");
    Event event = null;
    List<User> registeredUsers = new ArrayList<>();
    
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
            
            // Get registered users
            String sql = "SELECT u.id, u.full_name, u.email, u.phone, r.registered_at FROM users u " +
                         "JOIN registrations r ON u.id = r.user_id " +
                         "WHERE r.event_id = ? ORDER BY r.registered_at DESC";
            
            try (Connection conn = DBConnection.getConnection();
                 PreparedStatement stmt = conn.prepareStatement(sql)) {
                stmt.setInt(1, eventId);
                ResultSet rs = stmt.executeQuery();
                
                while (rs.next()) {
                    User user = new User();
                    user.setId(rs.getInt("id"));
                    user.setFullName(rs.getString("full_name"));
                    user.setEmail(rs.getString("email"));
                    user.setPhone(rs.getString("phone"));
                    registeredUsers.add(user);
                }
            } catch (SQLException e) {
                e.printStackTrace();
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
    <title>Event Registrations - Event Management System</title>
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
        
        .event-header {
            background: linear-gradient(135deg, var(--primary-color) 0%, #8b85ff 100%);
            color: white;
            padding: 2rem;
            border-radius: 15px;
            margin-bottom: 2rem;
        }
        
        .event-header h1 {
            font-size: 2rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
        }
        
        .event-header p {
            margin: 0;
            opacity: 0.9;
        }
        
        .registrations-table {
            background: white;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.08);
            overflow: hidden;
        }
        
        .table {
            margin: 0;
        }
        
        .table thead {
            background: linear-gradient(135deg, var(--primary-color) 0%, #8b85ff 100%);
            color: white;
        }
        
        .table thead th {
            border: none;
            font-weight: 600;
            padding: 1.5rem;
        }
        
        .table tbody td {
            padding: 1.5rem;
            border-color: #e9ecef;
            vertical-align: middle;
        }
        
        .table tbody tr:hover {
            background-color: #f8f9fa;
        }
        
        .user-info {
            display: flex;
            align-items: center;
            gap: 1rem;
        }
        
        .user-avatar {
            width: 50px;
            height: 50px;
            background: var(--primary-color);
            color: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 700;
            font-size: 1.2rem;
        }
        
        .user-details h5 {
            margin: 0;
            font-weight: 600;
            color: var(--text-dark);
        }
        
        .user-details p {
            margin: 0.25rem 0 0 0;
            font-size: 0.85rem;
            color: var(--text-light);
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
            margin: 0;
        }
        
        .stats {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1.5rem;
            margin-bottom: 2rem;
        }
        
        .stat-card {
            background: white;
            padding: 1.5rem;
            border-radius: 12px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.08);
            text-align: center;
        }
        
        .stat-card h3 {
            font-size: 2rem;
            font-weight: 700;
            color: var(--primary-color);
            margin: 0;
        }
        
        .stat-card p {
            color: var(--text-light);
            margin: 0.5rem 0 0 0;
        }
        
        .back-link {
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            color: var(--primary-color);
            text-decoration: none;
            font-weight: 600;
            margin-bottom: 2rem;
            transition: all 0.3s ease;
        }
        
        .back-link:hover {
            gap: 0.8rem;
            color: #5551e1;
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
        <!-- Back Link -->
        <a href="myEvents.jsp" class="back-link">
            <i class="fas fa-arrow-left"></i> Back to My Events
        </a>
        
        <!-- Event Header -->
        <div class="event-header">
            <h1><%= event.getTitle() %></h1>
            <p><i class="fas fa-calendar"></i> <%= event.getDate() %> | <i class="fas fa-map-marker-alt"></i> <%= event.getLocation() %></p>
        </div>
        
        <!-- Stats -->
        <div class="stats">
            <div class="stat-card">
                <h3><%= registeredUsers.size() %></h3>
                <p>Total Registrations</p>
            </div>
            <div class="stat-card">
                <h3><%= event.getMaxAttendees() %></h3>
                <p>Max Capacity</p>
            </div>
            <div class="stat-card">
                <h3><%= event.getMaxAttendees() - registeredUsers.size() %></h3>
                <p>Remaining Spots</p>
            </div>
        </div>
        
        <!-- Registrations -->
        <% if (registeredUsers != null && !registeredUsers.isEmpty()) { %>
        <div class="registrations-table">
            <table class="table">
                <thead>
                    <tr>
                        <th>User Name</th>
                        <th>Email</th>
                        <th>Phone</th>
                        <th>Registered At</th>
                    </tr>
                </thead>
                <tbody>
                    <% 
                        String sql = "SELECT u.id, u.full_name, u.email, u.phone, r.registered_at FROM users u " +
                                   "JOIN registrations r ON u.id = r.user_id " +
                                   "WHERE r.event_id = ? ORDER BY r.registered_at DESC";
                        
                        try (Connection conn = DBConnection.getConnection();
                             PreparedStatement stmt = conn.prepareStatement(sql)) {
                            stmt.setInt(1, event.getId());
                            ResultSet rs = stmt.executeQuery();
                            
                            while (rs.next()) {
                    %>
                    <tr>
                        <td>
                            <div class="user-info">
                                <div class="user-avatar">
                                    <%= rs.getString("full_name").charAt(0) %>
                                </div>
                                <div class="user-details">
                                    <h5><%= rs.getString("full_name") %></h5>
                                </div>
                            </div>
                        </td>
                        <td><%= rs.getString("email") %></td>
                        <td><%= rs.getString("phone") %></td>
                        <td>
                            <% java.sql.Timestamp ts = rs.getTimestamp("registered_at");
                               if (ts != null) { %>
                                <%= new java.text.SimpleDateFormat("MMM dd, yyyy hh:mm a").format(new java.util.Date(ts.getTime())) %>
                            <% } %>
                        </td>
                    </tr>
                    <% 
                            }
                        } catch (SQLException e) {
                            e.printStackTrace();
                        }
                    %>
                </tbody>
            </table>
        </div>
        <% } else { %>
        <div class="empty-state">
            <i class="fas fa-inbox"></i>
            <h2>No Registrations Yet</h2>
            <p>No one has registered for this event yet. Share it to get more registrations!</p>
        </div>
        <% } %>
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
