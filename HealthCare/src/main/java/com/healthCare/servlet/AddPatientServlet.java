package com.healthCare.servlet;


import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import com.healthCare.DAO.PatientDAO;
import com.healthCare.DTO.Patient;

public class AddPatientServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        try {
            Patient p = new Patient();
            p.setName(req.getParameter("name"));
            p.setAge(Integer.parseInt(req.getParameter("age")));
            p.setGender(req.getParameter("gender"));
            p.setDisease(req.getParameter("disease"));

            PatientDAO dao = new PatientDAO();
            dao.addPatient(p);
            res.sendRedirect("list_patients.jsp");
        } catch (Exception e) {
            e.printStackTrace();
            res.getWriter().println("<h3>Error: " + e.getMessage() + "</h3>");
        }
    }
}
