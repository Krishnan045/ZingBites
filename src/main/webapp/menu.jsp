<%@page import="com.tap.module.CartItem"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.tap.module.Menu"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8" />
<meta content="width=device-width, initial-scale=1.0" name="viewport" />
<title>ZingBites | Menu</title>


<style>

/* =========================================
   ZINGBITES MENU - PEACH CORAL THEME
========================================= */
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
	font-family: Arial, Helvetica, sans-serif;
}

:root {
	--primary: #ff6848;
	--primary-dark: #e94e30;
	--secondary: #ff9b72;
	--peach: #ffd0ad;
	--cream: #fff4e9;
	--background: #fffaf4;
	--white: #ffffff;
	--dark: #32170f;
	--text: #65483c;
	--muted: #958076;
	--border: #f1dfd2;
	--green: #278653;
	--red: #d94a3a;
}

html {
	scroll-behavior: smooth;
}

body {
	background: var(--background);
	color: var(--dark);
}

/* =========================================
   NAVBAR
========================================= */
.navbar {
	width: 100%;
	min-height: 78px;
	padding: 12px 5%;
	display: flex;
	justify-content: space-between;
	align-items: center;
	gap: 25px;
	background: rgba(255, 249, 242, 0.97);
	backdrop-filter: blur(15px);
	box-shadow: 0 3px 18px rgba(70, 35, 20, 0.07);
	position: sticky;
	top: 0;
	z-index: 100;
	animation: navbarDrop 0.7s ease both;
}

.navbar .logo {
	font-size: 29px;
	font-weight: 800;
	text-decoration: none;
	color: var(--dark);
	white-space: nowrap;
	transition: transform 0.3s ease;
}

.navbar .logo span {
	color: var(--primary);
}

.navbar .logo:hover {
	transform: scale(1.04);
}

.navbar .nav-links {
	display: flex;
	align-items: center;
	gap: 30px;
}

.navbar .nav-links a {
	position: relative;
	color: var(--dark);
	text-decoration: none;
	font-size: 14px;
	font-weight: 700;
	transition: color 0.3s ease;
}

.navbar .nav-links a:visited {
	color: var(--dark);
}

.navbar .nav-links a::after {
	content: "";
	position: absolute;
	width: 0;
	height: 3px;
	left: 0;
	bottom: -7px;
	background: var(--primary);
	border-radius: 10px;
	transition: width 0.3s ease;
}

.navbar .nav-links a:hover, .navbar .nav-links a.active {
	color: var(--primary);
}

.navbar .nav-links a:hover::after {
	width: 100%;
}

.navbar .nav-actions {
	display: flex;
	align-items: center;
	gap: 10px;
}

.navbar .nav-btn {
	display: inline-flex;
	justify-content: center;
	align-items: center;
	padding: 10px 18px;
	border: 1px solid var(--primary);
	border-radius: 25px;
	background: white;
	color: var(--primary);
	text-decoration: none;
	font-size: 14px;
	font-weight: 700;
	transition: all 0.3s ease;
}

.navbar .nav-btn:visited {
	color: var(--primary);
}

.navbar .nav-btn:hover {
	background: var(--primary);
	color: white;
	transform: translateY(-3px);
	box-shadow: 0 6px 15px rgba(255, 104, 72, 0.2);
}

.navbar .cart-btn {
	background: var(--primary);
	color: white;
}

.navbar .cart-btn:visited {
	color: white;
}

.navbar .cart-btn:hover {
	background: var(--primary-dark);
	color: white;
}

.navbar .profile-btn {
	display: inline-flex;
	align-items: center;
	justify-content: center;
	padding: 0;
	border: none;
	background: transparent;
}

.navbar .profile-btn img {
	width: 38px;
	height: 38px;
	border-radius: 50%;
	object-fit: cover;
	border: 2px solid var(--peach);
	transition: transform 0.3s ease;
}

.navbar .profile-btn:hover img {
	transform: scale(1.12);
}

