package com.ems.servlet;

import com.ems.util.DBConnection;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

@WebServlet("/registerEvent")
public class RegisterEventServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        
        // Check if user is logged in
        if (session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        String eventIdStr = request.getParameter("eventId");
        
        if (eventIdStr == null || eventIdStr.trim().isEmpty()) {
            response.sendRedirect("viewEvents.jsp");
            return;
        }
        
        try {
            int eventId = Integer.parseInt(eventIdStr);
            int userId = (Integer) session.getAttribute("userId");
            
            // Check if already registered
            if (isAlreadyRegistered(userId, eventId)) {
                request.setAttribute("error", "You are already registered for this event!");
                request.getRequestDispatcher("eventDetails.jsp?id=" + eventId).forward(request, response);
                return;
            }
            
            // Register user
            if (registerUserForEvent(userId, eventId)) {
                request.setAttribute("success", "Successfully registered for the event!");
                response.sendRedirect("eventDetails.jsp?id=" + eventId);
            } else {
                request.setAttribute("error", "Registration failed. Please try again.");
                request.getRequestDispatcher("eventDetails.jsp?id=" + eventId).forward(request, response);
            }
            
        } catch (NumberFormatException e) {
            response.sendRedirect("viewEvents.jsp");
        }
    }
    
    private boolean isAlreadyRegistered(int userId, int eventId) {
        String sql = "SELECT id FROM registrations WHERE user_id = ? AND event_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, userId);
            stmt.setInt(2, eventId);
            ResultSet rs = stmt.executeQuery();
            return rs.next();
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return false;
    }
    
    private boolean registerUserForEvent(int userId, int eventId) {
        String sql = "INSERT INTO registrations (user_id, event_id, registered_at) VALUES (?, ?, NOW())";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, userId);
            stmt.setInt(2, eventId);
            
            int rowsAffected = stmt.executeUpdate();
            return rowsAffected > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
