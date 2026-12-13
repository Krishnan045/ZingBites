package com.tap.servlet;

import java.io.IOException;

import com.tap.dao.AdminProfileDao;
import com.tap.daoimplementation.AdminProfileDaoImpl;
import com.tap.module.AdminProfile;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/adminProfile")
public class AdminProfileServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private AdminProfileDao adminProfileDao;

	@Override
	public void init() throws ServletException {
		adminProfileDao = new AdminProfileDaoImpl();
	}

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		AdminProfile admin = adminProfileDao.getAdminProfile();

		if (admin == null) {
			request.setAttribute("errorMessage", "No admin details found in the database.");

		} else {
			request.setAttribute("admin", admin);
		}

		request.getRequestDispatcher("/admin/adminProfile.jsp").forward(request, response);
	}
}