package com.ems.servlet;

import com.ems.dao.EventDAO;
import com.ems.model.Event;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/viewEvents")
public class ViewEventsServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String category = request.getParameter("category");
        EventDAO eventDAO = new EventDAO();
        List<Event> events;
        
        if (category != null && !category.trim().isEmpty() && !category.equals("all")) {
            events = eventDAO.getEventsByCategory(category);
        } else {
            events = eventDAO.getAllEvents();
        }
        
        request.setAttribute("events", events);
        request.setAttribute("selectedCategory", category != null ? category : "all");
        request.getRequestDispatcher("viewEvents.jsp").forward(request, response);
    }
}
