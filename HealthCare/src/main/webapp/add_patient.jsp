<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add New Patient</title>
    
    <!-- Inline Hospital-Themed CSS -->
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            margin: 0;
            padding: 0;
            background: 
                linear-gradient(rgba(255, 255, 255, 0.9), rgba(255, 255, 255, 0.9)),
                url('https://images.unsplash.com/photo-1584515933487-779824d29309')
                no-repeat center center fixed;
            background-size: cover;
            color: #333;
            min-height: 100vh;
        }

        .container {
            background-color: rgba(255, 255, 255, 0.95);
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.1);
            max-width: 600px;
            margin: 80px auto;
            padding: 30px 40px;
        }

        h2 {
            color: #0078d4;
            text-align: center;
            margin-bottom: 30px;
            font-weight: 600;
        }

        label {
            font-weight: 500;
            margin-bottom: 5px;
            display: block;
            color: #004080;
        }

        input[type="text"],
        input[type="number"],
        select {
            width: 100%;
            padding: 12px;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 15px;
            margin-bottom: 20px;
            transition: border-color 0.3s ease;
        }

        input:focus, select:focus {
            border-color: #0078d4;
            outline: none;
            box-shadow: 0 0 4px rgba(0,120,212,0.3);
        }

        .btn {
            display: inline-block;
            background-color: #28a745;
            color: white;
            padding: 12px 25px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: 500;
            transition: all 0.3s ease;
        }

        .btn:hover {
            background-color: #218838;
            transform: scale(1.05);
        }

        .links {
            margin-top: 20px;
            text-align: center;
        }

        .links a {
            text-decoration: none;
            color: #0078d4;
            font-weight: 500;
            margin: 0 10px;
        }

        .links a:hover {
            text-decoration: underline;
        }

        @media (max-width: 600px) {
            .container {
                margin: 40px 20px;
                padding: 25px;
            }
        }
    </style>
</head>

<body>
    <div class="container">
        <h2>🏥 Add New Patient</h2>

        <form action="AddPatientServlet" method="post">
            <label for="name">Name:</label>
            <input type="text" name="name" id="name" required>

            <label for="age">Age:</label>
            <input type="number" name="age" id="age" required>

            <label for="gender">Gender:</label>
            <select name="gender" id="gender" required>
            <option>-select-</option>
                <option>Male</option>
                <option>Female</option>
                <option>Transgender</option>
            </select>
			<label for="name">Contact Details:</label>
            <input type="text" name="contact" placeholder="Enter Contact Number" required>

            <label for="disease">Disease:</label>
            <input type="text" name="disease" id="disease" required>
	
            <button type="submit" class="btn">Add Patient</button>
        </form>

        <div class="links">
            <a href="list_patients.jsp">View All Patients</a> |
            <a href="admin_dashboard.jsp">Back To Dashboard</a>
        </div>
    </div>
</body>
</html>
