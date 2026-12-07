package com.tap.servlet;

import java.io.IOException;

import com.tap.dao.UserDAO;
import com.tap.daoimplementation.UserDaoImpl;
import com.tap.module.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/ProfileServlet")
public class ProfileServlet extends HttpServlet {

	private UserDAO userDAO;

	@Override
	public void init() throws ServletException {
		userDAO = new UserDaoImpl();
	}

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		// Check existing session
		HttpSession session = req.getSession(false);

		if (session == null || session.getAttribute("loggedInUser") == null) {

			resp.sendRedirect(req.getContextPath() + "/login.html");
			return;
		}

		// Get logged-in user
		User loggedInUser = (User) session.getAttribute("loggedInUser");

		int userId = loggedInUser.getUserId();

		// Fetch latest profile details from database
		User profileUser = userDAO.getUser(userId);

		if (profileUser == null) {
			resp.sendRedirect(req.getContextPath() + "/login.html");
			return;
		}

		// Send profile details to JSP
		req.setAttribute("profileUser", profileUser);

		// Identify the currently selected section
		req.setAttribute("activeSection", "profile");

		// Display profile.jsp
		req.getRequestDispatcher("/profile.jsp").forward(req, resp);
	}
}