<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>



<%@ page import="java.util.List"%>
<%@ page import="com.tap.module.Order"%>

<%
    if (session.getAttribute("loggedInUser") == null) {
        response.sendRedirect(request.getContextPath() + "/login.html");
        return;
    }

    List<Order> orders =
        (List<Order>) request.getAttribute("orders");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Orders - ZingBites</title>

<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/profile.css">
</head>

<body>

	<!-- NAVBAR -->
	<header class="navbar">

		<div class="logo">🍊 ZingBites</div>

		<nav>
			<a href="${pageContext.request.contextPath}/RestaurantServlet">Home</a>
			<a href="${pageContext.request.contextPath}/RestaurantServlet">Restaurants</a>
			<a href="${pageContext.request.contextPath}/cart.jsp">Cart</a> <a
				href="${pageContext.request.contextPath}/ProfileServlet"
				class="nav-active">My Account</a>
		</nav>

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
				class="sidebar-link"> <span>👤</span> My Profile
			</a> <a href="${pageContext.request.contextPath}/OrdersServlet"
				class="sidebar-link active"> <span>📦</span> My Orders
			</a> <a href="${pageContext.request.contextPath}/LogoutServlet"
				class="sidebar-link logout-link"> <span>🚪</span> Logout
			</a>

		</aside>


		<!-- ORDERS CONTENT -->
		<main class="account-content">

			


			<% if (orders == null || orders.isEmpty()) { %>

			<div class="empty-orders">

				<div class="empty-icon">📦</div>

				<h3>No Orders Found</h3>

				<p>You haven't placed any orders yet. Explore our restaurants
					and order your favourite food.</p>

				<a href="${pageContext.request.contextPath}/RestaurantServlet"
					class="browse-btn"> EXPLORE RESTAURANTS </a>

			</div>

			<% } else { %>

			<div class="orders-list">

				<% for (Order order : orders) { %>

				<div class="order-card">

					<div class="order-card-header">

						<div>
							<h3>
								Order #<%= order.getOrderId() %>
							</h3>

							<p>
								<%= order.getOrderDate() %>
							</p>
						</div>

						<span class="order-status"> <%= order.getStatus() %>
						</span>

					</div>


					<div class="order-details">

						<div class="order-detail-item">

							<span>Restaurant ID</span> <strong> <%= order.getRestaurantId() %>
							</strong>
							
						
							</strong>

						</div>


						<div class="order-detail-item">

							<span>Total Amount</span> <strong> ₹<%= order.getTotalAmount() %>
							</strong>

						</div>


						<div class="order-detail-item">

							<span>Payment Method</span> <strong> <%= order.getPaymentMode() %>
							</strong>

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
				<a href="RestaurantServlet">Home</a> <a href="#restaurants">Restaurants</a>

			</div>

			<div class="footer-column">
				<h3>Customer</h3>
				<a href="login.html">Login</a> <a href="cart.jsp">My Cart</a> <a
					href="#footer">Contact Us</a>
			</div>

		</div>

		<div class="footer-bottom">&copy; 2026 ZingBites. All Rights
			Reserved.</div>
	</footer>


</body>
</html>
