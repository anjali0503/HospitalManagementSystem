<%-- <%@ page import="java.util.*, com.healthCare.DAO.PatientDAO, com.healthCare.DTO.Patient" %>
<html>
<head>
<title>Patients List</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">

<style>
    body {
        background: linear-gradient(135deg, #e0f7fa, #e3f2fd);
        font-family: 'Segoe UI', sans-serif;
        color: #333;
        min-height: 100vh;
    }

    h2 {
        text-align: center;
        margin-bottom: 30px;
        color: #0077b6;
        font-weight: 600;
        text-transform: uppercase;
        letter-spacing: 1px;
        border-bottom: 3px solid #00b4d8;
        display: inline-block;
        padding-bottom: 8px;
    }

    .container {
        background: white;
        border-radius: 12px;
        padding: 30px;
        box-shadow: 0px 4px 12px rgba(0,0,0,0.1);
        margin-top: 40px;
    }

    .btn-primary {
        background-color: #0096c7;
        border: none;
    }

    .btn-primary:hover {
        background-color: #0077b6;
    }

    .table {
        border-radius: 10px;
        overflow: hidden;
        background-color: white;
    }

    .table th {
        background-color: #0077b6;
        color: white;
        text-align: center;
        vertical-align: middle;
    }

    .table td {
        vertical-align: middle;
        text-align: center;
    }

    tr:nth-child(even) {
        background-color: #f1f9ff;
    }

    .btn-warning {
        background-color: #ffb703;
        border: none;
    }

    .btn-warning:hover {
        background-color: #faa307;
    }

    .btn-danger {
        background-color: #e63946;
        border: none;
    }

    .btn-danger:hover {
        background-color: #d00000;
    }

    a.btn-link {
        display: inline-block;
        text-decoration: none;
        color: #0077b6;
        font-weight: bold;
        margin-top: 20px;
        border: 2px solid #0077b6;
        border-radius: 8px;
        padding: 8px 16px;
        transition: 0.3s;
    }

    a.btn-link:hover {
        background-color: #0077b6;
        color: white;
    }

    /* 🔍 Search Bar Style */
    #searchInput {
        width: 300px;
        padding: 8px 12px;
        margin-bottom: 20px;
        border-radius: 8px;
        border: 1px solid #ccc;
        font-size: 15px;
        transition: all 0.3s ease;
    }

    #searchInput:focus {
        outline: none;
        border-color: #0077b6;
        box-shadow: 0 0 6px rgba(0, 119, 182, 0.3);
    }
</style>
</head>

<body class="d-flex flex-column align-items-center">

<div class="container">
    <h2>Registered Patients</h2>
    <div class="d-flex justify-content-between align-items-center mb-3">
        <!-- 🔍 Search Input -->
        <input type="text" id="searchInput" placeholder="Search by name, gender, or disease...">
        
        <a href="add_patient.jsp" class="btn btn-primary">+ Add New Patient</a>
    </div>

    <table class="table table-bordered table-striped" id="patientTable">
        <thead>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Age</th>
            <th>Gender</th>
            <th>Disease</th>
            <th>Actions</th>
        </tr>
        </thead>
        <tbody>
        <%
            PatientDAO dao = new PatientDAO();
            List<Patient> list = dao.getAllPatients();
            for (Patient p : list) {
        %>
        <tr>
            <td><%= p.getId() %></td>
            <td><%= p.getName() %></td>
            <td><%= p.getAge() %></td>
            <td><%= p.getGender() %></td>
            <td><%= p.getDisease() %></td>
            <td>
                <a href="update_patient.jsp?id=<%= p.getId() %>" class="btn btn-warning btn-sm">Edit</a>
                <a href="DeletePatientServlet?id=<%= p.getId() %>" class="btn btn-danger btn-sm" onclick="return confirm('Are you sure you want to delete this record?')">Delete</a>
            </td>
        </tr>
        <%
            }
        %>
        </tbody>
    </table>
</div>

<a href="index.jsp" class="btn btn-link mt-3">Back To Dashboard Page</a>

<!-- 🔎 JavaScript for Live Search -->
<script>
    document.getElementById("searchInput").addEventListener("keyup", function() {
        let filter = this.value.toLowerCase();
        let rows = document.querySelectorAll("#patientTable tbody tr");

        rows.forEach(row => {
            let text = row.innerText.toLowerCase();
            row.style.display = text.includes(filter) ? "" : "none";
        });
    });
</script>

</body>
</html>
 --%>
 
 
 
 
 <%@ page import="java.util.*, com.healthCare.DAO.PatientDAO, com.healthCare.DTO.Patient" %>
<html>
<head>
<title>Patients List</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">

