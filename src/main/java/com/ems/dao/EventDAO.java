package com.ems.dao;

import com.ems.model.Event;
import com.ems.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class EventDAO {
    
    /**
     * Create a new event
     */
    public boolean createEvent(Event event) {
        String sql = "INSERT INTO events (title, description, date, time, location, category, max_attendees, image_url, created_by, created_at) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, NOW())";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, event.getTitle());
            stmt.setString(2, event.getDescription());
            stmt.setString(3, event.getDate());
            stmt.setString(4, event.getTime());
            stmt.setString(5, event.getLocation());
            stmt.setString(6, event.getCategory());
            stmt.setInt(7, event.getMaxAttendees());
            stmt.setString(8, event.getImageUrl());
            stmt.setInt(9, event.getCreatedBy());
            
            int rowsAffected = stmt.executeUpdate();
            return rowsAffected > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    /**
     * Get all events with attendee count
     */
    public List<Event> getAllEvents() {
        List<Event> events = new ArrayList<>();
        String sql = "SELECT e.id, e.title, e.description, e.date, e.time, e.location, e.category, " +
                     "e.max_attendees, e.image_url, e.created_by, e.created_at, " +
                     "COUNT(r.id) AS attendee_count FROM events e " +
                     "LEFT JOIN registrations r ON e.id = r.event_id " +
                     "GROUP BY e.id ORDER BY e.date DESC";
        
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                Event event = new Event();
                event.setId(rs.getInt("id"));
                event.setTitle(rs.getString("title"));
                event.setDescription(rs.getString("description"));
                event.setDate(rs.getString("date"));
                event.setTime(rs.getString("time"));
                event.setLocation(rs.getString("location"));
                event.setCategory(rs.getString("category"));
                event.setMaxAttendees(rs.getInt("max_attendees"));
                event.setImageUrl(rs.getString("image_url"));
                event.setCreatedBy(rs.getInt("created_by"));
                event.setCreatedAt(rs.getTimestamp("created_at") != null ? 
                        rs.getTimestamp("created_at").toLocalDateTime() : null);
                event.setAttendeeCount(rs.getInt("attendee_count"));
                events.add(event);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return events;
    }
    
    /**
     * Get events by category
     */
    public List<Event> getEventsByCategory(String category) {
        List<Event> events = new ArrayList<>();
        String sql = "SELECT e.id, e.title, e.description, e.date, e.time, e.location, e.category, " +
                     "e.max_attendees, e.image_url, e.created_by, e.created_at, " +
                     "COUNT(r.id) AS attendee_count FROM events e " +
                     "LEFT JOIN registrations r ON e.id = r.event_id " +
                     "WHERE e.category = ? " +
                     "GROUP BY e.id ORDER BY e.date DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, category);
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                Event event = new Event();
                event.setId(rs.getInt("id"));
                event.setTitle(rs.getString("title"));
                event.setDescription(rs.getString("description"));
                event.setDate(rs.getString("date"));
                event.setTime(rs.getString("time"));
                event.setLocation(rs.getString("location"));
                event.setCategory(rs.getString("category"));
                event.setMaxAttendees(rs.getInt("max_attendees"));
                event.setImageUrl(rs.getString("image_url"));
                event.setCreatedBy(rs.getInt("created_by"));
                event.setCreatedAt(rs.getTimestamp("created_at") != null ? 
                        rs.getTimestamp("created_at").toLocalDateTime() : null);
                event.setAttendeeCount(rs.getInt("attendee_count"));
                events.add(event);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return events;
    }
    
    /**
     * Get event by ID
     */
    public Event getEventById(int eventId) {
        String sql = "SELECT e.id, e.title, e.description, e.date, e.time, e.location, e.category, " +
                     "e.max_attendees, e.image_url, e.created_by, e.created_at, " +
                     "COUNT(r.id) AS attendee_count FROM events e " +
                     "LEFT JOIN registrations r ON e.id = r.event_id " +
                     "WHERE e.id = ? GROUP BY e.id";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, eventId);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                Event event = new Event();
                event.setId(rs.getInt("id"));
                event.setTitle(rs.getString("title"));
                event.setDescription(rs.getString("description"));
                event.setDate(rs.getString("date"));
                event.setTime(rs.getString("time"));
                event.setLocation(rs.getString("location"));
                event.setCategory(rs.getString("category"));
                event.setMaxAttendees(rs.getInt("max_attendees"));
                event.setImageUrl(rs.getString("image_url"));
                event.setCreatedBy(rs.getInt("created_by"));
                event.setCreatedAt(rs.getTimestamp("created_at") != null ? 
                        rs.getTimestamp("created_at").toLocalDateTime() : null);
                event.setAttendeeCount(rs.getInt("attendee_count"));
                return event;
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return null;
    }
    
    /**
     * Get events created by a specific user
     */
    public List<Event> getEventsByCreator(int userId) {
        List<Event> events = new ArrayList<>();
        String sql = "SELECT e.id, e.title, e.description, e.date, e.time, e.location, e.category, " +
                     "e.max_attendees, e.image_url, e.created_by, e.created_at, " +
                     "COUNT(r.id) AS attendee_count FROM events e " +
                     "LEFT JOIN registrations r ON e.id = r.event_id " +
                     "WHERE e.created_by = ? " +
                     "GROUP BY e.id ORDER BY e.date DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, userId);
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                Event event = new Event();
                event.setId(rs.getInt("id"));
                event.setTitle(rs.getString("title"));
                event.setDescription(rs.getString("description"));
                event.setDate(rs.getString("date"));
                event.setTime(rs.getString("time"));
                event.setLocation(rs.getString("location"));
                event.setCategory(rs.getString("category"));
                event.setMaxAttendees(rs.getInt("max_attendees"));
                event.setImageUrl(rs.getString("image_url"));
                event.setCreatedBy(rs.getInt("created_by"));
                event.setCreatedAt(rs.getTimestamp("created_at") != null ? 
                        rs.getTimestamp("created_at").toLocalDateTime() : null);
                event.setAttendeeCount(rs.getInt("attendee_count"));
                events.add(event);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return events;
    }
    
    /**
     * Update event
     */
    public boolean updateEvent(Event event) {
        String sql = "UPDATE events SET title = ?, description = ?, date = ?, time = ?, location = ?, " +
                     "category = ?, max_attendees = ?, image_url = ? WHERE id = ? AND created_by = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, event.getTitle());
            stmt.setString(2, event.getDescription());
            stmt.setString(3, event.getDate());
            stmt.setString(4, event.getTime());
            stmt.setString(5, event.getLocation());
            stmt.setString(6, event.getCategory());
            stmt.setInt(7, event.getMaxAttendees());
            stmt.setString(8, event.getImageUrl());
            stmt.setInt(9, event.getId());
            stmt.setInt(10, event.getCreatedBy());
            
            int rowsAffected = stmt.executeUpdate();
            return rowsAffected > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    /**
     * Delete event
     */
    public boolean deleteEvent(int eventId, int userId) {
        String sql = "DELETE FROM events WHERE id = ? AND created_by = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, eventId);
            stmt.setInt(2, userId);
            
            int rowsAffected = stmt.executeUpdate();
            return rowsAffected > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    /**
     * Get total event count
     */
    public int getTotalEventCount() {
        String sql = "SELECT COUNT(*) FROM events";
        
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            if (rs.next()) {
                return rs.getInt(1);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return 0;
    }
    
    /**
     * Get attendee count for an event
     */
    public int getAttendeeCount(int eventId) {
        String sql = "SELECT COUNT(*) FROM registrations WHERE event_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, eventId);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                return rs.getInt(1);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return 0;
    }
}
