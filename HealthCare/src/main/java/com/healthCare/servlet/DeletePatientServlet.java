package com.healthCare.servlet;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import com.healthCare.DAO.PatientDAO;

public class DeletePatientServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        try {
            int id = Integer.parseInt(req.getParameter("id"));
            PatientDAO dao = new PatientDAO();
            dao.deletePatient(id);
            res.sendRedirect("list_patients.jsp");
        } catch (Exception e) {
            e.printStackTrace();
            res.getWriter().println("<h3>Error deleting: " + e.getMessage() + "</h3>");
        }
    }
}
