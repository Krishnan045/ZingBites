<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.tap.module.Menu"%>
<%@ page import="com.tap.module.Cart"%>
<%@ page import="com.tap.module.CartItem"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8" />
<meta content="width=device-width, initial-scale=1.0" name="viewport" />
<title>ZingBites | Menu</title>

<script>
	if ("scrollRestoration" in history) {
		history.scrollRestoration = "manual";
	}
	window.addEventListener("pageshow", function () {
		window.scrollTo(0, 0);
	});
</script>

<style>
/* =========================================
   RESET & BURGUNDY + CREAM THEME VARIABLES
========================================= */

* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
	font-family: 'Segoe UI', system-ui, -apple-system, Arial, sans-serif;
}

:root {
	--burgundy: #6E1E2B;
	--burgundy-dark: #4D131D;
	--terracotta: #D96C45;
	--terracotta-dark: #BA5633;
	--mustard: #E8B44A;
	--cream: #FAF7F0;
	--white: #FFFFFF;
	--espresso: #292820;
	--warm-grey: #77766F;
	--border: #E6DFD1;
	--green: #1f8b4c;
	--red: #d94a3a;
	--shadow-sm: 0 8px 24px rgba(41, 40, 32, 0.06);
	--shadow-lg: 0 20px 44px rgba(110, 30, 43, 0.16);
}

html {
	scroll-behavior: smooth;
	scroll-padding-top: 90px;
}

body {
	background: var(--cream);
	color: var(--espresso);
	overflow-x: hidden;
}

a {
	color: inherit;
	text-decoration: none;
}

/* =========================================
   STICKY ANIMATED NAVBAR
========================================= */

.navbar {
	width: 100%;
	min-height: 80px;
	padding: 12px 7%;
	display: flex;
	justify-content: space-between;
	align-items: center;
	gap: 24px;
	background: rgba(42, 14, 19, 0.94);
	backdrop-filter: blur(12px);
	-webkit-backdrop-filter: blur(12px);
	box-shadow: 0 6px 24px rgba(41, 40, 32, 0.14);
	position: sticky;
	top: 0;
	z-index: 1000;
	animation: navSlideDown 0.65s cubic-bezier(0.22, 1, 0.36, 1) both;
}

/* LOGO: Zing (white) + Bites (mustard) */
.navbar .logo {
	font-size: 28px;
	font-weight: 900;
	letter-spacing: -0.5px;
	color: var(--mustard);
	white-space: nowrap;
	transition: transform 0.3s ease, text-shadow 0.3s ease;
}

.navbar .logo span {
	color: var(--white);
}

.navbar .logo:hover {
	transform: scale(1.05);
	text-shadow: 0 0 16px rgba(232, 180, 74, 0.5);
}

/* NAV LINKS */
.navbar .nav-links {
	display: flex;
	align-items: center;
	gap: clamp(20px, 3vw, 40px);
}

.navbar .nav-links a {
	position: relative;
	color: var(--white);
	font-size: 14px;
	font-weight: 600;
	letter-spacing: 0.3px;
	padding-bottom: 5px;
	transition: color 0.3s ease, transform 0.3s ease;
}

.navbar .nav-links a:visited {
	color: var(--white);
}

.navbar .nav-links a::after {
	content: "";
	position: absolute;
	left: 50%;
	bottom: 0;
	width: 0;
	height: 2px;
	background: var(--mustard);
	border-radius: 2px;
	transform: translateX(-50%);
	transition: width 0.3s ease;
}

.navbar .nav-links a:hover,
.navbar .nav-links a.active {
	color: var(--mustard);
	transform: translateY(-2px);
}

.navbar .nav-links a:hover::after {
	width: 100%;
}

/* NAV ACTIONS */
.navbar .nav-actions {
	display: flex;
	align-items: center;
	gap: 10px;
}

.navbar .nav-btn,
.navbar .cart-btn {
	display: inline-flex;
	justify-content: center;
	align-items: center;
	padding: 8px 16px;
	border: 1px solid rgba(255, 255, 255, 0.8);
	border-radius: 8px;
	background: transparent;
	color: var(--white);
	font-size: 13px;
	font-weight: 600;
	white-space: nowrap;
	transition: all 0.3s ease;
}

.navbar .nav-btn:visited,
.navbar .cart-btn:visited {
	color: var(--white);
}