<style>
    body {
        background: linear-gradient(135deg, #e0f7fa, #e3f2fd);
        font-family: 'Segoe UI', sans-serif;
        color: #333;
        min-height: 100vh;
    }

    h2 {
        text-align: center;
        margin-bottom: 30px;
        color: #0077b6;
        font-weight: 600;
        text-transform: uppercase;
        letter-spacing: 1px;
        border-bottom: 3px solid #00b4d8;
        display: inline-block;
        padding-bottom: 8px;
    }

    .container {
        background: white;
        border-radius: 12px;
        padding: 30px;
        box-shadow: 0px 4px 12px rgba(0,0,0,0.1);
        margin-top: 40px;
    }

    .btn-primary {
        background-color: #0096c7;
        border: none;
    }

    .btn-primary:hover {
        background-color: #0077b6;
    }

    .btn-warning {
        background-color: #ffb703;
        border: none;
    }

    .btn-warning:hover {
        background-color: #faa307;
    }

    .btn-danger {
        background-color: #e63946;
        border: none;
    }

    .btn-danger:hover {
        background-color: #d00000;
    }

    a.btn-link {
        display: inline-block;
        text-decoration: none;
        color: #0077b6;
        font-weight: bold;
        margin-top: 20px;
        border: 2px solid #0077b6;
        border-radius: 8px;
        padding: 8px 16px;
        transition: 0.3s;
    }

    a.btn-link:hover {
        background-color: #0077b6;
        color: white;
    }

    /* 🔍 Search Bar */
    #searchInput {
        width: 300px;
        padding: 8px 12px;
        margin-bottom: 20px;
        border-radius: 8px;
        border: 1px solid #ccc;
        font-size: 15px;
        transition: all 0.3s ease;
    }

    #searchInput:focus {
        outline: none;
        border-color: #0077b6;
        box-shadow: 0 0 6px rgba(0, 119, 182, 0.3);
    }

    /* 📜 Scrollable Table */
    .table-container {
        max-height: 400px;
        overflow-y: auto;
        border-radius: 10px;
    }

    .table {
        border-radius: 10px;
        overflow: hidden;
        background-color: white;
    }

    .table thead th {
        position: sticky;
        top: 0;
        background-color: #0077b6 !important;
        color: white;
        text-align: center;
        vertical-align: middle;
        z-index: 2;
    }

    .table td {
        text-align: center;
        vertical-align: middle;
    }

    tr:nth-child(even) {
        background-color: #f1f9ff;
    }

    /* Scrollbar */
    .table-container::-webkit-scrollbar {
        width: 8px;
    }

    .table-container::-webkit-scrollbar-thumb {
        background-color: #90e0ef;
        border-radius: 10px;
    }

    .table-container::-webkit-scrollbar-thumb:hover {
        background-color: #0077b6;
    }

    /* Responsive tweak */
    @media (max-width: 768px) {
        #searchInput {
            width: 100%;
            margin-bottom: 15px;
        }
    }
</style>
</head>

<body class="d-flex flex-column align-items-center">

<div class="container">
    <h2>Registered Patients</h2>
    
    <div class="d-flex justify-content-between align-items-center flex-wrap mb-3">
        <!--  Search Input -->
        <input type="text" id="searchInput" placeholder="Search by name, gender, or disease...">
        <a href="add_patient.jsp" class="btn btn-primary mt-2 mt-md-0">+ Add New Patient</a>
    </div>

    <!--  Scrollable Table -->
    <div class="table-container">
        <table class="table table-bordered table-striped" id="patientTable">
            <thead>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Age</th>
                <th>Gender</th>
                <th>Disease</th>
                <th>Actions</th>
            </tr>
            </thead>
            <tbody>
            <%
                PatientDAO dao = new PatientDAO();
                List<Patient> list = dao.getAllPatients();
                for (Patient p : list) {
            %>
            <tr>
                <td><%= p.getId() %></td>
                <td><%= p.getName() %></td>
                <td><%= p.getAge() %></td>
                <td><%= p.getGender() %></td>
                <td><%= p.getDisease() %></td>
                <td>
                    <a href="update_patient.jsp?id=<%= p.getId() %>" class="btn btn-warning btn-sm">Edit</a>
                    <a href="DeletePatientServlet?id=<%= p.getId() %>" 
                       class="btn btn-danger btn-sm"
                       onclick="return confirm('Are you sure you want to delete this record?')">Delete</a>
                </td>
            </tr>
            <%
                }
            %>
            </tbody>
        </table>
    </div>
</div>

<a href="admin_dashboard.jsp" class="btn btn-link mt-3">Back To Dashboard Page</a>

<!--  Live Search Functionality -->
<script>
    document.getElementById("searchInput").addEventListener("keyup", function() {
        let filter = this.value.toLowerCase();
        let rows = document.querySelectorAll("#patientTable tbody tr");

        rows.forEach(row => {
            let text = row.innerText.toLowerCase();
            row.style.display = text.includes(filter) ? "" : "none";
        });
    });
</script>

</body>
</html>
 