/* =========================================
   HERO SECTION
========================================= */
.hero {
	padding: 65px 7%;
	background: radial-gradient(circle at 90% 20%, rgba(255, 104, 72, 0.18),
		transparent 30%),
		linear-gradient(115deg, #ffd0ad, #fff0e3 60%, #ffe1cd);
	position: relative;
	overflow: hidden;
}

/* Decorative circle */
.hero::after {
	content: "";
	position: absolute;
	width: 280px;
	height: 280px;
	right: 8%;
	top: -120px;
	border-radius: 50%;
	border: 35px solid rgba(255, 104, 72, 0.09);
	animation: rotateDecoration 18s linear infinite;
	pointer-events: none;
}

.eyebrow {
	display: inline-block;
	background: white;
	border: 1px solid #ffd6c0;
	color: var(--primary-dark);
	border-radius: 30px;
	padding: 9px 16px;
	font-size: 12px;
	font-weight: bold;
	letter-spacing: 1.5px;
	position: relative;
	z-index: 1;
	animation: slideUp 0.7s ease both;
}

.hero h1 {
	max-width: 750px;
	font-size: clamp(32px, 5vw, 52px);
	line-height: 1.15;
	margin: 20px 0 14px;
	color: var(--dark);
	position: relative;
	z-index: 1;
	animation: slideUp 0.9s ease 0.15s both;
}

.hero h1 span {
	color: var(--primary);
}

.hero p {
	max-width: 620px;
	color: var(--text);
	line-height: 1.8;
	font-size: 15px;
	position: relative;
	z-index: 1;
	animation: slideUp 0.9s ease 0.3s both;
}

.hero-meta {
	display: flex;
	flex-wrap: wrap;
	gap: 12px;
	margin-top: 25px;
	position: relative;
	z-index: 1;
}

.hero-meta span {
	background: rgba(255, 255, 255, 0.85);
	border: 1px solid var(--border);
	border-radius: 30px;
	padding: 11px 16px;
	font-size: 13px;
	font-weight: bold;
	color: var(--text);
	transition: all 0.3s ease;
	animation: slideUp 0.8s ease both;
}

.hero-meta span:nth-child(2) {
	animation-delay: 0.15s;
}

.hero-meta span:nth-child(3) {
	animation-delay: 0.3s;
}

.hero-meta span:hover {
	background: var(--primary);
	color: white;
	transform: translateY(-4px);
}

/* =========================================
   MAIN CONTENT
========================================= */
.content {
	max-width: 1500px;
	margin: auto;
	padding: 50px 7% 70px;
}

#menu {
	scroll-margin-top: 100px;
}

.heading {
	display: flex;
	justify-content: space-between;
	align-items: end;
	gap: 15px;
	flex-wrap: wrap;
	margin-bottom: 28px;
}

.heading h2 {
	font-size: 30px;
	margin-bottom: 8px;
	color: var(--dark);
	font-weight: 800;
}

.heading p {
	font-size: 14px;
	color: var(--muted);
}

.count {
	background: #ffe9d9;
	color: var(--primary-dark);
	padding: 10px 16px;
	border-radius: 30px;
	font-size: 13px;
	font-weight: bold;
}

/* =========================================
   MENU GRID
========================================= */
.grid {
	display: grid;
	grid-template-columns: repeat(3, minmax(0, 1fr));
	gap: 25px;
}

.card {
	min-width: 0;
	background: white;
	border: 1px solid var(--border);
	border-radius: 18px;
	overflow: hidden;
	box-shadow: 0 6px 20px rgba(80, 40, 20, 0.07);
	transition: transform 0.4s ease, box-shadow 0.4s ease, border-color 0.4s
		ease;
	animation: cardAppear 0.8s ease both;
}

.card:nth-child(2) {
	animation-delay: 0.1s;
}

.card:nth-child(3) {
	animation-delay: 0.2s;
}

.card:nth-child(4) {
	animation-delay: 0.3s;
}

.card:nth-child(5) {
	animation-delay: 0.4s;
}

.card:nth-child(6) {
	animation-delay: 0.5s;
}

.card:hover {
	transform: translateY(-9px);
	border-color: #ffc09f;
	box-shadow: 0 16px 35px rgba(80, 40, 20, 0.13);
}

/* =========================================
   FOOD IMAGE
========================================= */
.image-wrap {
	height: 205px;
	position: relative;
	background: #ffe8d8;
	overflow: hidden;
}

.food-image {
	width: 100%;
	height: 100%;
	object-fit: cover;
	display: block;
	transition: transform 0.6s ease;
}

.card:hover .food-image {
	transform: scale(1.09);
}

/* MENU ID BADGE */
.menu-id {
	position: absolute;
	top: 12px;
	left: 12px;
	padding: 6px 10px;
	background: rgba(50, 23, 15, 0.85);
	color: white;
	border-radius: 20px;
	font-size: 11px;
	font-weight: bold;
}

/* CATEGORY BADGE */
.category {
	position: absolute;
	top: 12px;
	right: 12px;
	padding: 7px 12px;
	background: var(--primary);
	color: white;
	border-radius: 20px;
	font-size: 11px;
	font-weight: bold;
}

/* =========================================
   CARD DETAILS
========================================= */
.card-body {
	padding: 19px;
}

.item-heading {
	display: flex;
	justify-content: space-between;
	align-items: flex-start;
	gap: 10px;
	margin-bottom: 12px;
}

