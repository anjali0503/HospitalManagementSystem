<%@ page import="com.healthCare.DTO.Admin" %>
<%@ page session="true" %>
<%
    Admin admin = (Admin) session.getAttribute("adminUser");
    if (admin == null) {
        response.sendRedirect("login.jsp?message=Please login first");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #e0f7fa, #e3f2fd);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0;
        }

        .dashboard-card {
            background: white;
            padding: 50px 60px;
            border-radius: 15px;
            box-shadow: 0px 8px 30px rgba(0, 0, 0, 0.1);
            text-align: center;
            animation: fadeIn 0.8s ease-in-out;
            width: 90%;
            max-width: 600px;
        }

        h2 {
            color: #023e8a;
            font-weight: 600;
            margin-bottom: 15px;
        }

        hr {
            border-top: 2px solid #0077b6;
            width: 70%;
            margin: 20px auto;
        }

        .btn {
            border-radius: 10px;
            font-weight: 500;
            transition: all 0.3s ease;
            padding: 10px 20px;
            min-width: 130px;
        }

        .btn:hover {
            transform: scale(1.07);
        }

        .btn-primary {
            background-color: #0077b6;
            border: none;
        }

        .btn-primary:hover {
            background-color: #005f8a;
        }

        .btn-success {
            background-color: #00a86b;
            border: none;
        }

        .btn-success:hover {
            background-color: #008c58;
        }

        .btn-warning {
            background-color: #ffb703;
            border: none;
            color: black;
        }

        .btn-warning:hover {
            background-color: #e0a800;
        }

        .btn-danger {
            background-color: #d62828;
            border: none;
        }

        .btn-danger:hover {
            background-color: #b71c1c;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        footer {
            text-align: center;
            color: #555;
            margin-top: 25px;
            font-size: 14px;
        }
    </style>
</head>
<body>
    <div class="dashboard-card">
        <h2>Welcome, <%= admin.getUsername() %> <%-- (Role: <%= admin.getRole() %>) --%></h2>
        <hr>
        <div class="d-flex justify-content-center flex-wrap gap-3 mt-3">
            <a href="add_patient.jsp" class="btn btn-primary">Add Patient</a>
            <a href="list_patients.jsp" class="btn btn-success">View Patients</a>
            <a href="view_feedback.jsp" class="btn btn-warning">View Feedback</a>
            <a href="logout.jsp" class="btn btn-danger">Logout</a>
        </div>
        <footer class="mt-4">
            © 2025 HealthCare System | Admin Dashboard
        </footer>
    </div>
</body>
</html>
