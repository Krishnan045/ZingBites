package com.tap.servlet;

import java.io.IOException;
import java.math.BigDecimal;

import com.tap.dao.AdminMenuDao;
import com.tap.dao.AdminRestaurantDao;

import com.tap.daoimplementation.AdminMenuDaoImpl;
import com.tap.daoimplementation.AdminRestaurantDaoImpl;

import com.tap.module.Menu;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/adminMenu")
public class AdminMenuServlet extends HttpServlet {

	private AdminMenuDao menuDao;
	private AdminRestaurantDao restaurantDao;

	@Override
	public void init() throws ServletException {

		menuDao = new AdminMenuDaoImpl();
		restaurantDao = new AdminRestaurantDaoImpl();
	}

	
	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
	        throws ServletException, IOException {

	    request.setAttribute("restaurants", restaurantDao.getAllRestaurants());

	    String restaurantId = request.getParameter("restaurantId");

	    if (restaurantId != null && !restaurantId.isEmpty()) {
	        try {
	            int id = Integer.parseInt(restaurantId);

	            request.setAttribute("menuList",
	                    menuDao.getMenuByRestaurantId(id));

	            request.setAttribute("selectedRestaurantId", restaurantId);

	        } catch (NumberFormatException e) {
	            response.sendRedirect(request.getContextPath() + "/adminMenu");
	            return;
	        }

	    } else {
	        request.setAttribute("menuList", menuDao.getAllMenuItems());
	    }

	    request.getRequestDispatcher("/admin/menuManagement.jsp")
	           .forward(request, response);
	}
	
	
	
	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		try {

			Menu menu = new Menu();

			menu.setRestaurantId(Integer.parseInt(request.getParameter("restaurantId")));

			menu.setItemName(request.getParameter("itemName"));

			menu.setDescription(request.getParameter("description"));

			menu.setPrice(new BigDecimal(request.getParameter("price")));

			menu.setCategory(request.getParameter("category"));

			menu.setRatings(Float.parseFloat(request.getParameter("ratings")));

			menu.setAvailable("1".equals(request.getParameter("isAvailable")));

			menu.setImagePath(request.getParameter("imagePath"));

			boolean result = menuDao.addMenuItem(menu);

			if (result) {

				response.sendRedirect(request.getContextPath() + "/adminMenu?success=added");

			} else {

				response.sendRedirect(request.getContextPath() + "/adminMenu?error=add");
			}

		} catch (Exception e) {

			e.printStackTrace();

			response.sendRedirect(request.getContextPath() + "/adminMenu?error=add");
		}
	}
}