.item-heading h3 {
	font-size: 19px;
	line-height: 1.4;
	color: var(--dark);
}

/* RATING */
.rating {
	white-space: nowrap;
	background: #fff0d6;
	color: #d18b20;
	border-radius: 20px;
	padding: 7px 10px;
	font-size: 12px;
	font-weight: bold;
}

.description {
	min-height: 40px;
	color: var(--muted);
	font-size: 13px;
	line-height: 1.7;
}

hr {
	border: 0;
	border-top: 1px solid #f3e9e0;
	margin: 17px 0 15px;
}

/* =========================================
   PRICE AND ADD TO CART
========================================= */
.card-bottom {
	display: flex;
	justify-content: space-between;
	align-items: center;
	flex-wrap: wrap;
	gap: 12px;
}

.price {
	font-size: 22px;
	font-weight: 800;
	color: var(--dark);
}

/* ADD TO CART BUTTON */
.button {
	display: inline-block;
	background: linear-gradient(120deg, var(--primary), #ff946c);
	color: white;
	text-decoration: none;
	border: none;
	border-radius: 25px;
	padding: 11px 17px;
	font-size: 13px;
	font-weight: bold;
	cursor: pointer;
	box-shadow: 0 5px 13px rgba(255, 104, 72, 0.18);
	transition: all 0.3s ease;
}

.button:hover {
	background: var(--primary-dark);
	color: white;
	transform: translateY(-4px);
	box-shadow: 0 9px 20px rgba(255, 104, 72, 0.28);
}

.button:active {
	transform: scale(0.96);
}

/* =========================================
   AVAILABILITY
========================================= */
.availability {
	margin-top: 10px;
	font-size: 12px;
	font-weight: bold;
	color: var(--green);
}

/* Unavailable text */
.card:has(.availability) {
	position: relative;
}

.image-path {
	margin-top: 7px;
	min-height: 0;
	font-size: 11px;
	overflow-wrap: anywhere;
}

/* =========================================
   NOTE
========================================= */
.note {
	margin-top: 30px;
	padding: 17px 20px;
	border-left: 4px solid var(--primary);
	border-radius: 10px;
	background: #fff0e7;
	color: var(--text);
	font-size: 13px;
	line-height: 1.7;
}

/* =========================================
   FOOTER
========================================= */
.footer {
	padding: 50px 7% 20px;
	background: #32170f;
	color: white;
}

.footer-content {
	display: grid;
	grid-template-columns: 2fr 1fr 1fr;
	gap: 35px;
	max-width: 1300px;
	margin: 0 auto 35px;
}

.footer-logo {
	margin-bottom: 14px;
	font-size: 28px;
	font-weight: 800;
}

.footer-logo span {
	color: var(--primary);
}

.footer-about p {
	max-width: 390px;
	color: #e0c8bb;
	font-size: 14px;
	line-height: 1.8;
}

.footer-column h3 {
	margin-bottom: 17px;
	font-size: 16px;
}

.footer-column a {
	display: block;
	margin-bottom: 12px;
	color: #e0c8bb;
	font-size: 14px;
	transition: all 0.3s ease;
}

.footer-column a:hover {
	color: var(--secondary);
	transform: translateX(5px);
}

.footer-bottom {
	padding-top: 18px;
	border-top: 1px solid rgba(255, 255, 255, 0.15);
	color: #d2b8aa;
	text-align: center;
	font-size: 13px;
}

/* =========================================
   ANIMATION KEYFRAMES
========================================= */
@
keyframes navbarDrop {from { opacity:0;
	transform: translateY(-25px);
}

to {
	opacity: 1;
	transform: translateY(0);
}

}
@
keyframes slideUp {from { opacity:0;
	transform: translateY(30px);
}

to {
	opacity: 1;
	transform: translateY(0);
}

}
@
keyframes cardAppear {from { opacity:0;
	transform: translateY(25px);
}

to {
	opacity: 1;
	transform: translateY(0);
}

}
@
keyframes rotateDecoration {from { transform:rotate(0deg);
	
}

to {
	transform: rotate(360deg);
}

}

/* =========================================
   RESPONSIVE DESIGN
========================================= */
@media ( max-width : 1000px) {
	.grid {
		grid-template-columns: repeat(2, minmax(0, 1fr));
	}
	.footer-content {
		grid-template-columns: 1fr 1fr;
	}
	.footer-about {
		grid-column: 1/-1;
	}
}

@media ( max-width : 650px) {
	.navbar {
		padding: 14px 5%;
		flex-wrap: wrap;
	}
	.navbar .logo {
		font-size: 25px;
	}
	.navbar .nav-links {
		width: 100%;
		justify-content: space-between;
		gap: 8px;
	}
	.navbar .nav-links a {
		font-size: 12px;
	}
	.navbar .nav-actions {
		gap: 7px;
	}
	.navbar .nav-btn {
		padding: 8px 10px;
		font-size: 12px;
	}
	.hero {
		padding: 45px 5%;
	}
	.hero h1 {
		font-size: 36px;
	}
	.hero p {
		font-size: 14px;
	}
	.hero-meta {
		gap: 8px;
	}
	.hero-meta span {
		padding: 9px 11px;
		font-size: 11px;
	}
	.content {
		padding: 35px 5% 50px;
	}
	.heading h2 {
		font-size: 25px;
	}
	.grid {
		grid-template-columns: 1fr;
		gap: 20px;
	}
	.image-wrap {
		height: 220px;
	}
	.card-body {
		padding: 16px;
	}
	.footer-content {
		grid-template-columns: 1fr 1fr;
		gap: 25px 15px;
	}
	.footer-about {
		grid-column: 1/-1;
	}
}

/* =========================================
   ACCESSIBILITY
========================================= */
@media ( prefers-reduced-motion : reduce) {
	*, *::before, *::after {
		animation-duration: 0.01ms !important;
		animation-iteration-count: 1 !important;
		transition-duration: 0.01ms !important;
	}
}
</style>


</head>
<body>


	<!-- NAVIGATION BAR -->
	<header class="navbar">
		<a href="<%=request.getContextPath()%>/RestaurantServlet#restaurants"
			class="logo"><span>Zing</span>Bites</a>


		<nav class="nav-links">
			<a href="RestaurantServlet">Home</a> <a
				href="<%=request.getContextPath()%>/RestaurantServlet#restaurants">Restaurants
			</a> <a href="#menu">Menu</a> <a href="#footer">Contact</a>
		</nav>

		<div class="nav-actions">
			<a href="login.html" class="nav-btn">Login</a> <a href="signUp.html"
				class="nav-btn">SignUp</a> <a href="cart.jsp"
				class="nav-btn cart-btn">Cart &#128722;</a> <a href="profile.jsp"
				class="nav-btn profile-btn" title="Profile"> <img
				src="images/banner/navbar/profile.png" alt="Profile">
			</a>
		</div>
	</header>



	<section class="hero">
		<span class="eyebrow"> FRESHLY PREPARED &middot; DELIVERED WITH
			CARE </span>
		<h1>
			Find your next <span> favourite meal. </span>
		</h1>
		<p>Explore delicious dishes from ZingBites restaurants. Check each
			item's details, price, rating, image and availability before
			choosing.</p>
		<div class="hero-meta">
			<span> 🍽️ Delicious choices </span> <span> ⭐ Customer ratings
			</span> <span> 🛵 Easy ordering </span>
		</div>
	</section>




	<main class="content">
		<div class="heading">
			<div>
				<h2>Popular Menu Items</h2>
				<p>Explore dishes available from our restaurants.</p>
			</div>
		
		</div>


		<section class="grid" id="menu">

			<%
             List<Menu> menuByRestaurantId =(List<Menu>) request.getAttribute("menuByRestaurantId");

              if (menuByRestaurantId != null && !menuByRestaurantId.isEmpty()) {

              for (Menu menu : menuByRestaurantId) { 
             %>

			<article class="card">

				<div class="image-wrap">

					<img class="food-image"
						src="<%= request.getContextPath() %>/<%= menu.getImagePath() %>"
						alt="<%= menu.getItemName() %>"> <span class="menu-id"><%= menu.getMenuId() %>
					</span> <span class="category"><%= menu.getCategory() %> </span>

				</div>

				<div class="card-body">

					<div class="item-heading">
						<h3><%= menu.getItemName() %></h3>

						<span class="rating"> ★<%= menu.getRatings() %></span>
					</div>

					<p class="description"><%= menu.getDescription() %></p>


					<div class="card-bottom">

						<span class="price"> ₹ <%= menu.getPrice() %></span> <span
							class="availability"> <%= menu.isAvailable() ? "Available" : "Unavailable" %>
						</span>

						<form action="callCartServlet" method="post">

							<input type=hidden name=menuId value=<%=menu.getMenuId() %>>
							<input type=hidden name=restaurantId
								value=<%=menu.getRestaurantId()%>> <input type=hidden
								name=quantity value=1> <input type=hidden name=action
								value=add> <input type=submit class="button"
								value="Add To Cart">


						</form>

					</div>







				</div>

			</article>

			<%
    }

} else {
%>

			<h3>No menu items available for this restaurant.</h3>

			<%
}
%>


		</section>

		<div class="note"></div>
	</main>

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

