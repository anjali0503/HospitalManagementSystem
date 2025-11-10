<%@ page import="java.util.*, com.healthCare.DAO.FeedbackDAO, com.healthCare.DTO.Feedback" %>
<!DOCTYPE html>
<html>
<head>
    <title>All Feedback</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #e3f2fd, #f0f9ff);
            margin: 0;
            padding: 0;
            text-align: center;
        }

        h2 {
            background-color: #0077b6;
            color: white;
            padding: 15px;
            margin: 0;
            border-bottom: 4px solid #0096c7;
            letter-spacing: 1px;
        }

        form {
            background: white;
            display: inline-block;
            padding: 15px 25px;
            border-radius: 10px;
            margin-top: 20px;
            box-shadow: 0px 4px 10px rgba(0,0,0,0.1);
        }

        select, input[type="submit"] {
            padding: 8px 12px;
            margin-left: 8px;
            border-radius: 6px;
            border: 1px solid #ccc;
            font-size: 14px;
        }

        input[type="submit"] {
            background-color: #0096c7;
            color: white;
            border: none;
            cursor: pointer;
        }

        input[type="submit"]:hover {
            background-color: #0077b6;
        }

        /* Scrollable table container */
        .table-container {
            margin: 30px auto;
            width: 85%;
            max-height: 400px; /* Scrollable area height */
            overflow-y: auto;
            border-radius: 10px;
            box-shadow: 0px 4px 12px rgba(0,0,0,0.1);
            background: white;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th {
            background: #0077b6;
            color: white;
            padding: 12px;
            text-transform: uppercase;
            position: sticky;
            top: 0; /* Keep header fixed when scrolling */
            z-index: 2;
        }

        td {
            padding: 10px;
            border-bottom: 1px solid #ddd;
            font-size: 15px;
        }

        tr:nth-child(even) {
            background-color: #f2f9ff;
        }

        tr:hover {
            background-color: #e0f2fe;
        }

        p {
            color: red;
            font-weight: bold;
        }

        a {
            display: inline-block;
            margin-top: 20px;
            color: #0077b6;
            text-decoration: none;
            font-weight: bold;
            padding: 8px 16px;
            border: 2px solid #0077b6;
            border-radius: 8px;
            transition: 0.3s;
        }

        a:hover {
            background-color: #0077b6;
            color: white;
        }

        /* Add scrollbar style */
        .table-container::-webkit-scrollbar {
            width: 10px;
        }

        .table-container::-webkit-scrollbar-thumb {
            background-color: #0077b6;
            border-radius: 5px;
        }

        .table-container::-webkit-scrollbar-thumb:hover {
            background-color: #005f8a;
        }
    </style>
</head>
<body>
    <h2>All Feedback</h2>

    <form method="get">
        <label>Filter by rating:</label>
        <select name="rating">
            <option value="">All</option>
            <option value="1" <%= "1".equals(request.getParameter("rating")) ? "selected" : "" %>>1</option>
            <option value="2" <%= "2".equals(request.getParameter("rating")) ? "selected" : "" %>>2</option>
            <option value="3" <%= "3".equals(request.getParameter("rating")) ? "selected" : "" %>>3</option>
            <option value="4" <%= "4".equals(request.getParameter("rating")) ? "selected" : "" %>>4</option>
            <option value="5" <%= "5".equals(request.getParameter("rating")) ? "selected" : "" %>>5</option>
        </select>
        <input type="submit" value="Filter">
    </form>

    <%
        FeedbackDAO dao = new FeedbackDAO();
        List<Feedback> list;

        String ratingParam = request.getParameter("rating");

        if (ratingParam != null && !ratingParam.trim().isEmpty()) {
            int rating = Integer.parseInt(ratingParam);
            list = dao.getFeedbackByExactRating(rating);  // new DAO method to fetch exact rating
        } else {
            list = dao.getAllFeedback(); // fetch all feedbacks
        }

        if (list == null || list.isEmpty()) {
    %>
        <p>No feedback found.</p>
    <%
        } else {
    %>
    <div class="table-container">
        <table>
            <tr>
                <th>ID</th>
                <th>Patient Name</th>
                <th>Email</th>
                <th>Rating</th>
                <th>Comments</th>
            </tr>
            <% for (Feedback fb : list) { %>
            <tr>
                <td><%= fb.getId() %></td>
                <td><%= fb.getName() %></td>
                <td><%= fb.getEmail() %></td>
                <td><%= fb.getRating() %></td>
                <td><%= fb.getComments() %></td>
            </tr>
            <% } %>
        </table>
    </div>
    <% } %>

    <a href="admin_dashboard.jsp">Back To Dashboard Page</a>

</body>
</html>
