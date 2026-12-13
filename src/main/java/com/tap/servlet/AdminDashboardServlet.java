package com.tap.servlet;

import java.io.IOException;
import java.util.List;

import com.tap.dao.AdminDashboardDao;
import com.tap.dao.AdminOrderDao;
import com.tap.daoimplementation.AdminDashboardDaoImpl;
import com.tap.daoimplementation.AdminOrderDaoImpl;
import com.tap.module.AdminDashboard;
import com.tap.module.AdminOrder;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/adminDashboard")
public class AdminDashboardServlet extends HttpServlet {

	private AdminDashboardDao dashboardDao;
	private AdminOrderDao orderDao;

	@Override
	public void init() throws ServletException {
		dashboardDao = new AdminDashboardDaoImpl();
		orderDao = new AdminOrderDaoImpl();
	}

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		AdminDashboard dashboard = dashboardDao.getDashboardDetails();

		String search = request.getParameter("search");
		String dateFilter = request.getParameter("dateFilter");
		if (dateFilter == null || dateFilter.trim().isEmpty()) {
			dateFilter = "all";
		}

		List<AdminOrder> orderList = orderDao.getAllOrders(search, dateFilter);

		request.setAttribute("dashboard", dashboard);
		request.setAttribute("orderList", orderList);
		request.setAttribute("search", search != null ? search : "");
		request.setAttribute("dateFilter", dateFilter);

		request.getRequestDispatcher("/admin/dashboard.jsp").forward(request, response);
	}
}