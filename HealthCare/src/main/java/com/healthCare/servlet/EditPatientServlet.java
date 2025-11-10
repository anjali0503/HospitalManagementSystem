package com.healthCare.servlet;



import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

import com.healthCare.DAO.PatientDAO;
import com.healthCare.DTO.Patient;


public class EditPatientServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            Patient p = new PatientDAO().getPatientById(id);
            request.setAttribute("patient", p);
            RequestDispatcher rd = request.getRequestDispatcher("editPatient.jsp");
            rd.forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