.navbar .nav-btn:hover,
.navbar .cart-btn:hover {
	background: var(--terracotta);
	border-color: var(--terracotta);
	color: var(--white);
	transform: translateY(-3px);
	box-shadow: 0 8px 20px rgba(217, 108, 69, 0.4);
}

.navbar .profile-btn {
	width: 38px;
	height: 38px;
	padding: 0;
	border: 1.5px solid rgba(255, 255, 255, 0.85);
	border-radius: 50%;
	overflow: hidden;
	background: rgba(255, 255, 255, 0.1);
}

.navbar .profile-btn:hover {
	border-color: var(--mustard);
	background: transparent;
	transform: scale(1.1);
	box-shadow: 0 0 14px rgba(232, 180, 74, 0.5);
}

.navbar .profile-btn img {
	width: 100%;
	height: 100%;
	border-radius: 50%;
	object-fit: cover;
	display: block;
}

/* =========================================
   HERO SECTION (BURGUNDY + GOLD ACCENTS)
========================================= */

.hero {
	padding: 32px 7%;
	background:
		linear-gradient(90deg, rgba(20, 12, 10, 0.78) 0%, rgba(20, 12, 10, 0.45) 100%),
		url('images/banner/Hero/Home.jpg')
		center / cover no-repeat;
	color: var(--white);
	position: relative;
	overflow: hidden;
}

.hero::after {
	display: none;
}

.hero::after {
	content: "";
	position: absolute;
	width: 300px;
	height: 300px;
	right: 6%;
	top: -110px;
	border-radius: 50%;
	border: 32px solid rgba(232, 180, 74, 0.12);
	animation: rotateSlow 20s linear infinite;
	pointer-events: none;
}

.eyebrow {
	display: inline-block;
	background: rgba(232, 180, 74, 0.16);
	border: 1px solid rgba(232, 180, 74, 0.45);
	color: var(--mustard);
	border-radius: 30px;
	padding: 8px 18px;
	font-size: 12px;
	font-weight: 800;
	letter-spacing: 1.8px;
	position: relative;
	z-index: 1;
	animation: fadeUp 0.7s ease both;
}

.hero h1 {
	max-width: 760px;
	font-size: clamp(34px, 5vw, 54px);
	font-weight: 900;
	line-height: 1.12;
	margin: 20px 0 14px;
	color: var(--white);
	position: relative;
	z-index: 1;
	animation: fadeUp 0.8s ease 0.15s both;
}

.hero h1 span {
	background: linear-gradient(135deg, var(--mustard), var(--terracotta));
	-webkit-background-clip: text;
	-webkit-text-fill-color: transparent;
}

.hero p {
	max-width: 620px;
	color: rgba(250, 247, 240, 0.86);
	line-height: 1.75;
	font-size: 15px;
	position: relative;
	z-index: 1;
	animation: fadeUp 0.8s ease 0.3s both;
}

.hero-meta {
	display: flex;
	flex-wrap: wrap;
	gap: 12px;
	margin-top: 26px;
	position: relative;
	z-index: 1;
}

.hero-meta span {
	background: rgba(255, 255, 255, 0.12);
	backdrop-filter: blur(6px);
	border: 1px solid rgba(255, 255, 255, 0.22);
	border-radius: 30px;
	padding: 10px 18px;
	font-size: 13px;
	font-weight: 600;
	color: var(--cream);
	transition: all 0.3s ease;
	animation: fadeUp 0.8s ease both;
}

.hero-meta span:nth-child(2) { animation-delay: 0.15s; }
.hero-meta span:nth-child(3) { animation-delay: 0.3s; }

.hero-meta span:hover {
	background: var(--terracotta);
	border-color: var(--terracotta);
	color: var(--white);
	transform: translateY(-4px);
}

/* =========================================
   MAIN CONTENT & HEADING
========================================= */

.content {
	max-width: 1420px;
	margin: auto;
	padding: 56px 7% 75px;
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
	margin-bottom: 32px;
}

.heading h2 {
	font-size: clamp(26px, 3.2vw, 36px);
	margin-bottom: 6px;
	color: var(--espresso);
	font-weight: 900;
	letter-spacing: -0.4px;
}

.heading p {
	font-size: 15px;
	color: var(--warm-grey);
}

/* =========================================
   MENU GRID & ANIMATED CARDS
========================================= */

