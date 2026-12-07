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



@WebServlet("/signupForm")
public class RegisterServlet extends HttpServlet{

	  @Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

	        String fullName = req.getParameter("fullName");
	        String username = req.getParameter("username");
	        String password = req.getParameter("password");
	        String email = req.getParameter("email");
	        String phone = req.getParameter("phone");
		    String role = req.getParameter("role");
		   String address = req.getParameter("address");
		   
		   String hashpw = BCrypt.hashpw(password, BCrypt.gensalt(12));
		  
		   
		   User user = new User(fullName, username, hashpw, email, phone, address, role);
		    
		    
		    UserDaoImpl userDaoImpl = new UserDaoImpl();
	        int i = userDaoImpl.addUser(user);	
	        
	        System.out.println("Registration result: " + i);
	
	        
	        if (i > 0) {
	            resp.sendRedirect("login.html");
	        } else {
	            resp.sendRedirect("signUp.html");
	        }
		    
		    
		    
		    
		   
	  
	  }
	
}
