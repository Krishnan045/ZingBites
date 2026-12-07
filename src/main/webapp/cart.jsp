<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
    
 <%@page import="com.tap.module.Cart" %>   
 <%@page import="com.tap.module.CartItem" %>   
<%@page import="java.math.BigDecimal"%>
    
<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>ZingBites | Shopping Cart</title>

    <link rel="stylesheet"  href="<%=request.getContextPath()%>/css/cart.css?v=2">

</head>

<body>

    
       <!-- NAVIGATION BAR -->
	<header class="navbar">
		<a href="<%=request.getContextPath()%>/RestaurantServlet#restaurants" class="logo"><span>Zing</span>Bites</a>


		<nav class="nav-links">
			<a href="RestaurantServlet">Home</a> 
			<a href="<%=request.getContextPath()%>/RestaurantServlet#restaurants">Restaurants </a> 
						<a href="#footer">Contact</a>
		</nav>

		<div class="nav-actions">
			<a href="login.html" class="nav-btn">Login</a>
			 <a href="signUp.html"class="nav-btn">SignUp</a>
				 <a href="cart.jsp" class="nav-btn cart-btn">Cart &#128722;</a> 
				 <a href="profile.jsp" class="nav-btn profile-btn" title="Profile">
				  <img src="images/banner/navbar/profile.png" alt="Profile">
			</a>
		</div>
	</header>


    <!-- Page Heading -->

    <header class="page-heading">

        <h1>YOUR SHOPPING CART</h1>

        <p>Delicious food is waiting for you!</p>

    </header>


    <!-- Main Cart Section -->

    <main class="cart-container">

		<%
		Cart cart = (Cart) session.getAttribute("cart");

		if (cart == null) {
			cart = new Cart();
		}

		int itemCount = cart.getItems().size();
		%>
		<h2 class="section-heading">
			YOUR ITEMS (<%=itemCount%>)
		</h2>

		<!-- Cart Item 1 -->
        <%
         
          
        	
           BigDecimal subtotal=BigDecimal.ZERO;
        		
           for(CartItem cartItem  : cart.getItems().values())
          {
        
            BigDecimal itemTotal=cartItem.getPrice().multiply(BigDecimal.valueOf(cartItem.getQuantity()));
            subtotal=subtotal.add(itemTotal);
        %>	 


              <div class="cart-item">

                  


                  <div class="food-details">
                  
                    <img src="<%=cartItem.getImagePath()%>"
                         alt="<%=cartItem.getItemName() %>"
                         class="cart-food-image">
                          
                      

                      <h3><%=cartItem.getItemName() %></h3>
                      <p>₹<%=cartItem.getPrice()%> for One</p>

                      <div class="item-actions">
                      
                          <form action="callCartServlet" method="post">

                          
                            <input type=hidden name=menuId value=<%=cartItem.getMenuId() %>>
                            <input type=hidden name=restaurantId value=<%=cartItem.getRestaurantId() %>>
                            <input type=hidden name=action value="delete" >
                            <button type="submit" class="remove-btn"> Remove</button>
                          </form>

                      </div>

                  </div>


                  <div class="item-right">

                      <div class="quantity-controls">
                      
                         <form action="callCartServlet" method="post">
                          
                          <input type=hidden name=menuId value=<%=cartItem.getMenuId() %>>
                          <input type=hidden name=restaurantId value=<%=cartItem.getRestaurantId() %>>
                          <input type=hidden name=quantity value=<%=cartItem.getQuantity()-1%>>
                          <input type=hidden name=action value="update" >
                          
                          <button type="submit" class="quantity-btn">−</button>
                          
                         </form>


                          <span class="quantity-number"><%=cartItem.getQuantity() %></span>

                          <form action="callCartServlet" method="post">
                           
                            <input type=hidden name=menuId value=<%=cartItem.getMenuId() %>>
                            <input type=hidden name=restaurantId value=<%=cartItem.getRestaurantId() %>>
                            <input type=hidden name=quantity value=<%=cartItem.getQuantity()+1 %>>
                            <input type=hidden name=action value=update>
                          
                             <button type="submit" class="quantity-btn">+</button>
                          
                          </form>

                         

                      </div>

                      <span class="item-price">₹<%=itemTotal%></span>

                  </div>

              </div>
              
              
              
        


       <% 
        	 
          }
        
        %>
        
        <!-- Order Summary -->

        <section class="order-summary">

            <h2>ORDER SUMMARY</h2>

            <div class="summary-row">

                <span>Subtotal</span>

                <span>₹<%=subtotal%></span>

            </div>

            <div class="summary-row summary-total">

                <span>Total</span>

                <span>₹<%=subtotal %></span>

            </div>

        </section>


        <!-- Bottom Buttons -->
        
        
        
       <!-- Bottom Buttons -->

<% if (!cart.getItems().isEmpty()) { %>

    <div class="bottom-actions">

        <a href="MenuServlet?restaurantId=<%=cart.getItems().values().iterator().next().getRestaurantId()%>"
           class="more-items-btn">
            + ADD MORE ITEMS
        </a>

        <a href="checkout.jsp" class="checkout-btn">
            PROCEED TO CHECKOUT
        </a>

    </div>

<% } else { %>

    <div class="empty-cart">
        
       
        <a href="<%=request.getContextPath()%>/RestaurantServlet#restaurants"  class="more-items-btn"> 
            EXPLORE RESTAURANTS
        </a>
    </div>

<% } %>
        
        
        
        
       
    </main>

</body>

</html>