.grid {
	display: grid;
	grid-template-columns: repeat(3, minmax(0, 1fr));
	gap: 28px;
}

.card {
	min-width: 0;
	background: var(--white);
	border: 1px solid var(--border);
	border-radius: 20px;
	overflow: hidden;
	box-shadow: var(--shadow-sm);
	position: relative;
	display: flex;
	flex-direction: column;
	transition: transform 0.38s cubic-bezier(0.22, 1, 0.36, 1),
	            box-shadow 0.38s ease,
	            border-color 0.38s ease;
	animation: cardRise 0.7s cubic-bezier(0.22, 1, 0.36, 1) both;
}

.card:nth-child(2) { animation-delay: 0.08s; }
.card:nth-child(3) { animation-delay: 0.16s; }
.card:nth-child(4) { animation-delay: 0.24s; }
.card:nth-child(5) { animation-delay: 0.32s; }
.card:nth-child(6) { animation-delay: 0.40s; }

.card::after {
	content: "";
	position: absolute;
	bottom: 0;
	left: 0;
	width: 0;
	height: 4px;
	background: linear-gradient(90deg, var(--burgundy), var(--mustard), var(--terracotta));
	transition: width 0.4s ease;
}

.card:hover {
	transform: translateY(-10px);
	border-color: rgba(110, 30, 43, 0.35);
	box-shadow: var(--shadow-lg);
}

.card:hover::after {
	width: 100%;
}

/* =========================================
   FOOD IMAGE & CATEGORY BADGE
========================================= */

.image-wrap {
	height: 215px;
	position: relative;
	background: #efe7dc;
	overflow: hidden;
}

.food-image {
	width: 100%;
	height: 100%;
	object-fit: cover;
	display: block;
	transition: transform 0.65s cubic-bezier(0.22, 1, 0.36, 1);
}

.card:hover .food-image {
	transform: scale(1.09);
}

.category {
	position: absolute;
	top: 14px;
	right: 14px;
	padding: 6px 13px;
	background: rgba(41, 40, 32, 0.85);
	backdrop-filter: blur(4px);
	color: var(--mustard);
	border: 1px solid rgba(232, 180, 74, 0.35);
	border-radius: 20px;
	font-size: 11px;
	font-weight: 800;
	letter-spacing: 0.4px;
}

/* =========================================
   CARD DETAILS & GREEN RATING
========================================= */

.card-body {
	padding: 20px 22px 24px;
	display: flex;
	flex-direction: column;
	flex: 1;
}

.item-heading {
	display: flex;
	justify-content: space-between;
	align-items: flex-start;
	gap: 10px;
	margin-bottom: 10px;
}

.item-heading h3 {
	font-size: 19px;
	font-weight: 800;
	line-height: 1.35;
	color: var(--espresso);
	transition: color 0.3s ease;
}

.card:hover .item-heading h3 {
	color: var(--burgundy);
}

/* GREEN RATING BADGE */
.rating {
	white-space: nowrap;
	background: var(--green);
	color: var(--white);
	border-radius: 20px;
	padding: 5px 11px;
	font-size: 12px;
	font-weight: 800;
	box-shadow: 0 4px 12px rgba(31, 139, 76, 0.25);
	transition: transform 0.3s ease;
}

.card:hover .rating {
	transform: scale(1.08);
}

.description {
	min-height: 42px;
	color: var(--warm-grey);
	font-size: 13px;
	line-height: 1.65;
}

hr {
	border: 0;
	border-top: 1px dashed var(--border);
	margin: 16px 0;
}

/* =========================================
   PRICE, AVAILABILITY & CART CONTROLS
========================================= */

.card-bottom {
	margin-top: auto;
	display: flex;
	justify-content: space-between;
	align-items: center;
	flex-wrap: wrap;
	gap: 12px;
}

.price {
	font-size: 22px;
	font-weight: 900;
	color: var(--espresso);
}

.availability {
	font-size: 12px;
	font-weight: 700;
}

.cart-quantity-section {
	display: flex;
	align-items: center;
	gap: 10px;
}

