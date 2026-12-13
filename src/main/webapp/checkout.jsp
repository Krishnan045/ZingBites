<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="com.tap.module.Cart"%>
<%@ page import="com.tap.module.CartItem"%>
<%@ page import="com.tap.module.User"%>
<%@ page import="java.math.BigDecimal"%>
<%@ page import="java.math.RoundingMode"%>

<%
	User loggedInUser = (User) session.getAttribute("loggedInUser");
	if (loggedInUser == null) {
		session.setAttribute("redirectAfterLogin", "checkout.jsp");
		response.sendRedirect(request.getContextPath() + "/login.html");
		return;
	}
%>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>ZingBites | Checkout</title>

<link rel="stylesheet" href="<%=request.getContextPath()%>/css/checkout.css?v=3">

<script>
	if ("scrollRestoration" in history) {
		history.scrollRestoration = "manual";
	}
	window.addEventListener("pageshow", function () {
		window.scrollTo(0, 0);
	});
</script>
</head>

<body>

	<!-- NAVIGATION BAR -->
	<header class="navbar">
		<a href="<%=request.getContextPath()%>/RestaurantServlet#restaurants" class="logo"><span>Zing</span>Bites</a>

		<nav class="nav-links">
			<a href="RestaurantServlet">Home</a> 
			<a href="<%=request.getContextPath()%>/RestaurantServlet#restaurants">Restaurants</a>		
			<a href="#footer">Contact</a>
		</nav>

		<div class="nav-actions">
			<a href="login.html" class="nav-btn">Login</a>
			<a href="signUp.html" class="nav-btn">SignUp</a>
			<a href="cart.jsp" class="nav-btn cart-btn">Cart &#128722;</a> 
			<a href="profile.jsp" class="nav-btn profile-btn" title="Profile">
				<img src="images/banner/navbar/profilee.webp" alt="Profile">
			</a>
		</div>
	</header>


	<!-- PAGE HEADING -->
	<header class="page-heading">
		<h1>CHECKOUT</h1>
		<p>Complete your order and enjoy delicious food!</p>
	</header>


	<!-- MAIN CHECKOUT CONTAINER (2 COLUMNS: LEFT = DELIVERY + PAYMENT, RIGHT = YOUR ORDER) -->
	<main class="checkout-container">

		<!-- =================================
             LEFT SIDE: DELIVERY DETAILS + PAYMENT METHOD
        ================================== -->
		<section class="checkout-left">

			<form action="OrderServlet" method="post" class="checkout-form"
				id="checkoutForm">

				<!-- Hidden field populated after Razorpay payment succeeds -->
				<input type="hidden" id="razorpayPaymentId" name="razorpayPaymentId">

				<!-- CARD 1: DELIVERY DETAILS -->
				<div class="checkout-card">

					<h2>DELIVERY DETAILS</h2>
					<br>

					<!-- ROW 1: FULL NAME & MOBILE NUMBER -->
					<div class="form-row">
						<div class="form-group">
							<label for="fullName">Full Name</label> <input type="text"
								id="fullName" name="fullName"
								value="<%= loggedInUser.getName() != null ? loggedInUser.getName() : "" %>"
								placeholder="Enter your name" required>
						</div>

						<div class="form-group">
							<label for="phone">Mobile Number</label> <input type="tel"
								id="phone" name="phone"
								value="<%= loggedInUser.getPhone() != null ? loggedInUser.getPhone() : "" %>"
								placeholder="Enter your mobile number" pattern="[0-9]{10}"
								maxlength="10" required>
						</div>
					</div>

					<!-- ROW 2: EMAIL & ALTERNATE MOBILE -->
					<div class="form-row">
						<div class="form-group">
							<label for="email">Email Address</label> <input type="email"
								id="email" name="email"
								value="<%= loggedInUser.getEmail() != null ? loggedInUser.getEmail() : "" %>"
								placeholder="Enter your email" required>
						</div>

						<div class="form-group">
							<label for="altMobile">Alternate Mobile (Optional)</label> <input
								type="tel" id="altMobile" name="altMobile"
								placeholder="Optional" pattern="[0-9]{10}" maxlength="10">
						</div>
					</div>

					<!-- ROW 3: DELIVERY ADDRESS -->
					<div class="form-group">
						<label for="address">Delivery Address</label>
						<textarea id="address" name="address" rows="3"
							placeholder="House number, street, area" required><%= loggedInUser.getAddress() != null ? loggedInUser.getAddress() : "" %></textarea>
					</div>

					<!-- ROW 4: LANDMARK & PIN CODE -->
					<div class="form-row">
						<div class="form-group">
							<label for="landmark">Landmark (Optional)</label> <input
								type="text" id="landmark" name="landmark"
								placeholder="Nearby landmark">
						</div>

						<div class="form-group">
							<label for="pincode">PIN Code</label> <input type="text"
								id="pincode" name="pincode" placeholder="Enter 6-digit PIN code"
								pattern="[0-9]{6}" maxlength="6" required>
						</div>
					</div>

					<!-- ROW 5: CITY & STATE -->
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

				</div>
				
				<br><br>
				
				
				<div class="checkout-card payment-card">
					<div class="section-header-row">
						<h2>PAYMENT METHOD</h2>
						<span class="razorpay-tag">Powered by Razorpay</span>
					</div>  
					

					<div class="payment-methods">

						<!-- 1. CREDIT / DEBIT CARD -->
						<div class="payment-item item-card">
							<input type="radio" name="paymentMethod" value="CARD"
								id="payCard" required> <label for="payCard"
								class="payment-label"> <span class="method-left">
									<span class="method-badge badge-card">&#128179;</span> <span
									class="method-text"> <strong>Credit / Debit
											Card</strong> <small>Visa, Mastercard, RuPay &amp; Maestro</small>
								</span>
							
							</label>

							<div class="payment-details-panel panel-card">
								<div class="form-group">
									<label for="cardNumber">Card Number</label> <input type="text"
										id="cardNumber" name="cardNumber"
										placeholder="1234 5678 9012 3456" inputmode="numeric"
										maxlength="19">
								</div>

								<div class="form-row">
									<div class="form-group">
										<label for="cardExpiry">Expiry (MM/YY)</label> <input
											type="text" id="cardExpiry" name="cardExpiry"
											placeholder="MM / YY" maxlength="7">
									</div>

									<div class="form-group">
										<label for="cardCvv">CVV</label> <input type="password"
											id="cardCvv" name="cardCvv" placeholder="123"
											inputmode="numeric" maxlength="4">
									</div>
								</div>
							</div>
						</div>

						<!-- 2. UPI -->
						<div class="payment-item item-upi">
							<input type="radio" name="paymentMethod" value="UPI" id="payUpi">
							<label for="payUpi" class="payment-label"> <span
								class="method-left"> <span class="method-badge badge-upi">&#9889;</span>
									<span class="method-text"> <strong>UPI Instant
											Pay</strong> <small>Select your UPI app or enter UPI ID</small>
								</span>
							</span>
							</label>

							<div class="payment-details-panel panel-upi">
								<p class="sub-label">Select a UPI App</p>
								<div class="upi-app-grid">
									<label class="upi-app-card app-gpay"> <input
										type="radio" name="upiApp" value="GPay"> <span
										class="app-logo">G</span> <span>Google Pay</span>
									</label> <label class="upi-app-card app-phonepe"> <input
										type="radio" name="upiApp" value="PhonePe"> <span
										class="app-logo">Pe</span> <span>PhonePe</span>
									</label> <label class="upi-app-card app-paytm"> <input
										type="radio" name="upiApp" value="Paytm"> <span
										class="app-logo">P</span> <span>Paytm</span>
									</label> <label class="upi-app-card app-bhim"> <input
										type="radio" name="upiApp" value="BHIM"> <span
										class="app-logo">B</span> <span>BHIM UPI</span>
									</label>
								</div>

								<div class="form-group" style="margin-top: 14px;">
									<label for="upiId">Or Enter UPI ID (Optional)</label> <input
										type="text" id="upiId" name="upiId"
										placeholder="yourname@okaxis">
								</div>
							</div>
						</div>

						<!-- 3. CASH ON DELIVERY (NO EXTRA OPTIONS) -->
						<div class="payment-item item-cod">
							<input type="radio" name="paymentMethod" value="COD" id="payCod">
							<label for="payCod" class="payment-label"> <span
								class="method-left"> <span class="method-badge badge-cod">&#128181;</span>
									<span class="method-text"> <strong>Cash on
											Delivery</strong> <small>Pay in cash when your order arrives</small>
								</span>
							</span> 
							
							</label>
						</div>

					</div>
				</div>
			</form>

		</section>


		<!-- =================================
             RIGHT SIDE: YOUR ORDER SUMMARY
        ================================== -->
		<aside class="checkout-right">

			<div class="order-card">

				<h2>YOUR ORDER</h2>

				<div class="checkout-items">

					<%
					Cart cart = (Cart) session.getAttribute("cart");
					BigDecimal subTotal = BigDecimal.ZERO;

					if (cart != null && cart.getItems() != null) {
						for (CartItem cartItem : cart.getItems().values()) {
							BigDecimal itemTotal = cartItem.getPrice().multiply(
								BigDecimal.valueOf(cartItem.getQuantity())
							);
							subTotal = subTotal.add(itemTotal);
					%>

					<div class="checkout-item">
						<div class="item-info">
							<h3><%= cartItem.getItemName() %></h3>
							<p>Qty * <%= cartItem.getQuantity() %></p>
						</div>
						<span class="checkout-item-price">₹<%= itemTotal %></span>
					</div>

					<%
						}
					}

					BigDecimal CGST = subTotal.multiply(new BigDecimal("0.025")).setScale(2, RoundingMode.HALF_UP);
					BigDecimal SGST = subTotal.multiply(new BigDecimal("0.025")).setScale(2, RoundingMode.HALF_UP);
					BigDecimal deliveryCharge = new BigDecimal("40.00");

					BigDecimal totalAmount = subTotal
						.add(CGST)
						.add(SGST)
						.add(deliveryCharge)
						.setScale(2, RoundingMode.HALF_UP);

					int razorpayAmount = totalAmount.multiply(new BigDecimal("100")).intValue();
					%>

				</div>

				<!-- PRICE DETAILS -->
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
					PLACE ORDER
				</button>

				<p class="secure-message">🔒 Your order information is protected.</p>

			</div>

		</aside>

	</main>
	
	
	<!-- FOOTER -->
	<footer class="footer" id="footer">
		<div class="footer-content">

			<div class="footer-about">
				<div class="footer-logo">Zing<span>Bites</span></div>
				<p>Good Food. Good Mood. Delivered Fast. Explore restaurants,
					discover delicious meals and enjoy convenient food ordering with
					ZingBites.</p>
			</div>

			<div class="footer-column">
				<h3>Quick Links</h3>
				<a href="RestaurantServlet">Home</a> 
				<a href="#restaurants">Restaurants</a>
				
			</div>

			<div class="footer-column">
				<h3>Customer</h3>
				<a href="login.html">Login</a> 
				<a href="cart.jsp">My Cart</a> <a
					href="#footer">Contact Us</a>
			</div>

		</div>

		<div class="footer-bottom">&copy; 2026 ZingBites. All Rights
			Reserved.</div>
	</footer>
        
        
        


	<!-- RAZORPAY TEST MODE CHECKOUT -->
	<script src="https://checkout.razorpay.com/v1/checkout.js"></script>
	<script>
	const checkoutForm = document.getElementById("checkoutForm");

	checkoutForm.addEventListener("submit", function (e) {
		if (!this.checkValidity()) {
			e.preventDefault();
			this.reportValidity();
			return;
		}

		const selectedPayment = document.querySelector('input[name="paymentMethod"]:checked').value;

		// Cash on Delivery: process directly via OrderServlet
		if (selectedPayment === "COD") {
			return;
		}

		// Already paid via Razorpay: submit form to OrderServlet
		if (document.getElementById("razorpayPaymentId").value) {
			return;
		}

		// CARD or UPI: open Razorpay Checkout
		e.preventDefault();

		const selectedUpiApp = document.querySelector('input[name="upiApp"]:checked')?.value || "";
		const upiId = document.getElementById("upiId")?.value.trim() || "";

		const options = {
			key: "rzp_test_SOEWU7IYf2xktM",
			amount: <%= razorpayAmount %>,
			currency: "INR",
			name: "ZingBites",
			description: selectedPayment + " Order Payment",
			prefill: {
				name: document.getElementById("fullName").value,
				email: document.getElementById("email").value,
				contact: document.getElementById("phone").value
			},
			notes: {
				payment_option: selectedPayment,
				upi_app: selectedUpiApp,
				upi_id: upiId
			},
			theme: {
				color: "#6E1E2B"
			},
			handler: function (response) {
				document.getElementById("razorpayPaymentId").value = response.razorpay_payment_id;
				checkoutForm.submit();
			}
		};

		const rzp = new Razorpay(options);
		rzp.open();
	});
</script>

</body>

</html>