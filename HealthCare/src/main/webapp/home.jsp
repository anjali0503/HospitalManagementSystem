<%-- <%@ page import="com.healthCare.DTO.Admin" %>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
HttpSession session =request.getSession(false);
    if (session == null || session.getAttribute("adminUser") == null) {
        response.sendRedirect("login.jsp?message=Please login to continue");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard | HealthCare Portal</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
    <div class="container-fluid">
        <a class="navbar-brand fw-bold" href="#">HealthCare Admin</a>
        <div class="d-flex">
            <a href="logout.jsp" class="btn btn-light btn-sm">Logout</a>
        </div>
    </div>
</nav>

<div class="container mt-5">
    <h3>Welcome, <%= ((Admin) session.getAttribute("adminUser")).getUsername() %>👋
</h3>
    <hr>

    <div class="row text-center mt-4">
        <div class="col-md-4 mb-3">
            <a href="add_patient.jsp" class="btn btn-success btn-lg w-100">Add Patient</a>
        </div>
        <div class="col-md-4 mb-3">
            <a href="list_patients.jsp" class="btn btn-info btn-lg w-100">View All Patients</a>
        </div>
        <div class="col-md-4 mb-3">
            <a href="view_feedback.jsp" class="btn btn-secondary btn-lg w-100">View Feedbacks</a>
        </div>
    </div>
</div>
</body>
</html>
 --%>
 
 
 
 
 
 <%@ page import="com.healthCare.DTO.Admin" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    if (session == null || session.getAttribute("adminUser") == null) {
        response.sendRedirect("login.jsp?message=Please login to continue");
        return;
    }
    Admin admin = (Admin) session.getAttribute("adminUser");
    String username = (admin != null && admin.getUsername() != null) ? admin.getUsername() : "Admin";
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="css/style.css">
    
</head>
<body>

<nav class="navbar navbar-dark bg-primary">
    <div class="container-fluid">
        <span class="navbar-brand mb-0 h1">HealthCare Admin</span>
        <a href="logout.jsp" class="btn btn-light btn-sm">Logout</a>
    </div>
</nav>

<div class="container mt-5">
    <h3>Welcome, <%= username %> 👋</h3>
    <hr>

    <div class="row text-center mt-4">
        <div class="col-md-4 mb-3">
            <a href="add_patient.jsp" class="btn btn-success btn-lg w-100">Add Patient</a>
        </div>
        <div class="col-md-4 mb-3">
            <a href="list_patients.jsp" class="btn btn-info btn-lg w-100">View All Patients</a>
        </div>
        <div class="col-md-4 mb-3">
            <a href="view_feedback.jsp" class="btn btn-secondary btn-lg w-100">View Feedbacks</a>
        </div>
    </div>
</div>

</body>
</html>
 