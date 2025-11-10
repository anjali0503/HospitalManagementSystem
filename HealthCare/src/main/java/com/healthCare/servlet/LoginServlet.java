//package com.healthCare.servlet;
//
//import jakarta.servlet.*;
//import jakarta.servlet.http.*;
//import java.io.IOException;
//import com.healthCare.DAO.AdminDAO;
//import com.healthCare.DTO.Admin;
//
//public class LoginServlet extends HttpServlet {
//    protected void doPost(HttpServletRequest request, HttpServletResponse response)
//            throws ServletException, IOException {
//
//        String username = request.getParameter("username");
//        String password = request.getParameter("password");
//
//        AdminDAO dao = new AdminDAO();
//        Admin admin = dao.validateAdmin(username, password);
//
//        if (admin != null) {
//            HttpSession session = request.getSession();
//            session.setAttribute("adminUser", admin);
//            session.setAttribute("username", admin.getUsername());
//            session.setAttribute("role", admin.getRole());
//
//            // Redirect according to role
//            if ("ADMIN".equalsIgnoreCase(admin.getRole())) {
//                response.sendRedirect(request.getContextPath() + "/admin_dashboard.jsp");
//            } else if ("USER".equalsIgnoreCase(admin.getRole())) {
//                response.sendRedirect(request.getContextPath() + "/user_dashboard.jsp");
//            } else {
//                response.sendRedirect(request.getContextPath() + "/login.jsp?message=Invalid role");
//            }
//        } else {
//            response.sendRedirect(request.getContextPath() + "/login.jsp?message=Invalid username or password");
//        }
//    }
//}


package com.healthCare.servlet;

import java.io.IOException;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import com.healthCare.DAO.AdminDAO;
import com.healthCare.DTO.Admin;
import java.util.logging.Logger;

public class LoginServlet extends HttpServlet {
    private static final Logger logger = Logger.getLogger(LoginServlet.class.getName());

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        logger.info("Login attempt for username: " + username);
        System.out.println(" Login Attempt for: " + username);

        AdminDAO dao = new AdminDAO();
        Admin admin = dao.validateAdmin(username, password);

        if (admin != null) {
            logger.info(" Login successful for: " + username + " | Role: " + admin.getRole());
            System.out.println(" Login successful for: " + username + " | Role: " + admin.getRole());

            HttpSession session = request.getSession();
            session.setAttribute("adminUser", admin);

            if ("ADMIN".equalsIgnoreCase(admin.getRole())) {
                response.sendRedirect("admin_dashboard.jsp");
            } else if ("USER".equalsIgnoreCase(admin.getRole())) {
                response.sendRedirect("user_dashboard.jsp");
            } else {
                response.sendRedirect("home.jsp");
            }
        } else {
            logger.warning(" Login failed for username: " + username);
            System.out.println(" Login failed for username: " + username);
            response.sendRedirect("login.jsp?message=Invalid Username or Password");
        }
    }
}
