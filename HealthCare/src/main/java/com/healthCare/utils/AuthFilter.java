package com.healthCare.utils;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class AuthFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;

        HttpSession session = req.getSession(false);
        String uri = req.getRequestURI();

        //  Allow public and static resources
        if (uri.endsWith("login.jsp") ||
            uri.endsWith("login") || // <-- FIXED
            uri.endsWith("LoginServlet") ||
            uri.contains("/css/") || uri.contains("/js/") || uri.contains("/images/") ||
            uri.endsWith("register.jsp") || uri.endsWith("unauthorized.jsp")) {
            chain.doFilter(request, response);
            return;
        }

        //  Check for logged-in user
        if (session == null || session.getAttribute("adminUser") == null) {
            res.sendRedirect(req.getContextPath() + "/login.jsp?message=Please login first");
            return;
        }

        chain.doFilter(request, response);
    }

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {}
    @Override
    public void destroy() {}
}
