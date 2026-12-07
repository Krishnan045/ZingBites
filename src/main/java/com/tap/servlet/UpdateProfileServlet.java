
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

@WebServlet("/UpdateProfileServlet")
public class UpdateProfileServlet extends HttpServlet {

	private UserDAO userDAO;

	@Override
	public void init() throws ServletException {
		userDAO = new UserDaoImpl();
	}

	@Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        // Check login
        if (session == null ||
            session.getAttribute("loggedInUser") == null) {

            resp.sendRedirect(req.getContextPath() + "/login.html");
            return;
        }

        try {
            // Get logged-in user
            User loggedInUser =
                    (User) session.getAttribute("loggedInUser");

            int userId = loggedInUser.getUserId();

            // Get updated details
            String name = req.getParameter("name");
            String email = req.getParameter("email");
            String phone = req.getParameter("phone");
            String address = req.getParameter("address");

            // Basic validation
            if (name == null || name.trim().isEmpty() ||
                email == null || email.trim().isEmpty()) {

                resp.sendRedirect(
                    req.getContextPath() + "/ProfileServlet"
                );
                return;
            }

            // Create updated user object
            User updatedUser = new User(
                userId,
                name.trim(),
                null,
                null,
                email.trim(),
                phone,
                address,
                loggedInUser.getRole(),
                null,
                null
            );

            // Update database
            userDAO.updateUser(updatedUser);

            // Fetch updated details
            User profileUser = userDAO.getUser(userId);

            if (profileUser != null) {
                session.setAttribute("loggedInUser", profileUser);
            }

            // Redirect to profile
            resp.sendRedirect(
                req.getContextPath() + "/ProfileServlet"
            );

        } catch (Exception e) {
            e.printStackTrace();

            resp.sendRedirect(
                req.getContextPath() + "/ProfileServlet"
            );
        }
    }
}