<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>


<%@ page import="com.tap.module.User"%>

<%
    if (session.getAttribute("loggedInUser") == null) {
        response.sendRedirect(request.getContextPath() + "/login.html");
        return;
    }

    User profileUser = (User) request.getAttribute("profileUser");

    if (profileUser == null) {
        response.sendRedirect(request.getContextPath() + "/ProfileServlet");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Profile - ZingBites</title>

<link rel="stylesheet"  href="${pageContext.request.contextPath}/css/profile.css?v=10">
</head>

<body>

	 <!-- NAVIGATION BAR -->
	<header class="navbar">
		<a href="<%=request.getContextPath()%>/RestaurantServlet#restaurants" class="logo"><span>Zing</span>Bites</a>


		<nav class="nav-links">
			<a href="RestaurantServlet">Home</a> 
			<a
				href="<%=request.getContextPath()%>/RestaurantServlet#restaurants">Restaurants
			</a> 
			
			 <a href="#Myprofile">My Account</a>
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
				class="sidebar-link active"> <span>👤</span> My Profile
			</a> <a href="${pageContext.request.contextPath}/OrdersServlet"
				class="sidebar-link"> <span>📦</span> My Orders
			</a> <label for="logout-popup-toggle"
				class="sidebar-link logout-link"> <span>🚪</span> Logout
			</label>
		</aside>


		<!-- PROFILE CONTENT -->
		<main class="account-content">




			<div class="profile-card">

				<div class="profile-card-header">

					<div class="profile-avatar">
						<%= profileUser.getName() != null &&
                        !profileUser.getName().isEmpty()
                        ? profileUser.getName().substring(0, 1).toUpperCase()
                        : "U" %>
					</div>

					<div>
						<h3><%= profileUser.getName() %></h3>
						<p>Manage your account information</p>
					</div>

				</div>


				<form
					action="${pageContext.request.contextPath}/UpdateProfileServlet"
					method="post" class="profile-form">

					<div class="form-grid">

						<div class="form-group">

							<label>Full Name</label> <input type="text" name="name"
								value="<%= profileUser.getName() != null ? profileUser.getName() : "" %>"
								placeholder="Enter your full name" required>

						</div>


						<div class="form-group">

							<label>Email Address</label> <input type="email" name="email"
								value="<%= profileUser.getEmail() != null ? profileUser.getEmail() : "" %>"
								placeholder="Enter your email" required>

						</div>


						<div class="form-group">

							<label>Mobile Number</label> <input type="text" name="phone"
								value="<%= profileUser.getPhone() != null ? profileUser.getPhone() : "" %>"
								placeholder="Enter your mobile number">

						</div>


						<div class="form-group full-width">

							<label>Delivery Address</label>

							<textarea name="address" rows="4"
								placeholder="Enter your address"><%= profileUser.getAddress() != null ? profileUser.getAddress() : "" %></textarea>

						</div>

					</div>


					<div class="form-actions">

						<button type="submit" class="save-btn">SAVE CHANGES</button>

					</div>

				</form>

			</div>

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

     <input type="checkbox" id="logout-popup-toggle" hidden>

<div class="logout-overlay">

    <div class="logout-modal">

        <div class="logout-icon">👤</div>

        <h2>Are you leaving?</h2>

        <p>Do you really want to logout?</p>

        <div class="logout-actions">

            <label for="logout-popup-toggle" class="cancel-logout">
                Stay
            </label>

            <a href="${pageContext.request.contextPath}/LogoutServlet"
               class="confirm-logout">
                Yes, Logout
            </a>

        </div>

    </div>

</div>

</body>
</html>
