<!-- <!DOCTYPE html>
<html>
<head>
    <title>Submit Feedback</title>
    <style>
        body { font-family: Arial; background: #f0f0f0; text-align: center; }
        form { background: #fff; padding: 20px; margin: 50px auto; width: 400px; border-radius: 10px; box-shadow: 0 0 5px #ccc; }
        input, textarea, select { width: 90%; padding: 10px; margin: 10px 0; }
        button { background: #007bff; color: white; padding: 10px 20px; border: none; border-radius: 5px; }
    </style>
</head>
<body>
    <h2>Feedback Form</h2>
    <form action="AddFeedbackServlet" method="post">
        <input type="text" name="name" placeholder="Your Name" required><br>
        <input type="email" name="email" placeholder="Your Email" required><br>
        <select name="rating" required>
            <option value="">--Rating--</option>
            <option value="1">1 - Poor</option>
            <option value="2">2 - Fair</option>
            <option value="3">3 - Average</option>
            <option value="4">4 - Good</option>
            <option value="5">5 - Excellent</option>
        </select><br>
        <textarea name="comments" placeholder="Your Comments..." required></textarea><br>
        
        <button type="submit">Submit Feedback</button>
        <div>
        <a href="index.jsp" class="btn btn-link mt-3">Back To Dashboard Page</a>
        <a href="logout.jsp" class="btn btn-danger float-end">Logout</a>
        </div>
    </form>
</body>
</html>
 -->
 
 
 <!DOCTYPE html>
<html>
<head>
    <title>Submit Feedback</title>
    <style>
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: linear-gradient(135deg, #e3f2fd, #f1f8e9);
            text-align: center;
            margin: 0;
            padding: 0;
        }

        h2 {
            margin-top: 40px;
            color: #0077b6;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        form {
            background: #ffffff;
            padding: 30px;
            margin: 40px auto;
            width: 400px;
            border-radius: 12px;
            box-shadow: 0px 4px 10px rgba(0,0,0,0.1);
        }

        input, textarea, select {
            width: 90%;
            padding: 10px;
            margin: 10px 0;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 15px;
            outline: none;
            transition: 0.2s;
        }

        input:focus, textarea:focus, select:focus {
            border-color: #0077b6;
            box-shadow: 0 0 4px #90e0ef;
        }

        button {
            background: #0077b6;
            color: white;
            padding: 10px 25px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 16px;
            transition: 0.3s;
        }

        button:hover {
            background: #005f8a;
        }

        a {
            text-decoration: none;
            font-weight: 600;
            color: #0077b6;
            margin: 0 10px;
            transition: 0.3s;
        }

        a:hover {
            color: #023e8a;
        }

        .btn-danger {
            color: #e63946;
        }

        .btn-danger:hover {
            color: #b91d2a;
        }

        div {
            margin-top: 15px;
        }
    </style>
</head>
<body>
    <h2>Feedback Form</h2>
    <form action="AddFeedbackServlet" method="post">
        <input type="text" name="name" placeholder="Your Name" required><br>
        <input type="email" name="email" placeholder="Your Email" required><br>
        <select name="rating" required>
            <option value="">--Rating--</option>
            <option value="1">1 - Poor</option>
            <option value="2">2 - Fair</option>
            <option value="3">3 - Average</option>
            <option value="4">4 - Good</option>
            <option value="5">5 - Excellent</option>
        </select><br>
        <textarea name="comments" placeholder="Your Comments..." required></textarea><br>
        
        <button type="submit">Submit Feedback</button>
        <div>
<!--             <a href="index.jsp">Back To Dashboard</a> |
 -->            <a href="logout.jsp" class="btn-danger">Logout</a>
        </div>
    </form>
</body>
</html>
 