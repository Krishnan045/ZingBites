<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.tap.module.Order"%>

<%
    if (session.getAttribute("loggedInUser") == null) {
        response.sendRedirect(request.getContextPath() + "/login.html");
        return;
    }

    List<Order> orders = (List<Order>) request.getAttribute("orders");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>My Orders - ZingBites</title>

<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/profile.css?v=2">

<!-- Force page to start at the top on refresh -->
<script>
	if ("scrollRestoration" in history) {
		history.scrollRestoration = "manual";
	}
	window.addEventListener("load", function() {
		window.scrollTo({ top: 0, left: 0, behavior: "instant" });
	});
</script>
</head>

<body>

	<!-- LOGOUT POPUP TOGGLE -->
	<input type="checkbox" id="logout-popup-toggle" hidden>

	<!-- NAVIGATION BAR -->
	<header class="navbar">
		<a href="${pageContext.request.contextPath}/RestaurantServlet" class="logo">
			<span>Zing</span>Bites
		</a>

		<nav class="nav-links">
			<a href="${pageContext.request.contextPath}/RestaurantServlet">Home</a>
			<a href="${pageContext.request.contextPath}/RestaurantServlet#restaurants">Restaurants</a>
			<a href="#footer">Contact</a>
		</nav>

		<div class="nav-actions">
			<a href="${pageContext.request.contextPath}/login.html" class="nav-btn">Login</a>
			<a href="${pageContext.request.contextPath}/signUp.html" class="nav-btn">SignUp</a>
			<a href="${pageContext.request.contextPath}/cart.jsp" class="nav-btn cart-btn">Cart &#128722;</a>
			<a href="${pageContext.request.contextPath}/ProfileServlet" class="nav-btn profile-btn" title="Profile">
				<img src="${pageContext.request.contextPath}/images/banner/navbar/profile.png" alt="Profile">
			</a>
		</div>
	</header>


	<!-- PAGE HEADING -->
	<section class="page-heading">
		<h1>MY ACCOUNT</h1>
		<p>Manage your personal information and orders</p>
	</section>


	<!-- ACCOUNT CONTAINER -->
	<div class="account-container">

		<!-- SIDEBAR -->
		<aside class="account-sidebar">
			<h3>ACCOUNT MENU</h3>

			<a href="${pageContext.request.contextPath}/ProfileServlet"
				class="sidebar-link">
				<span>👤</span> My Profile
			</a>

			<a href="${pageContext.request.contextPath}/OrdersServlet"
				class="sidebar-link active">
				<span>📦</span> My Orders
			</a>

			<label for="logout-popup-toggle" class="sidebar-link logout-link" style="cursor: pointer;">
				<span>🚪</span> Logout
			</label>
		</aside>


		<!-- ORDERS CONTENT -->
		<main class="account-content">

			<div class="content-heading">
				<h2>My Orders</h2>
				<p>View your order history, payment method, and status</p>
			</div>

			<% if (orders == null || orders.isEmpty()) { %>

			<div class="empty-orders">
				<div class="empty-icon">📦</div>
				<h3>No Orders Found</h3>
				<p>You haven't placed any orders yet. Explore our restaurants
					and order your favourite food.</p>
				<a href="${pageContext.request.contextPath}/RestaurantServlet"
					class="browse-btn">EXPLORE RESTAURANTS</a>
			</div>

			<% } else { %>

			<div class="orders-list">

				<% for (Order order : orders) { %>

				<div class="order-card">

					<div class="order-card-header">
						<div>
							<h3>Order #<%= order.getOrderId() %></h3>
							<p><%= order.getOrderDate() %></p>
						</div>

						<span class="order-status"><%= order.getStatus() %></span>
					</div>

					<div class="order-details">
						<div class="order-detail-item">
							<span>Restaurant ID</span>
							<strong><%= order.getRestaurantId() %></strong>
						</div>

						<div class="order-detail-item">
							<span>Total Amount</span>
							<strong>₹<%= order.getTotalAmount() %></strong>
						</div>

						<div class="order-detail-item">
							<span>Payment Method</span>
							<strong><%= order.getPaymentMode() %></strong>
						</div>
					</div>

				</div>

				<% } %>

			</div>

			<% } %>

		</main>

	</div>


	<!-- FOOTER -->
	<footer class="footer" id="footer">
		<div class="footer-content">

			<div class="footer-about">
				<div class="footer-logo">
					Zing<span>Bites</span>
				</div>
				<p>Good Food. Good Mood. Delivered Fast. Explore restaurants,
					discover delicious meals and enjoy convenient food ordering with
					ZingBites.</p>
			</div>

			<div class="footer-column">
				<h3>Quick Links</h3>
				<a href="${pageContext.request.contextPath}/RestaurantServlet">Home</a>
				<a href="${pageContext.request.contextPath}/RestaurantServlet#restaurants">Restaurants</a>
			</div>

			<div class="footer-column">
				<h3>Customer</h3>
				<a href="${pageContext.request.contextPath}/login.html">Login</a>
				<a href="${pageContext.request.contextPath}/cart.jsp">My Cart</a>
				<a href="#footer">Contact Us</a>
			</div>

		</div>

		<div class="footer-bottom">&copy; 2026 ZingBites. All Rights Reserved.</div>
	</footer>


	<!-- LOGOUT CONFIRMATION POPUP -->
	<div class="logout-overlay">
		<div class="logout-modal">
			<div class="logout-icon">🚪</div>
			<h2>Confirm Logout</h2>
			<p>Are you sure you want to log out of your ZingBites account?</p>
			<div class="logout-actions">
				<label for="logout-popup-toggle" class="cancel-logout">Cancel</label>
				<a href="${pageContext.request.contextPath}/LogoutServlet" class="confirm-logout">Logout</a>
			</div>
		</div>
	</div>

</body>
</html>