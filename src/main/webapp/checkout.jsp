
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="com.tap.module.Cart"%>
<%@ page import="com.tap.module.CartItem"%>
<%@ page import="java.math.BigDecimal"%>
<%@ page import="java.math.RoundingMode"%>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>ZingBites | Checkout</title>

<link rel="stylesheet" href="<%=request.getContextPath()%>/css/checkout.css?v=3">
</head>

<body>

	
       <!-- NAVIGATION BAR -->
	<header class="navbar">
		<a href="<%=request.getContextPath()%>/RestaurantServlet#restaurants" class="logo"><span>Zing</span>Bites</a>


		<nav class="nav-links">
			<a href="RestaurantServlet">Home</a> 
			<a href="#restaurants">Restaurants</a>		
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


	<!-- =================================
         PAGE HEADING
    ================================== -->

	<header class="page-heading">

		<h1>CHECKOUT</h1>

		<p>Complete your order and enjoy delicious food!</p>

	</header>


	<!-- =================================
         MAIN CHECKOUT CONTAINER
    ================================== -->

	<main class="checkout-container">


		<!-- =================================
             LEFT SIDE
             CUSTOMER DETAILS + PAYMENT
        ================================== -->

		<section class="checkout-left">

			<form action="OrderServlet" method="post" class="checkout-form"
				id="checkoutForm">


				<!-- =================================
                     DELIVERY DETAILS
                ================================== -->

				<div class="checkout-card">

					<h2>DELIVERY DETAILS</h2>

					<p class="section-description">Enter your delivery information.
					</p>


					<!-- FULL NAME -->

					<div class="form-group">

						<label for="fullName">Full Name</label> <input type="text"
							id="fullName" name="fullName" placeholder="Enter your full name"
							required>

					</div>


					<!-- MOBILE NUMBER -->

					<div class="form-group">

						<label for="mobile">Mobile Number</label> <input type="tel"
							id="mobile" name="mobile" placeholder="Enter your mobile number"
							pattern="[0-9]{10}" maxlength="10" required>

					</div>


					<!-- EMAIL -->

					<div class="form-group">

						<label for="email">Email Address</label> <input type="email"
							id="email" name="email" placeholder="Enter your email address"
							required>

					</div>


					<!-- DELIVERY ADDRESS -->

					<div class="form-group">

						<label for="address">Delivery Address</label>

						<textarea id="address" name="address" rows="3"
							placeholder="House number, street, area" required></textarea>

					</div>


					<!-- LANDMARK -->

					<div class="form-group">

						<label for="landmark">Landmark (Optional)</label> <input
							type="text" id="landmark" name="landmark"
							placeholder="Nearby landmark">

					</div>


					<!-- CITY AND STATE -->

					<div class="form-row">

						<div class="form-group">

							<label for="city">City</label> <input type="text" id="city"
								name="city" placeholder="City" required>

						</div>


						<div class="form-group">

							<label for="state">State</label> <input type="text" id="state"
								name="state" placeholder="State" required>

						</div>

					</div>


					<!-- PINCODE -->

					<div class="form-group">

						<label for="pincode">PIN Code</label> <input type="text"
							id="pincode" name="pincode" placeholder="Enter 6-digit PIN code"
							pattern="[0-9]{6}" maxlength="6" required>

					</div>

				</div>


				<!-- =================================
                     PAYMENT METHOD
                ================================== -->

				<div class="payment-section">

					<h2>PAYMENT METHOD</h2>


					<!-- CREDIT / DEBIT CARD -->

					<div class="payment-option">

						<label> <input type="radio" name="paymentMethod"
							value="CARD" onclick="showPaymentDetails('card')"> Credit
							/ Debit Card

						</label>

					</div>


					<!-- CARD DETAILS -->

					<div class="payment-details" id="cardDetails">

						<div class="form-group">

							<label>Card Number</label> <input type="text"
								placeholder="Enter card number" maxlength="19">

						</div>


						<div class="form-group">

							<label>Cardholder Name</label> <input type="text"
								placeholder="Name on card">

						</div>


						<div class="form-row">

							<div class="form-group">

								<label>Expiry Date</label> <input type="text"
									placeholder="MM/YY">

							</div>


							<div class="form-group">

								<label>CVV</label> <input type="password" placeholder="CVV"
									maxlength="4">

							</div>

						</div>

					</div>


					<!-- UPI -->

					<div class="payment-option">

						<label> <input type="radio" name="paymentMethod"
							value="UPI" onclick="showPaymentDetails('upi')"> UPI

						</label>

					</div>


					<!-- UPI OPTIONS -->

					<div class="payment-details" id="upiDetails">

						<h3>Select UPI Application</h3>


						<label class="sub-payment-option"> <input type="radio"
							name="upiMethod" value="Google Pay"> Google Pay

						</label> <label class="sub-payment-option"> <input type="radio"
							name="upiMethod" value="PhonePe"> PhonePe

						</label> <label class="sub-payment-option"> <input type="radio"
							name="upiMethod" value="Paytm"> Paytm

						</label> <label class="sub-payment-option"> <input type="radio"
							name="upiMethod" value="BHIM"> BHIM

						</label> <label class="sub-payment-option"> <input type="radio"
							name="upiMethod" value="Other"> Other UPI ID

						</label>


						<div class="form-group" id="upiIdField">

							<label>Enter UPI ID</label> <input type="text" name="upiId"
								placeholder="example@upi">

						</div>

					</div>


					<!-- CASH ON DELIVERY -->

					<div class="payment-option">

						<label> <input type="radio" name="paymentMethod"
							value="COD" onclick="showPaymentDetails('cod')"> Cash on
							Delivery

						</label>

					</div>

				</div>

			</form>

		</section>


		<!-- =================================
             RIGHT SIDE
             ORDER SUMMARY
        ================================== -->

		<aside class="checkout-right">

			<div class="order-card">

				<h2>YOUR ORDER</h2>


				<!-- CART ITEMS -->

				<div class="checkout-items">

					<%

                    Cart cart = (Cart) session.getAttribute("cart");

                    BigDecimal subTotal = BigDecimal.ZERO;

                    if (cart != null && cart.getItems() != null) {

                        for (CartItem cartItem : cart.getItems().values()) {

                            BigDecimal itemTotal =
                                cartItem.getPrice().multiply(
                                    BigDecimal.valueOf(cartItem.getQuantity())
                                );

                            subTotal = subTotal.add(itemTotal);

                            System.out.println("Menu ID: " + cartItem.getMenuId());
                            System.out.println("Item Name: " + cartItem.getItemName());
                            System.out.println("Price: " + cartItem.getPrice());
                            System.out.println("Quantity: " + cartItem.getQuantity());

                    %>


					<!-- CART ITEM -->

					<div class="checkout-item">

						<div class="item-info">

							<h3><%= cartItem.getItemName() %></h3>

							<p>
								Qty *
								<%= cartItem.getQuantity() %></p>

						</div>

						<span class="checkout-item-price"> ₹<%= itemTotal %>
						</span>

					</div>


					<%

                        }

                    }


                    // TAX CALCULATION

                    BigDecimal CGST = subTotal.multiply(
                        new BigDecimal("0.025")
                    ).setScale(2, RoundingMode.HALF_UP);


                    BigDecimal SGST = subTotal.multiply(
                        new BigDecimal("0.025")
                    ).setScale(2, RoundingMode.HALF_UP);


                    // DELIVERY CHARGE

                    BigDecimal deliveryCharge =
                        new BigDecimal("40.00");


                    // FINAL TOTAL

                    BigDecimal totalAmount = subTotal
                        .add(CGST)
                        .add(SGST)
                        .add(deliveryCharge)
                        .setScale(2, RoundingMode.HALF_UP);

                    %>

				</div>


				<!-- =================================
                     PRICE DETAILS
                ================================== -->

				<div class="price-details">


					<div class="price-row">

						<span>Subtotal</span> <span>₹<%= subTotal %></span>

					</div>


					<div class="price-row">

						<span>Delivery Fee</span> <span>₹<%= deliveryCharge %></span>

					</div>


					<div class="price-row">

						<span>CGST (2.5%)</span> <span>₹<%= CGST %></span>

					</div>


					<div class="price-row">

						<span>SGST (2.5%)</span> <span>₹<%= SGST %></span>

					</div>


					<div class="price-row total-row">

						<span>Total Amount</span> <span>₹<%= totalAmount %></span>

					</div>

				</div>


				<!-- PLACE ORDER BUTTON -->

				<button type="submit" form="checkoutForm" class="place-order-btn">

					PLACE ORDER</button>


				<!-- SECURITY MESSAGE -->

				<p class="secure-message">🔒 Your order information is
					protected.</p>


			</div>

		</aside>


	</main>


	


</body>

</html>

