<!DOCTYPE html>
<html>
<head>
    <title>Feedback Submitted</title>
    <meta http-equiv="refresh" content="3;URL=user_dashboard.jsp">
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #e0f7fa, #e3f2fd);
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }

        .card {
            background: white;
            padding: 40px 50px;
            border-radius: 12px;
            box-shadow: 0px 4px 15px rgba(0,0,0,0.1);
            text-align: center;
            animation: fadeIn 1s ease-in-out;
        }

        h2 {
            color: #0077b6;
            margin-bottom: 20px;
            font-size: 28px;
            text-transform: capitalize;
        }

        a {
            text-decoration: none;
            color: #0077b6;
            font-weight: bold;
            border: 2px solid #0077b6;
            padding: 8px 16px;
            border-radius: 8px;
            margin: 0 10px;
            transition: 0.3s;
        }

        a:hover {
            background-color: #0077b6;
            color: white;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-20px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>
<body>
    <div class="card">
        <h2>Thank You for Your Feedback!</h2>
        <div>
          <!--   <a href="feedback_form.jsp">Submit Another</a> -->
<!--             <a href="view_feedback.jsp">View All Feedback</a>
 -->        </div>
    </div>
</body>
</html>
