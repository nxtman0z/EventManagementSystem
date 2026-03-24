package com.ems.servlet;

import com.ems.dao.EventDAO;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/deleteEvent")
public class DeleteEventServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        
        // Check if user is logged in
        if (session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        String eventIdStr = request.getParameter("id");
        
        if (eventIdStr == null || eventIdStr.trim().isEmpty()) {
            response.sendRedirect("myEvents.jsp");
            return;
        }
        
        try {
            int eventId = Integer.parseInt(eventIdStr);
            int userId = (Integer) session.getAttribute("userId");
            
            EventDAO eventDAO = new EventDAO();
            
            if (eventDAO.deleteEvent(eventId, userId)) {
                request.setAttribute("success", "Event deleted successfully!");
                response.sendRedirect("myEvents.jsp");
            } else {
                request.setAttribute("error", "You are not authorized to delete this event!");
                response.sendRedirect("myEvents.jsp");
            }
            
        } catch (NumberFormatException e) {
            response.sendRedirect("myEvents.jsp");
        }
    }
}
