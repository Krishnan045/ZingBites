package com.tap.servlet;

import java.io.IOException;
import java.util.List;

import com.tap.dao.OrderDAO;
import com.tap.daoimplementation.OrderDaoImpl;
import com.tap.module.Order;
import com.tap.module.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/OrdersServlet")
public class OrdersServlet extends HttpServlet {

	private OrderDAO orderDAO;

	@Override
	public void init() throws ServletException {
		orderDAO = new OrderDaoImpl();
	}

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		// Check login session
		HttpSession session = req.getSession(false);

		if (session == null || session.getAttribute("loggedInUser") == null) {

			resp.sendRedirect(req.getContextPath() + "/login.html");
			return;
		}

		// Get logged-in user
		User loggedInUser = (User) session.getAttribute("loggedInUser");

		int userId = loggedInUser.getUserId();

		// Fetch orders from database
		List<Order> orders = orderDAO.getOrdersByUserId(userId);

		// Send orders to JSP
		req.setAttribute("orders", orders);
		req.setAttribute("activeSection", "orders");

		req.getRequestDispatcher("/orders.jsp").forward(req, resp);
	}
}