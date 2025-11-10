




package com.healthCare.servlet;

import java.io.*;
import com.healthCare.DAO.PatientDAO;
import com.healthCare.DTO.Patient;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

//public class PatientServlet extends HttpServlet {
//    protected void doPost(HttpServletRequest request, HttpServletResponse response)
//            throws ServletException, IOException {
//
//        String name = request.getParameter("name");
//        int age = Integer.parseInt(request.getParameter("age"));
//        String gender = request.getParameter("gender");
//        String contact = request.getParameter("contact");
//        String address = request.getParameter("address");
//
//        Patient p = new Patient();
//        p.setName(name);
//		/*
//		 * p.setAge(age); p.setGender(gender); p.setContact(contact);
//		 */
//        p.setAddress(address);
//
////        int status = PatientDAO.save(p);
//
//        response.setContentType("text/html");
//        PrintWriter out = response.getWriter();
//        if (status > 0) {
//            out.println("<h2>Patient added successfully!</h2>");
//            request.getRequestDispatcher("viewPatients.jsp").include(request, response);
//        } else {
//            out.println("<h2>Failed to add patient!</h2>");
//        }
//        out.close();
//    }
//}
