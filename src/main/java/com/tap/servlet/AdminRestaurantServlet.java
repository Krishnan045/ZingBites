package com.tap.servlet;

import java.io.IOException;

import com.tap.dao.AdminRestaurantDao;
import com.tap.daoimplementation.AdminRestaurantDaoImpl;
import com.tap.module.AdminRestaurant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/adminRestaurants")
public class AdminRestaurantServlet extends HttpServlet {

	private AdminRestaurantDao restaurantDao;

	@Override
	public void init() throws ServletException {
		restaurantDao = new AdminRestaurantDaoImpl();
	}

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		request.setAttribute("restaurants", restaurantDao.getAllRestaurants());

		request.getRequestDispatcher("/admin/restaurants.jsp").forward(request, response);
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		AdminRestaurant restaurant = new AdminRestaurant();

		restaurant.setName(request.getParameter("name"));
		restaurant.setCusineType(request.getParameter("cusineType"));
		restaurant.setDeliveryTime(request.getParameter("deliveryTime"));
		restaurant.setAddress(request.getParameter("address"));
		restaurant.setPhone(request.getParameter("phone"));
		restaurant.setImagePath(request.getParameter("imagePath"));

		String rating = request.getParameter("rating");

		restaurant.setRating(rating == null || rating.trim().isEmpty() ? 0.0 : Double.parseDouble(rating));

		restaurant.setActive("1".equals(request.getParameter("isActive")));

		boolean result = restaurantDao.addRestaurant(restaurant);

		if (result) {
			response.sendRedirect(request.getContextPath() + "/adminRestaurants?success=added");
		} else {
			response.sendRedirect(request.getContextPath() + "/adminRestaurants?error=add");
		}
	}
}