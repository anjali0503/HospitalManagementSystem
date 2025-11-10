package com.healthCare.DAO;

import java.sql.*;
import java.util.*;

import com.healthCare.DTO.Patient;

public class PatientDAO {
	private static final String URL = "jdbc:mysql://localhost:3306/hospitalApplication";
	private static final String USER = "root";
	private static final String PASS = "Kaliya@100";

	private Connection getConnection() throws Exception {
		Class.forName("com.mysql.cj.jdbc.Driver");
		return DriverManager.getConnection(URL, USER, PASS);
	}

	// CREATE
	public void addPatient(Patient p) throws Exception {
		String sql = "INSERT INTO 	patientsDtls (name, age, gender, disease,patient_id,treatment,contact,fees) VALUES (?, ?, ?, ?,?,?,?,?)";
		try (Connection con = getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
			ps.setString(1, p.getName());
			ps.setInt(2, p.getAge());
			ps.setString(3, p.getGender());
			ps.setString(4, p.getDisease());
			String patientId = "PAT" + System.currentTimeMillis();
			ps.setString(5, patientId);
			ps.setString(6, p.getDisease());
			ps.setString(7, p.getContact());
			ps.setDouble(8, 8.0);
			ps.executeUpdate();
		}
	}

	// READ (list all)
	public List<Patient> getAllPatients() throws Exception {
		List<Patient> list = new ArrayList<>();
		String sql = "SELECT * FROM patientsDtls";
		try (Connection con = getConnection();
				PreparedStatement ps = con.prepareStatement(sql);
				ResultSet rs = ps.executeQuery()) {
			while (rs.next()) {
				Patient p = new Patient();
				p.setId(rs.getInt("id"));
				p.setName(rs.getString("name"));
				p.setAge(rs.getInt("age"));
				p.setGender(rs.getString("gender"));
				p.setDisease(rs.getString("disease"));
				p.setContact(rs.getString("contact"));
				list.add(p);
			}
		}
		return list;
	}

	// READ (by ID)
	public Patient getPatientById(int id) throws Exception {
		String sql = "SELECT * FROM patientsDtls WHERE id=?";
		try (Connection con = getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
			ps.setInt(1, id);
			ResultSet rs = ps.executeQuery();
			if (rs.next()) {
				Patient p = new Patient();
				p.setId(rs.getInt("id"));
				p.setName(rs.getString("name"));
				p.setAge(rs.getInt("age"));
				p.setGender(rs.getString("gender"));
				p.setDisease(rs.getString("disease"));
				p.setContact(rs.getString("contact"));
				return p;
			}
		}
		return null;
	}

	// UPDATE
	public void updatePatient(Patient p) throws Exception {
		String sql = "UPDATE patientsDtls SET name=?, age=?, gender=?, disease=? WHERE id=?";
		try (Connection con = getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
			ps.setString(1, p.getName());
			ps.setInt(2, p.getAge());
			ps.setString(3, p.getGender());
			ps.setString(4, p.getDisease());
			ps.setInt(5, p.getId());
			
			ps.executeUpdate();
		}
	}

	

	// DELETE
	public void deletePatient(int id) throws Exception {
		String sql = "DELETE FROM patientsDtls WHERE id=?";
		try (Connection con = getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
			ps.setInt(1, id);
			ps.executeUpdate();
		}
	}
}
