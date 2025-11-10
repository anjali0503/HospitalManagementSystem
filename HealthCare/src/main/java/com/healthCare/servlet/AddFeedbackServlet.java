package com.healthCare.servlet;

import java.io.IOException;

import com.healthCare.DAO.FeedbackDAO;
import com.healthCare.DTO.Feedback;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class AddFeedbackServlet extends HttpServlet {
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String name = request.getParameter("name");
		String email = request.getParameter("email");
		int rating = Integer.parseInt(request.getParameter("rating"));
		String comments = request.getParameter("comments");

		try {
			Feedback fb = new Feedback();
			fb.setName(name);
			fb.setEmail(email);
			fb.setRating(rating);
			fb.setComments(comments);

			FeedbackDAO dao = new FeedbackDAO();
			dao.addFeedback(fb);

			response.sendRedirect("feedback_success.jsp");
		} catch (Exception e) {
			e.printStackTrace();
		}
	}
}
