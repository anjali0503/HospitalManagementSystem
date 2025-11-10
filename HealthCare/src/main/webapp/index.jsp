<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>HealthCare Management System</title>

    <style>
        /* ===== Base Styling ===== */
        body {
            font-family: 'Poppins', sans-serif;
            margin: 0;
            padding: 0;
            background: 
                linear-gradient(rgba(255,255,255,0.93), rgba(255,255,255,0.93)),
                url('https://images.unsplash.com/photo-1588776814546-ec7a177a1d3a')
                no-repeat center center fixed;
            background-size: cover;
            color: #333;
            text-align: center;
            min-height: 100vh;
        }

        /* ===== Headings ===== */
        h1 {
            color: #0078d4;
            margin-top: 60px;
            font-weight: 700;
            font-size: 2.3rem;
            letter-spacing: 1px;
            animation: fadeInDown 1s ease;
        }

        h3 {
            color: #555;
            margin-top: 10px;
            font-weight: 400;
            font-size: 1.1rem;
            animation: fadeIn 1.5s ease;
        }

        /* ===== Container Layout ===== */
        .container {
            display: flex;
            justify-content: center;
            gap: 40px;
            margin-top: 60px;
            flex-wrap: wrap;
            padding: 0 30px;
        }

        /* ===== Card Styling ===== */
        .card {
            background: #ffffff;
            width: 340px;
            padding: 30px 25px;
            border-radius: 15px;
            box-shadow: 0 6px 20px rgba(0,0,0,0.1);
            transition: all 0.3s ease;
            cursor: pointer;
            animation: fadeUp 1.2s ease;
        }

        .card:hover {
            transform: translateY(-8px);
            box-shadow: 0 12px 25px rgba(0,0,0,0.15);
        }

        .card h2 {
            font-size: 1.4rem;
            margin-bottom: 10px;
            color: #0078d4;
        }

        .card:nth-child(2) h2 {
            color: #ffb300;
        }

        .card p {
            font-size: 15px;
            color: #555;
            margin-bottom: 20px;
            line-height: 1.6;
        }

        /* ===== Buttons ===== */
        .btn {
            background-color: #0078d4;
            color: #fff;
            border: none;
            padding: 10px 20px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 500;
            transition: all 0.3s ease;
            display: inline-block;
        }

        .btn:hover {
            background-color: #005fa3;
            transform: scale(1.05);
        }

        .btn-outline {
            background: transparent;
            border: 1.8px solid #ccc;
            color: #555;
            margin-left: 10px;
            transition: all 0.3s ease;
        }

        .btn-outline:hover {
            border-color: #0078d4;
            color: #0078d4;
            transform: scale(1.05);
        }

        /* ===== Footer ===== */
        footer {
            margin-top: 70px;
            font-size: 14px;
            color: #555;
            border-top: 1px solid #ddd;
            padding: 25px 0;
            background: rgba(255, 255, 255, 0.8);
        }

        .footer-highlight {
            font-weight: 600;
            color: #0078d4;
        }

        a {
            color: #0078d4;
            text-decoration: none;
            transition: color 0.3s;
        }

        a:hover {
            text-decoration: underline;
            color: #005fa3;
        }

        /* ===== Animations ===== */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        @keyframes fadeInDown {
            from { opacity: 0; transform: translateY(-20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        @keyframes fadeUp {
            from { opacity: 0; transform: translateY(25px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>

<body>
    <h1>🏥 HealthCare Management System</h1>
    <h3>Manage Patients and Collect Feedback — Powered by JSP, Servlets, JDBC, and MySQL</h3>

    <div class="container">
        <!-- Patient Management Card -->
        <div class="card">
            <h2>🧑‍⚕️ Patient Management</h2>
            <p>Register, view, update, or delete patient records easily with secure database handling.</p>
            <a href="add_patient.jsp" class="btn">Open Patient Module</a>
        </div>

        <!-- Feedback Portal Card -->
        <div class="card">
            <h2>💬 Feedback Portal</h2>
            <p>Submit feedback and view all feedback for admin analysis and improvement.</p>
            <a href="feedback_form.jsp" class="btn" style="background-color: #ffb300;">Submit Feedback</a>
            <a href="view_feedback.jsp" class="btn-outline">Admin View</a>
        </div>
    </div>

    <footer>
        <p>Developed by <span class="footer-highlight">Anjali Pandey</span> — Java Fullstack Developer</p>
        <a href="home.jsp">⬅ Back To Home Page</a>
    </footer>
</body>
</html>
