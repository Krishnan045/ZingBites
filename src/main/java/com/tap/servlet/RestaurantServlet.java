package com.tap.servlet;

import java.io.IOException;
import java.util.List;

import com.tap.daoimplementation.RestaurantDaoImpl;
import com.tap.module.Restaurant;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/RestaurantServlet")

public class RestaurantServlet extends HttpServlet{
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
 
		  RestaurantDaoImpl restaurantDaoImpl = new RestaurantDaoImpl();
	
		  List<Restaurant> allRestaurant =restaurantDaoImpl.getAllRestaurant();
		  
		
			System.out.println("Restaurant List: " + allRestaurant);

			if (allRestaurant != null) {
			    System.out.println("Total Restaurants: " + allRestaurant.size());
			}
		  


		  req.setAttribute("allRestaurant", allRestaurant);

		

		  RequestDispatcher rd = req.getRequestDispatcher("/restaurant.jsp");
		  rd.forward(req, resp);
	 
	}

}
