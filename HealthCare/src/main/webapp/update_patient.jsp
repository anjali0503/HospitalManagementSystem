<%@ page import="com.healthCare.DAO.PatientDAO, com.healthCare.DTO.Patient" %>
<%
    int id = Integer.parseInt(request.getParameter("id"));
    PatientDAO dao = new PatientDAO();
    Patient p = dao.getPatientById(id);
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Update Patient</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">

    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #e0f7fa, #e3f2fd);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .update-card {
            background: white;
            padding: 40px 50px;
            border-radius: 15px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
            width: 100%;
            max-width: 600px;
            animation: fadeIn 0.8s ease-in-out;
        }

        .update-card h2 {
            text-align: center;
            color: #023e8a;
            font-weight: 600;
            margin-bottom: 30px;
        }

        .form-label {
            font-weight: 500;
            color: #333;
        }

        .form-control {
            border-radius: 8px;
            border: 1px solid #ccc;
            transition: all 0.3s ease;
        }

        .form-control:focus {
            border-color: #0077b6;
            box-shadow: 0 0 0 0.2rem rgba(0, 119, 182, 0.25);
        }

        .btn-success {
            background-color: #00a86b;
            border: none;
            width: 100%;
            padding: 10px;
            border-radius: 8px;
            font-weight: 500;
            transition: all 0.3s ease;
        }

        .btn-success:hover {
            background-color: #008c58;
            transform: scale(1.03);
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-15px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>

<body>
    <div class="update-card">
        <h2>Update Patient</h2>
        <form action="UpdatePatientServlet" method="post">
            <input type="hidden" name="id" value="<%= p.getId() %>">

            <div class="mb-3">
                <label class="form-label">Name</label>
                <input type="text" name="name" value="<%= p.getName() %>" class="form-control" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Age</label>
                <input type="number" name="age" value="<%= p.getAge() %>" class="form-control" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Gender</label>
                <select name="gender" class="form-control" required>
                    <option <%= "Male".equals(p.getGender()) ? "selected" : "" %>>Male</option>
                    <option <%= "Female".equals(p.getGender()) ? "selected" : "" %>>Female</option>
                </select>
            </div>

            <div class="mb-3">
                <label class="form-label">Disease</label>
                <input type="text" name="disease" value="<%= p.getDisease() %>" class="form-control" required>
            </div>

            <button type="submit" class="btn btn-success">Update</button>
        </form>
    </div>
</body>
</html>
