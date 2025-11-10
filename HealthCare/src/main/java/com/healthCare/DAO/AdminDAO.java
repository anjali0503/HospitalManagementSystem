package com.healthCare.DAO;

import java.sql.*;
import com.healthCare.utils.DBConnection;
import com.healthCare.DTO.Admin;

public class AdminDAO {
	public Admin validateAdmin(String username, String password) {
	    Admin admin = null;
	    try {
	        Connection conn = DBConnection.getConnection();
	        String query = "SELECT * FROM admin_users WHERE username=? AND password=?";
	        PreparedStatement ps = conn.prepareStatement(query);
	        ps.setString(1, username);
	        ps.setString(2, password);

	        ResultSet rs = ps.executeQuery();
	        if (rs.next()) {
	            admin = new Admin();
	            admin.setUsername(rs.getString("username"));
	            admin.setPassword(rs.getString("password"));
	            admin.setRole(rs.getString("role"));  //  fetch role
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return admin;
	}

}
