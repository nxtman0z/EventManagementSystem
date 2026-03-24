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

@WebServlet("/editEvent")
public class EditEventServlet extends HttpServlet {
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
        String title = request.getParameter("title");
        String description = request.getParameter("description");
        String date = request.getParameter("date");
        String time = request.getParameter("time");
        String location = request.getParameter("location");
        String category = request.getParameter("category");
        String maxAttendeesStr = request.getParameter("maxAttendees");
        String imageUrl = request.getParameter("imageUrl");
        
        // Validate inputs
        if (eventIdStr == null || eventIdStr.trim().isEmpty() ||
            title == null || title.trim().isEmpty() ||
            description == null || description.trim().isEmpty() ||
            date == null || date.trim().isEmpty() ||
            time == null || time.trim().isEmpty() ||
            location == null || location.trim().isEmpty() ||
            category == null || category.trim().isEmpty() ||
            maxAttendeesStr == null || maxAttendeesStr.trim().isEmpty()) {
            
            request.setAttribute("error", "All required fields must be filled!");
            request.getRequestDispatcher("editEvent.jsp?id=" + eventIdStr).forward(request, response);
            return;
        }
        
        try {
            int eventId = Integer.parseInt(eventIdStr);
            int maxAttendees = Integer.parseInt(maxAttendeesStr);
            int userId = (Integer) session.getAttribute("userId");
            
            if (maxAttendees <= 0) {
                request.setAttribute("error", "Max attendees must be greater than 0!");
                request.getRequestDispatcher("editEvent.jsp?id=" + eventId).forward(request, response);
                return;
            }
            
            Event event = new Event();
            event.setId(eventId);
            event.setTitle(title.trim());
            event.setDescription(description.trim());
            event.setDate(date);
            event.setTime(time);
            event.setLocation(location.trim());
            event.setCategory(category);
            event.setMaxAttendees(maxAttendees);
            event.setImageUrl(imageUrl != null && !imageUrl.trim().isEmpty() ? imageUrl.trim() : 
                "https://via.placeholder.com/400x250?text=" + title.replace(" ", "+"));
            event.setCreatedBy(userId);
            
            EventDAO eventDAO = new EventDAO();
            
            if (eventDAO.updateEvent(event)) {
                request.setAttribute("success", "Event updated successfully!");
                response.sendRedirect("myEvents.jsp");
            } else {
                request.setAttribute("error", "Failed to update event. Make sure you are the event creator.");
                request.getRequestDispatcher("editEvent.jsp?id=" + eventId).forward(request, response);
            }
            
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid input for event ID or max attendees!");
            request.getRequestDispatcher("editEvent.jsp?id=" + eventIdStr).forward(request, response);
        }
    }
}
