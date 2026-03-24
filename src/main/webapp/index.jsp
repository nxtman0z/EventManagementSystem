<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String userName = (String) session.getAttribute("userName");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Event Management System</title>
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
            --border-radius: 15px;
        }
        
        body {
            background-color: #f8f9fa;
            color: var(--text-dark);
        }
        
        /* Navbar */
        .navbar {
            background: linear-gradient(135deg, var(--primary-color) 0%, #7c7aff 100%);
            box-shadow: 0 4px 15px rgba(108, 99, 255, 0.1);
            padding: 1rem 0;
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
        
        .btn-nav {
            border-radius: 25px;
            padding: 8px 25px;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        
        .btn-login {
            background-color: transparent;
            border: 2px solid white;
            color: white;
        }
        
        .btn-login:hover {
            background-color: white;
            color: var(--primary-color);
        }
        
        .btn-signup {
            background-color: white;
            color: var(--primary-color);
        }
        
        .btn-signup:hover {
            background-color: rgba(255, 255, 255, 0.9);
            transform: translateY(-2px);
        }
        
        /* Hero Section */
        .hero {
            background: linear-gradient(135deg, var(--primary-color) 0%, #8b85ff 100%);
            color: white;
            padding: 80px 0;
            text-align: center;
            position: relative;
            overflow: hidden;
        }
        
        .hero::before {
            content: '';
            position: absolute;
            width: 400px;
            height: 400px;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 50%;
            top: -100px;
            right: -100px;
        }
        
        .hero::after {
            content: '';
            position: absolute;
            width: 300px;
            height: 300px;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 50%;
            bottom: -100px;
            left: -100px;
        }
        
        .hero h1 {
            font-size: 3.5rem;
            font-weight: 700;
            margin-bottom: 1.5rem;
            position: relative;
            z-index: 1;
        }
        
        .hero p {
            font-size: 1.3rem;
            margin-bottom: 2rem;
            position: relative;
            z-index: 1;
            opacity: 0.95;
        }
        
        .hero .btn {
            border-radius: 30px;
            padding: 12px 40px;
            font-weight: 600;
            margin: 0 10px;
            transition: all 0.3s ease;
            position: relative;
            z-index: 1;
        }
        
        .btn-primary-hero {
            background-color: white;
            color: var(--primary-color);
            border: none;
        }
        
        .btn-primary-hero:hover {
            background-color: rgba(255, 255, 255, 0.95);
            transform: translateY(-3px);
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
        }
        
        .btn-secondary-hero {
            background-color: transparent;
            color: white;
            border: 2px solid white;
        }
        
        .btn-secondary-hero:hover {
            background-color: white;
            color: var(--primary-color);
            transform: translateY(-3px);
        }
        
        /* Featured Events Section */
        .featured-section {
            padding: 60px 0;
            background-color: #f8f9fa;
        }
        
        .section-title {
            font-size: 2.5rem;
            font-weight: 700;
            margin-bottom: 3rem;
            text-align: center;
            color: var(--text-dark);
        }
        
        .section-title::after {
            content: '';
            display: block;
            width: 100px;
            height: 5px;
            background: var(--primary-color);
            margin: 1rem auto 0;
            border-radius: 5px;
        }
        
        .event-card {
            background: white;
            border: none;
            border-radius: var(--border-radius);
            overflow: hidden;
            transition: all 0.3s ease;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.08);
            height: 100%;
        }
        
        .event-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 15px 35px rgba(108, 99, 255, 0.15);
        }
        
        .event-card img {
            height: 200px;
            object-fit: cover;
            transition: transform 0.3s ease;
        }
        
        .event-card:hover img {
            transform: scale(1.05);
        }
        
        .event-card-body {
            padding: 1.5rem;
        }
        
        .event-title {
            font-weight: 700;
            color: var(--text-dark);
            margin-bottom: 0.5rem;
        }
        
        .event-meta {
            font-size: 0.85rem;
            color: var(--text-light);
            margin-bottom: 0.5rem;
        }
        
        .event-meta i {
            color: var(--primary-color);
            margin-right: 5px;
        }
        
        .event-category {
            display: inline-block;
            background-color: var(--secondary-color);
            color: var(--primary-color);
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 0.75rem;
            font-weight: 600;
            margin-bottom: 1rem;
        }
        
        /* Footer */
        footer {
            background: linear-gradient(135deg, var(--primary-color) 0%, #7c7aff 100%);
            color: white;
            padding: 40px 0;
            margin-top: 60px;
        }
        
        footer h5 {
            font-weight: 700;
            margin-bottom: 1.5rem;
        }
        
        footer ul {
            list-style: none;
            padding: 0;
        }
        
        footer ul li {
            margin-bottom: 0.8rem;
        }
        
        footer a {
            color: rgba(255, 255, 255, 0.8);
            text-decoration: none;
            transition: all 0.3s ease;
        }
        
        footer a:hover {
            color: white;
            padding-left: 5px;
        }
        
        .footer-bottom {
            border-top: 1px solid rgba(255, 255, 255, 0.1);
            margin-top: 2rem;
            padding-top: 2rem;
            text-align: center;
        }
        
        .social-links a {
            display: inline-block;
            width: 40px;
            height: 40px;
            background-color: rgba(255, 255, 255, 0.2);
            border-radius: 50%;
            line-height: 40px;
            text-align: center;
            margin: 0 5px;
            transition: all 0.3s ease;
        }
        
        .social-links a:hover {
            background-color: white;
            color: var(--primary-color);
        }
    </style>
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg sticky-top">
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
                        <a class="nav-link" href="#featured">Featured Events</a>
                    </li>
                    <%if (userName == null) { %>
                    <li class="nav-item">
                        <a class="nav-link btn btn-nav btn-login" href="login.jsp">Login</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link btn btn-nav btn-signup" href="signup.jsp">Sign Up</a>
                    </li>
                    <% } else { %>
                    <li class="nav-item">
                        <a class="nav-link" href="dashboard.jsp">Dashboard</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#">Welcome, <%= userName %></a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link btn btn-nav btn-login" href="logout">Logout</a>
                    </li>
                    <% } %>
                </ul>
            </div>
        </div>
    </nav>
    
    <!-- Hero Section -->
    <section class="hero">
        <div class="container">
            <h1>Discover Amazing Events</h1>
            <p>Connect with your community through unforgettable experiences</p>
            <div>
                <% if (userName == null) { %>
                <a href="login.jsp" class="btn btn-primary-hero">
                    <i class="fas fa-sign-in-alt"></i> Login Now
                </a>
                <a href="signup.jsp" class="btn btn-secondary-hero">
                    <i class="fas fa-user-plus"></i> Create Account
                </a>
                <% } else { %>
                <a href="viewEvents.jsp" class="btn btn-primary-hero">
                    <i class="fas fa-search"></i> Browse Events
                </a>
                <a href="createEvent.jsp" class="btn btn-secondary-hero">
                    <i class="fas fa-plus"></i> Create Event
                </a>
                <% } %>
            </div>
        </div>
    </section>
    
    <!-- Featured Events Section -->
    <section class="featured-section" id="featured">
        <div class="container">
            <h2 class="section-title">Featured Events</h2>
            <div class="row g-4">
                <div class="col-md-6 col-lg-4">
                    <div class="event-card">
                        <img src="https://images.unsplash.com/photo-1514320291840-2e0a9bf2a9ae?w=400&h=250&fit=crop" alt="Music Festival">
                        <div class="event-card-body">
                            <span class="event-category">Music</span>
                            <h5 class="event-title">Summer Music Festival</h5>
                            <div class="event-meta">
                                <i class="fas fa-calendar"></i> June 15, 2024
                            </div>
                            <div class="event-meta">
                                <i class="fas fa-map-marker-alt"></i> Central Park
                            </div>
                            <p class="text-muted" style="font-size: 0.9rem; margin-bottom: 1rem;">Experience the best live music performances of the season.</p>
                            <a href="<% if (userName != null) { %>viewEvents.jsp<% } else { %>login.jsp<% } %>" class="btn btn-sm btn-primary" style="background-color: var(--primary-color); border: none;">Learn More</a>
                        </div>
                    </div>
                </div>
                
                <div class="col-md-6 col-lg-4">
                    <div class="event-card">
                        <img src="https://images.unsplash.com/photo-1461896836934-ffe607ba8211?w=400&h=250&fit=crop" alt="Tech Conference">
                        <div class="event-card-body">
                            <span class="event-category">Tech</span>
                            <h5 class="event-title">Tech Innovation Summit</h5>
                            <div class="event-meta">
                                <i class="fas fa-calendar"></i> July 10, 2024
                            </div>
                            <div class="event-meta">
                                <i class="fas fa-map-marker-alt"></i> Convention Center
                            </div>
                            <p class="text-muted" style="font-size: 0.9rem; margin-bottom: 1rem;">Explore cutting-edge technology and network with industry leaders.</p>
                            <a href="<% if (userName != null) { %>viewEvents.jsp<% } else { %>login.jsp<% } %>" class="btn btn-sm btn-primary" style="background-color: var(--primary-color); border: none;">Learn More</a>
                        </div>
                    </div>
                </div>
                
                <div class="col-md-6 col-lg-4">
                    <div class="event-card">
                        <img src="https://images.unsplash.com/photo-1509027923473-fc994660cb53?w=400&h=250&fit=crop" alt="Food Festival">
                        <div class="event-card-body">
                            <span class="event-category">Food</span>
                            <h5 class="event-title">Culinary Food Festival</h5>
                            <div class="event-meta">
                                <i class="fas fa-calendar"></i> August 5, 2024
                            </div>
                            <div class="event-meta">
                                <i class="fas fa-map-marker-alt"></i> Downtown Plaza
                            </div>
                            <p class="text-muted" style="font-size: 0.9rem; margin-bottom: 1rem;">Taste cuisines from around the world with top chefs.</p>
                            <a href="<% if (userName != null) { %>viewEvents.jsp<% } else { %>login.jsp<% } %>" class="btn btn-sm btn-primary" style="background-color: var(--primary-color); border: none;">Learn More</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
    
    <!-- Footer -->
    <footer>
        <div class="container">
            <div class="row">
                <div class="col-md-4">
                    <h5><i class="fas fa-calendar-alt"></i> EventHub</h5>
                    <p>Your gateway to amazing events and unforgettable experiences.</p>
                    <div class="social-links">
                        <a href="#"><i class="fab fa-facebook"></i></a>
                        <a href="#"><i class="fab fa-twitter"></i></a>
                        <a href="#"><i class="fab fa-instagram"></i></a>
                        <a href="#"><i class="fab fa-linkedin"></i></a>
                    </div>
                </div>
                <div class="col-md-4">
                    <h5>Quick Links</h5>
                    <ul>
                        <li><a href="index.jsp">Home</a></li>
                        <% if (userName != null) { %>
                        <li><a href="viewEvents.jsp">Browse Events</a></li>
                        <li><a href="myEvents.jsp">My Events</a></li>
                        <li><a href="dashboard.jsp">Dashboard</a></li>
                        <% } else { %>
                        <li><a href="login.jsp">Login</a></li>
                        <li><a href="signup.jsp">Sign Up</a></li>
                        <% } %>
                    </ul>
                </div>
                <div class="col-md-4">
                    <h5>Categories</h5>
                    <ul>
                        <li><a href="#">Music Events</a></li>
                        <li><a href="#">Sports Events</a></li>
                        <li><a href="#">Tech Conferences</a></li>
                        <li><a href="#">Food & Drink</a></li>
                    </ul>
                </div>
            </div>
            <div class="footer-bottom">
                <p>&copy; 2024 EventHub. All rights reserved. | <a href="#">Privacy Policy</a> | <a href="#">Terms of Service</a></p>
            </div>
        </div>
    </footer>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
