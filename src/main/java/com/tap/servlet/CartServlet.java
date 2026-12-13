package com.tap.servlet;

import java.io.IOException;

import com.tap.daoimplementation.MenuDaoImpl;
import com.tap.module.Cart;
import com.tap.module.CartItem;
import com.tap.module.Menu;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;



@WebServlet("/callCartServlet")
public class CartServlet extends HttpServlet {
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		//cart
		HttpSession session = req.getSession();
		Cart cart = (Cart)session.getAttribute("cart");
		Integer oldRestaurantId = (Integer) session.getAttribute("restaurantId");
		
		int restaurantId =Integer.parseInt( req.getParameter("restaurantId"));
		
		
		
		if (cart == null || oldRestaurantId == null || oldRestaurantId != restaurantId) {
			
		      cart = new Cart();
		      session.setAttribute("cart", cart);
			  session.setAttribute("restaurantId", restaurantId);
		
		}
		
				
		
		
	   String action = req.getParameter("action");
	   
	   if (action.equals("add")) {
		 addItemtoCart(cart,req);
	   }
	   else if(action.equals("update"))
	   {
		 updatetheCartItem(cart,req);
	   }
	   else
	   {
		 deleteCartItem(cart,req);
	   }
	   
	  	    
	  
	   
	   String redirectTo = req.getParameter("redirectTo");

	   if ("menu".equals(redirectTo)) {

	       resp.sendRedirect(req.getContextPath()
	               + "/MenuServlet?restaurantId=" + restaurantId + "#menu");

	   } else {

	       resp.sendRedirect(req.getContextPath() + "/cart.jsp");

	   }
	   
	
	}
	
	






	private void addItemtoCart(Cart cart, HttpServletRequest req) {
   
		// GET VALUES FROM menu.jsp
		int menuId = Integer.parseInt(req.getParameter("menuId"));  
		int restaurantId=Integer.parseInt(req.getParameter("restaurantId"));
		int quantity=Integer.parseInt(req.getParameter("quantity"));
		String itemName = req.getParameter("itemName");
		
		
		
		//GET VALUES FROM menuDaoImpl
		MenuDaoImpl menuDaoImpl = new MenuDaoImpl();
        Menu menu = menuDaoImpl.getMenu(menuId);		
		
		//Create CartItem
		
        CartItem cartItem = new CartItem( menuId,
                                         restaurantId,
                                         menu.getItemName(),
                                         quantity,
                                         menu.getPrice(),
                                         menu.getImagePath()
                                          );
		cart.addItems(cartItem);
		
		
	  }

	
	
	
	private void updatetheCartItem(Cart cart, HttpServletRequest req) {
		
		int menuId = Integer.parseInt(req.getParameter("menuId"));  
		int quantity = Integer.parseInt(req.getParameter("quantity"));
		
		CartItem cartItem = cart.getItems().get(menuId);
		
//		if(quantity <1) {
//			cart.deleteItems(menuId);
//		}
//		
//		if(cartItem !=null) {
//			cartItem.setQuantity(quantity);
//			
//			cart.updateItems(cartItem);
//		}
		
		   if (cartItem == null) {
		        return;
		    }

		    if (quantity <= 0) {

		        cart.deleteItems(menuId);

		        return;
		    }

		    cartItem.setQuantity(quantity);

		    cart.updateItems(cartItem);
		
		
	}
	
	
	
	private void deleteCartItem(Cart cart, HttpServletRequest req) {
		
		// Get a menuId cart.jsp
		int menuId =Integer.parseInt(req.getParameter("menuId"));
		
		cart.deleteItems(menuId);
		
		
		
	}
	
	

	

}
