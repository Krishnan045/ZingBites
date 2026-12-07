package com.tap.servlet;

import java.io.IOException;

import org.mindrot.jbcrypt.BCrypt;

import com.tap.daoimplementation.UserDaoImpl;
import com.tap.module.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/loginForm")
public class LoginServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		String email = req.getParameter("email");
		String password = req.getParameter("password");

		UserDaoImpl userDaoImpl = new UserDaoImpl();
		User user = userDaoImpl.getUserByEmail(email);

		System.out.println("Entered Email: " + email);

		if (user != null) {

			String dbPassword = user.getPassword();

			if (BCrypt.checkpw(password, dbPassword)) {

				HttpSession session = req.getSession();

				// Store logged-in user
				session.setAttribute("loggedInUser", user);

				System.out.println("Login successful!");

				// Check whether user came from checkout
				String redirectPage = (String) session.getAttribute("redirectAfterLogin");

				if (redirectPage != null) {

					session.removeAttribute("redirectAfterLogin");

					resp.sendRedirect(req.getContextPath() + "/" + redirectPage);

				} else {

					resp.sendRedirect(req.getContextPath() + "/RestaurantServlet");
				}

			} else {

				System.out.println("Invalid password!");

				resp.sendRedirect(req.getContextPath() + "/login.html");
			}

		} else {

			System.out.println("User not found!");

			resp.sendRedirect(req.getContextPath() + "/login.html");
		}
	}

}
