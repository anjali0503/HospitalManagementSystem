


package com.healthCare.DAO;

import java.sql.*;
import java.util.*;
import com.healthCare.DTO.Feedback;
import com.healthCare.utils.DBConnection;

public class FeedbackDAO {
    

    
    
    DBConnection dbcon = new DBConnection();
    private static final String URL = "jdbc:mysql://localhost:3306/hospitalApplication";
    private static final String USER = "root";
    private static final String PASS = "Kaliya@100";
    private Connection getConnection() throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(URL, USER, PASS);
    }

    // CREATE
    public void addFeedback(Feedback fb) throws Exception {
        String sql = "INSERT INTO feedback (name, email, rating, comments) VALUES (?, ?, ?, ?)";
        try (Connection con = getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, fb.getName());
            ps.setString(2, fb.getEmail());
            ps.setInt(3, fb.getRating());
            ps.setString(4, fb.getComments());
            ps.executeUpdate();
        }
    }

    // READ (All Feedback)
    public List<Feedback> getAllFeedback() throws Exception {
        List<Feedback> list = new ArrayList<>();
        String sql = "SELECT * FROM feedback";
        try (Connection con = getConnection(); PreparedStatement ps = con.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Feedback fb = new Feedback();
                fb.setId(rs.getInt("id"));
                fb.setName(rs.getString("name"));
                fb.setEmail(rs.getString("email"));
                fb.setRating(rs.getInt("rating"));
                fb.setComments(rs.getString("comments"));
                list.add(fb);
            }
        }
        return list;
    }

    // FILTER (Rating >= ?)
    public List<Feedback> getFeedbackByRating(int minRating) throws Exception {
        List<Feedback> list = new ArrayList<>();
        String sql = "SELECT * FROM feedback WHERE rating >= ?";
        try (Connection con = getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, minRating);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Feedback fb = new Feedback();
                fb.setId(rs.getInt("id"));
                fb.setName(rs.getString("name"));
                fb.setEmail(rs.getString("email"));
                fb.setRating(rs.getInt("rating"));
                fb.setComments(rs.getString("comments"));
                list.add(fb);
            }
        }
        return list;
    }
    
    
    
    public List<Feedback> getFeedbackByExactRating(int rating) {
        List<Feedback> list = new ArrayList<>();
        try {
            Connection con = getConnection();
            PreparedStatement ps = con.prepareStatement("SELECT * FROM feedback WHERE rating = ?");
            ps.setInt(1, rating);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Feedback fb = new Feedback();
                fb.setId(rs.getInt("id"));
                fb.setName(rs.getString("name"));
                fb.setEmail(rs.getString("email"));
                fb.setRating(rs.getInt("rating"));
                fb.setComments(rs.getString("comments"));
                list.add(fb);
            }
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

}
