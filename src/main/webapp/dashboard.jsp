<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String userName = (String) session.getAttribute("userName");
    if (userName == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - Event Management System</title>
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
            transform: translateY(-2px);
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
        
        .welcome-section {
            background: linear-gradient(135deg, var(--primary-color) 0%, #8b85ff 100%);
            color: white;
            padding: 2rem;
            border-radius: 15px;
            margin-bottom: 2rem;
            box-shadow: 0 10px 30px rgba(108, 99, 255, 0.15);
        }
        
        .welcome-section h2 {
            font-size: 2rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
            animation: slideInDown 0.6s ease-out;
        }
        
        .welcome-section p {
            font-size: 1.1rem;
            opacity: 0.95;
            margin: 0;
            animation: slideInUp 0.6s ease-out 0.1s backwards;
        }
        
        @keyframes slideInDown {
            from {
                opacity: 0;
                transform: translateY(-30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        @keyframes slideInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        .dashboard-card {
            background: white;
            border: none;
            border-radius: 15px;
            padding: 2rem;
            text-align: center;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.08);
            transition: all 0.3s ease;
            cursor: pointer;
            height: 100%;
        }
        
        .dashboard-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 15px 40px rgba(108, 99, 255, 0.15);
        }
        
        .dashboard-card i {
            font-size: 3rem;
            color: var(--primary-color);
            margin-bottom: 1rem;
            transition: all 0.3s ease;
        }
        
        .dashboard-card:hover i {
            transform: scale(1.1);
        }
        
        .dashboard-card h3 {
            font-weight: 700;
            color: var(--text-dark);
            margin-bottom: 0.5rem;
            font-size: 1.3rem;
        }
        
        .dashboard-card p {
            color: var(--text-light);
            margin-bottom: 0;
            font-size: 0.95rem;
        }
        
        .event-count-badge {
            display: inline-block;
            background: var(--primary-color);
            color: white;
            padding: 8px 16px;
            border-radius: 20px;
            font-weight: 600;
            font-size: 0.85rem;
            margin-top: 1rem;
        }
        
        .stats-section {
            margin-bottom: 3rem;
        }
        
        .section-title {
            font-size: 1.8rem;
            font-weight: 700;
            margin-bottom: 2rem;
            color: var(--text-dark);
        }
        
        .section-title::before {
            content: '';
            display: inline-block;
            width: 5px;
            height: 30px;
            background: var(--primary-color);
            border-radius: 5px;
            margin-right: 15px;
            margin-bottom: 5px;
        }
        
        .quick-actions {
            display: flex;
            gap: 1rem;
            flex-wrap: wrap;
            margin-top: 1rem;
        }
        
        .action-btn {
            background: linear-gradient(135deg, var(--primary-color) 0%, #8b85ff 100%);
            color: white;
            border: none;
            padding: 12px 25px;
            border-radius: 25px;
            font-weight: 600;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }
        
        .action-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 25px rgba(108, 99, 255, 0.3);
            color: white;
        }
        
        .featured-stat {
            background: linear-gradient(135deg, var(--primary-color) 0%, #8b85ff 100%);
            color: white;
            padding: 1.5rem;
            border-radius: 12px;
            text-align: center;
        }
        
        .featured-stat h4 {
            font-size: 2rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
        }
        
        .featured-stat p {
            margin: 0;
            opacity: 0.9;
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
        <!-- Welcome Section -->
        <div class="welcome-section">
            <h2><i class="fas fa-wave-hand"></i> Welcome Back, <%= userName %>!</h2>
            <p>You're all set to explore and create amazing events on EventHub</p>
        </div>
        
        <!-- Quick Actions -->
        <div class="stats-section">
            <div class="quick-actions">
                <a href="createEvent.jsp" class="action-btn">
                    <i class="fas fa-plus-circle"></i> Create New Event
                </a>
                <a href="viewEvents.jsp" class="action-btn">
                    <i class="fas fa-search"></i> Browse All Events
                </a>
                <a href="myEvents.jsp" class="action-btn">
                    <i class="fas fa-star"></i> My Events
                </a>
            </div>
        </div>
        
        <!-- Dashboard Cards -->
        <div class="stats-section">
            <h3 class="section-title">Quick Access</h3>
            <div class="row g-4">
                <div class="col-md-6 col-lg-4">
                    <a href="viewEvents.jsp" style="text-decoration: none; color: inherit;">
                        <div class="dashboard-card">
                            <i class="fas fa-eye"></i>
                            <h3>Browse Events</h3>
                            <p>Discover and explore all upcoming events</p>
                            <span class="event-count-badge">View All</span>
                        </div>
                    </a>
                </div>
                
                <div class="col-md-6 col-lg-4">
                    <a href="createEvent.jsp" style="text-decoration: none; color: inherit;">
                        <div class="dashboard-card">
                            <i class="fas fa-plus-square"></i>
                            <h3>Create Event</h3>
                            <p>Create and manage your own events</p>
                            <span class="event-count-badge">Create Now</span>
                        </div>
                    </a>
                </div>
                
                <div class="col-md-6 col-lg-4">
                    <a href="myEvents.jsp" style="text-decoration: none; color: inherit;">
                        <div class="dashboard-card">
                            <i class="fas fa-list-check"></i>
                            <h3>My Events</h3>
                            <p>Manage events you've created</p>
                            <span class="event-count-badge">View Events</span>
                        </div>
                    </a>
                </div>
            </div>
        </div>
        
        <!-- Stats Section -->
        <div class="stats-section">
            <h3 class="section-title">Quick Stats</h3>
            <div class="row g-4">
                <div class="col-md-6 col-lg-4">
                    <div class="featured-stat">
                        <h4>100+</h4>
                        <p>Events Available</p>
                    </div>
                </div>
                <div class="col-md-6 col-lg-4">
                    <div class="featured-stat">
                        <h4>5000+</h4>
                        <p>Active Users</p>
                    </div>
                </div>
                <div class="col-md-6 col-lg-4">
                    <div class="featured-stat">
                        <h4>24/7</h4>
                        <p>Support Available</p>
                    </div>
                </div>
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
