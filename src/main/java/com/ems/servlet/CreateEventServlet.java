package com.ems.servlet;

import com.ems.dao.EventDAO;
import com.ems.model.Event;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/createEvent")
public class CreateEventServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        
        // Check if user is logged in
        if (session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        String title = request.getParameter("title");
        String description = request.getParameter("description");
        String date = request.getParameter("date");
        String time = request.getParameter("time");
        String location = request.getParameter("location");
        String category = request.getParameter("category");
        String maxAttendeesStr = request.getParameter("maxAttendees");
        String imageUrl = request.getParameter("imageUrl");
        
        // Validate inputs
        if (title == null || title.trim().isEmpty() ||
            description == null || description.trim().isEmpty() ||
            date == null || date.trim().isEmpty() ||
            time == null || time.trim().isEmpty() ||
            location == null || location.trim().isEmpty() ||
            category == null || category.trim().isEmpty() ||
            maxAttendeesStr == null || maxAttendeesStr.trim().isEmpty()) {
            
            request.setAttribute("error", "All required fields must be filled!");
            request.getRequestDispatcher("createEvent.jsp").forward(request, response);
            return;
        }
        
        try {
            int maxAttendees = Integer.parseInt(maxAttendeesStr);
            
            if (maxAttendees <= 0) {
                request.setAttribute("error", "Max attendees must be greater than 0!");
                request.getRequestDispatcher("createEvent.jsp").forward(request, response);
                return;
            }
            
            int userId = (Integer) session.getAttribute("userId");
            
            Event event = new Event(
                title.trim(),
                description.trim(),
                date,
                time,
                location.trim(),
                category,
                maxAttendees,
                imageUrl != null && !imageUrl.trim().isEmpty() ? imageUrl.trim() : 
                    "https://via.placeholder.com/400x250?text=" + title.replace(" ", "+"),
                userId
            );
            
            EventDAO eventDAO = new EventDAO();
            
            if (eventDAO.createEvent(event)) {
                request.setAttribute("success", "Event created successfully!");
                request.getRequestDispatcher("myEvents.jsp").forward(request, response);
            } else {
                request.setAttribute("error", "Failed to create event. Please try again.");
                request.getRequestDispatcher("createEvent.jsp").forward(request, response);
            }
            
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid input for max attendees!");
            request.getRequestDispatcher("createEvent.jsp").forward(request, response);
        }
    }
}