.button {
	display: inline-block;
	background: linear-gradient(135deg, var(--terracotta), #e58255);
	color: var(--white);
	border: none;
	border-radius: 30px;
	padding: 10px 18px;
	font-size: 13px;
	font-weight: 700;
	cursor: pointer;
	box-shadow: 0 6px 16px rgba(217, 108, 69, 0.28);
	transition: all 0.3s ease;
}

.button:hover {
	background: var(--burgundy);
	transform: translateY(-3px);
	box-shadow: 0 10px 22px rgba(110, 30, 43, 0.32);
}

.button:active {
	transform: scale(0.96);
}

.unavailable-btn {
	background: #d8d4cc;
	color: #77766f;
	cursor: not-allowed;
	box-shadow: none;
}

.unavailable-btn:hover {
	background: #d8d4cc;
	transform: none;
	box-shadow: none;
}

.quantity-controls {
	display: flex;
	align-items: center;
	gap: 10px;
	background: var(--cream);
	padding: 5px 10px;
	border-radius: 30px;
	border: 1px solid var(--border);
}

.quantity-controls form {
	margin: 0;
}

.quantity-btn {
	width: 28px;
	height: 28px;
	border: none;
	border-radius: 50%;
	background: var(--burgundy);
	color: var(--white);
	font-size: 18px;
	font-weight: 700;
	cursor: pointer;
	display: flex;
	align-items: center;
	justify-content: center;
	transition: all 0.25s ease;
}

.quantity-btn:hover {
	background: var(--terracotta);
	transform: scale(1.12);
}

.quantity-number {
	min-width: 18px;
	text-align: center;
	color: var(--espresso);
	font-size: 15px;
	font-weight: 800;
}

.note:empty {
	display: none;
}

/* =========================================
   FOOTER (DEEP ESPRESSO)
========================================= */

.footer {
	padding: 60px 7% 24px;
	background: var(--espresso);
	color: var(--cream);
}

.footer-content {
	display: grid;
	grid-template-columns: 2fr 1fr 1fr;
	gap: 40px;
	max-width: 1320px;
	margin: 0 auto 40px;
}

.footer-logo {
	margin-bottom: 14px;
	font-size: 30px;
	font-weight: 900;
	color: var(--white);
}

.footer-logo span {
	color: var(--mustard);
}

.footer-about p {
	max-width: 400px;
	color: #c5c1b8;
	font-size: 14px;
	line-height: 1.75;
}

.footer-column h3 {
	margin-bottom: 16px;
	font-size: 16px;
	font-weight: 700;
	color: var(--mustard);
}

.footer-column a {
	display: block;
	margin-bottom: 11px;
	color: #c5c1b8;
	font-size: 14px;
	transition: color 0.3s ease, transform 0.3s ease;
}

.footer-column a:hover {
	color: var(--terracotta);
	transform: translateX(6px);
}

.footer-bottom {
	padding-top: 20px;
	border-top: 1px solid rgba(250, 247, 240, 0.12);
	color: var(--warm-grey);
	text-align: center;
	font-size: 13px;
}

/* =========================================
   KEYFRAME ANIMATIONS
========================================= */

@keyframes navSlideDown {
	from { opacity: 0; transform: translateY(-24px); }
	to { opacity: 1; transform: translateY(0); }
}

@keyframes fadeUp {
	from { opacity: 0; transform: translateY(28px); }
	to { opacity: 1; transform: translateY(0); }
}

@keyframes cardRise {
	from { opacity: 0; transform: translateY(34px) scale(0.97); }
	to { opacity: 1; transform: translateY(0) scale(1); }
}

@keyframes gradientFlow {
	0% { background-position: 0% 50%; }
	50% { background-position: 100% 50%; }
	100% { background-position: 0% 50%; }
}

@keyframes rotateSlow {
	from { transform: rotate(0deg); }
	to { transform: rotate(360deg); }
}

/* =========================================
   RESPONSIVE DESIGN
========================================= */

@media (max-width: 1000px) {
	.grid {
		grid-template-columns: repeat(2, minmax(0, 1fr));
	}
	.footer-content {
		grid-template-columns: 1fr 1fr;
	}
	.footer-about {
		grid-column: 1 / -1;
	}
}

@media (max-width: 680px) {
	.navbar {
		padding: 14px 4%;
		flex-wrap: wrap;
	}
	.navbar .logo {
		font-size: 24px;
	}
	.navbar .nav-links {
		order: 3;
		flex-basis: 100%;
		justify-content: center;
		padding-top: 10px;
		gap: 18px;
	}
	.navbar .nav-btn,
	.navbar .cart-btn {
		padding: 6px 10px;
		font-size: 11px;
	}
	.navbar .profile-btn {
		width: 34px;
		height: 34px;
	}
	.hero {
		padding: 50px 5%;
	}
	.content {
		padding: 36px 5% 55px;
	}
	.grid {
		grid-template-columns: 1fr;
		gap: 22px;
	}
}

@media (prefers-reduced-motion: reduce) {
	*, *::before, *::after {
		scroll-behavior: auto !important;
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
				src="images/banner/navbar/profilee.webp" alt="Profile">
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
    List<Menu> menuByRestaurantId =
        (List<Menu>) request.getAttribute("menuByRestaurantId");

    Cart cart = (Cart) session.getAttribute("cart");

    if (menuByRestaurantId != null && !menuByRestaurantId.isEmpty()) {

        for (Menu menu : menuByRestaurantId) {

            CartItem cartItem = null;

            if (cart != null) {
                cartItem = cart.getItems().get(menu.getMenuId());
            }

            int currentQuantity = (cartItem != null)
                    ? cartItem.getQuantity() : 0;
%>

			<article class="card">

				<div class="image-wrap">

					<img class="food-image"
						src="<%= request.getContextPath() %>/<%= menu.getImagePath() %>"
						alt="<%= menu.getItemName() %>"> <span class="category">
						<%= menu.getCategory() %>
					</span>

				</div>

				<div class="card-body">

					<div class="item-heading">

						<h3><%= menu.getItemName() %></h3>

						<span class="rating"> ★ <%= menu.getRatings() %>
						</span>

					</div>

					<p class="description">
						<%= menu.getDescription() %>
					</p>

					<hr>

					<div class="card-bottom">

						<span class="price"> ₹ <%= menu.getPrice() %>
						</span> <span class="availability"
							style="color:<%= menu.isAvailable() ? "#278653" : "#d94a3a" %>">

							<%= menu.isAvailable() ? "Available" : "Unavailable" %>

						</span>

						<div class="cart-quantity-section"
							data-menu-id="<%=menu.getMenuId()%>"
							data-restaurant-id="<%=menu.getRestaurantId()%>">

							<% if (!menu.isAvailable()) { %>

							<button type="button" class="button unavailable-btn" disabled>
								Unavailable</button>

							<% } else if (currentQuantity == 0) { %>

							<!-- ADDED TO CART -->
							<form action="<%=request.getContextPath()%>/callCartServlet"
								method="post">

								<input type="hidden" name="menuId" value="<%=menu.getMenuId()%>">

								<input type="hidden" name="restaurantId"
									value="<%=menu.getRestaurantId()%>"> <input
									type="hidden" name="quantity" value="1"> <input
									type="hidden" name="action" value="add"> <input
									type="hidden" name="redirectTo" value="menu">

								<button type="submit" class="button">Add To Cart</button>

							</form>

							<% } else { %>

							<!-- QUANTITY CONTROLS -->

							<div class="quantity-controls">

								<!-- DECREASE -->

								<form action="<%=request.getContextPath()%>/callCartServlet"
									method="post">

									<input type="hidden" name="menuId"
										value="<%=menu.getMenuId()%>"> <input type="hidden"
										name="restaurantId" value="<%=menu.getRestaurantId()%>">

									<input type="hidden" name="quantity"
										value="<%=currentQuantity - 1%>"> <input type="hidden"
										name="action" value="update"> <input type="hidden"
										name="redirectTo" value="menu">

									<button type="submit" class="quantity-btn">−</button>

								</form>

								<!-- CURRENT QUANTITY -->

								<span class="quantity-number"> <%=currentQuantity%>
								</span>

								<!-- INCREASE -->

								<form action="<%=request.getContextPath()%>/callCartServlet"
									method="post">

									<input type="hidden" name="menuId"
										value="<%=menu.getMenuId()%>"> <input type="hidden"
										name="restaurantId" value="<%=menu.getRestaurantId()%>">

									<input type="hidden" name="quantity"
										value="<%=currentQuantity + 1%>"> <input type="hidden"
										name="action" value="update"> <input type="hidden"
										name="redirectTo" value="menu">

									<button type="submit" class="quantity-btn">+</button>

								</form>

							</div>

							<% } %>

						</div>

					</div>

				</div>

			</article>

			<%
        } // End of for loop

    } else {
%>

			<h3>No menu items available for this restaurant.</h3>

			<%
    } // End of if-else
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