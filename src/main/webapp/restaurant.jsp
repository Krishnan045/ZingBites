<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>


<%@ page import="java.util.List"%>
<%@ page import="com.tap.module.Restaurant"%>


<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>ZingBites | Discover Restaurants</title>

<style>

/* =====================================
   ZINGBITES - PEACH & CORAL THEME
===================================== */

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Arial', Helvetica, sans-serif;
}

:root {
    --primary: #ff6848;
    --primary-dark: #e94e30;
    --secondary: #ff9a70;
    --peach: #ffcfad;
    --cream: #fff4e9;
    --background: #fff9f2;
    --white: #ffffff;
    --dark: #32170f;
    --text: #55382e;
    --muted: #987e72;
    --border: #f3dfd0;
    --shadow: 0 8px 25px rgba(100, 45, 20, 0.09);
}

html {
    scroll-behavior: smooth;
    scroll-padding-top: 100px;
}

body {
    background: var(--background);
    color: var(--dark);
    overflow-x: hidden;
}

a {
    color: inherit;
    text-decoration: none;
}

/* =====================================
   NAVBAR
===================================== */

.navbar {
    width: 100%;
    min-height: 76px;
    padding: 16px 7%;
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 25px;

    background: rgba(255, 249, 242, 0.96);
    backdrop-filter: blur(15px);

    box-shadow: 0 3px 20px rgba(70, 35, 20, 0.07);

    position: sticky;
    top: 0;
    z-index: 100;

    animation: navbarDrop 0.8s ease both;
}

.logo {
    font-size: 29px;
    font-weight: 800;
    color: var(--dark);
    white-space: nowrap;
    transition: transform 0.3s ease;
}

.logo span {
    color: var(--primary);
}

.logo:hover {
    transform: scale(1.04);
}

.nav-links {
    display: flex;
    align-items: center;
    gap: 28px;
}

.nav-links a {
    position: relative;
    font-size: 14px;
    font-weight: 700;
    color: var(--dark);
    transition: color 0.3s ease;
}

.nav-links a::after {
    content: "";
    position: absolute;
    left: 0;
    bottom: -7px;
    width: 0;
    height: 3px;
    border-radius: 10px;
    background: var(--primary);
    transition: width 0.3s ease;
}

.nav-links a:hover {
    color: var(--primary);
}

.nav-links a:hover::after {
    width: 100%;
}

.nav-actions {
    display: flex;
    align-items: center;
    gap: 10px;
}

.nav-btn {
    display: inline-block;
    padding: 10px 17px;
    border: 1px solid var(--primary);
    border-radius: 25px;

    color: var(--primary);
    font-size: 14px;
    font-weight: 700;

    transition: all 0.3s ease;
}

.nav-btn:hover {
    background: var(--primary);
    color: white;
    transform: translateY(-3px);
    box-shadow: 0 6px 15px rgba(255, 104, 72, 0.25);
}

.cart-btn {
    background: var(--primary);
    color: white;
}

.cart-btn:hover {
    background: var(--primary-dark);
    color: white;
}

.profile-btn {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    border: none;
    background: transparent;
    padding: 0;
    text-decoration: none;
}

.profile-btn img {
    width: 38px;
    height: 38px;
    border-radius: 50%;
    object-fit: cover;
    border: 2px solid var(--peach);
    transition: transform 0.3s ease;
}

.profile-btn:hover img {
    transform: scale(1.12);
}

/* =====================================
   HERO BANNER
===================================== */

.hero {
    min-height: 470px;
    padding: 75px 8%;

    display: flex;
    align-items: center;

    position: relative;
    overflow: hidden;

    background:
        linear-gradient(
            90deg,
            rgba(255, 194, 151, 0.96) 0%,
            rgba(255, 211, 179, 0.85) 45%,
            rgba(255, 226, 204, 0.20) 100%
        ),
        url("https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=1800")
        center/cover no-repeat;
}

/* Decorative light effect */

.hero::before {
    content: "";
    position: absolute;
    width: 380px;
    height: 380px;
    right: 5%;
    top: 10%;

    border-radius: 50%;
    background: rgba(255, 104, 72, 0.12);
    filter: blur(70px);

    animation: heroGlow 5s ease-in-out infinite alternate;
}

.hero-content {
    max-width: 650px;
    color: var(--dark);
    position: relative;
    z-index: 2;
}

.hero-tag {
    display: inline-block;
    color: var(--dark);
    background: rgba(255, 255, 255, 0.55);

    padding: 9px 16px;
    border-radius: 30px;

    font-size: 13px;
    font-weight: 800;
    letter-spacing: 2px;

    animation: slideUp 0.8s ease both;
}

.hero h1 {
    margin: 20px 0;
    font-size: clamp(36px, 5vw, 62px);
    line-height: 1.12;
    font-weight: 900;
    color: var(--dark);

    animation: slideUp 1s ease 0.15s both;
}

.hero h1 span {
    color: var(--primary-dark);
}

.hero p {
    max-width: 540px;
    margin-bottom: 27px;

    color: #55382e;
    font-size: 16px;
    line-height: 1.7;

    animation: slideUp 1s ease 0.3s both;
}

.hero-btn {
    display: inline-block;
    padding: 15px 27px;

    border-radius: 30px;
    background: linear-gradient(
        120deg,
        var(--primary),
        #ff8a55
    );

    color: white;
    font-weight: 700;

    box-shadow: 0 7px 18px rgba(233, 78, 48, 0.22);

    transition: all 0.35s ease;

    animation: slideUp 1s ease 0.45s both;
}

.hero-btn:hover {
    transform: translateY(-5px) scale(1.03);
    background: var(--primary-dark);
    box-shadow: 0 12px 25px rgba(233, 78, 48, 0.32);
}

/* =====================================
   SECTION HEADING
===================================== */

.section-heading {
    padding: 65px 7% 20px;
    text-align: center;
}

.section-heading span {
    display: inline-block;
    color: var(--primary);
    font-size: 12px;
    font-weight: 800;
    letter-spacing: 3px;
}

.section-heading h2 {
    margin-top: 12px;
    font-size: 36px;
    color: var(--dark);
    font-weight: 800;
}

.section-heading p {
    margin-top: 10px;
    color: var(--muted);
    font-size: 14px;
}

/* =====================================
   RESTAURANTS SECTION
===================================== */

.restaurants {
    padding: 15px 7% 75px;
    background: var(---background);
    background-color: #FFF8E7;
    
}

#restaurants {
    scroll-margin-top: 100px;
}

.restaurant-container {
    width: 92%;
    margin: 20px auto 70px;

    display: grid;
    grid-template-columns: repeat(3, minmax(0, 1fr));
    gap: 25px;

    align-items: start;
}

/* Restaurant cards */

.restaurant-card {
    min-width: 0;
    overflow: hidden;

    background: #FFFFF0;
    border: 1px solid var(--border);
    border-radius: 17px;

    box-shadow: var(--shadow);

    transition:
        transform 0.4s ease,
        box-shadow 0.4s ease;

    animation: cardAppear 0.8s ease both;
}

.restaurant-card:nth-child(2) {
    animation-delay: 0.1s;
}

.restaurant-card:nth-child(3) {
    animation-delay: 0.2s;
}

.restaurant-card:nth-child(4) {
    animation-delay: 0.3s;
}

.restaurant-card:nth-child(5) {
    animation-delay: 0.4s;
}

.restaurant-card:nth-child(6) {
    animation-delay: 0.5s;
}

.restaurant-card:hover {
    transform: translateY(-10px);
    box-shadow: 0 16px 35px rgba(100, 45, 20, 0.15);
    border-color: var(--secondary);
}

.restaurant-image {
    width: 100%;
    height: 205px;
    object-fit: cover;
    display: block;

    transition: transform 0.6s ease;
}

.restaurant-card:hover .restaurant-image {
    transform: scale(1.07);
}

.restaurant-info {
    padding: 19px;
}

.restaurant-info h3 {
    margin-bottom: 9px;
    font-size: 20px;
    color: var(--dark);
}

.restaurant-type {
    margin-bottom: 13px;
    color: var(--muted);
    font-size: 13px;
}

.restaurant-meta {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 12px;
    margin-bottom: 13px;

    font-size: 13px;
    font-weight: 600;
}

.rating {
    padding: 6px 10px;
    border-radius: 20px;

    background: green;
    color: #ffffff;
}

.restaurant-address {
    min-height: 18px;
    margin-bottom: 17px;

    color: var(--muted);
    font-size: 13px;
}

.restaurant-link {
    display: block;
    width: 100%;
    padding: 13px;

    border-radius: 25px;

    background: #fff0e8;
    color: var(--primary-dark);

    text-align: center;
    font-size: 14px;
    font-weight: 700;

    transition: all 0.3s ease;
}

.restaurant-link:hover {
    background: var(--primary);
    color: white;
    transform: translateY(-2px);
    box-shadow: 0 6px 15px rgba(255, 104, 72, 0.2);
}

/* =====================================
   OFFER BANNER
===================================== */

.offer-banner {
    margin: 10px 7% 70px;
    padding: 45px 5%;

    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 25px;

    border-radius: 20px;

    background: linear-gradient(
        120deg,
        #8e280f,
        #d94c26,
        #ff8052
    );

    color: white;

    position: relative;
    overflow: hidden;

    box-shadow: 0 12px 30px rgba(120, 40, 15, 0.15);
}

.offer-banner::before {
    content: "";
    position: absolute;
    width: 230px;
    height: 230px;
    right: 15%;
    top: -100px;

    border: 1px solid rgba(255, 255, 255, 0.2);
    border-radius: 50%;

    animation: rotateCircle 12s linear infinite;
}

.offer-banner h2 {
    margin: 10px 0;
    font-size: 30px;
}

.offer-banner p {
    line-height: 1.6;
}

.offer-btn {
    flex-shrink: 0;
    padding: 14px 25px;

    border-radius: 30px;
    background: white;
    color: var(--primary-dark);

    font-weight: 700;

    transition: all 0.3s ease;
}

.offer-btn:hover {
    background: var(--dark);
    color: white;
    transform: translateY(-5px);
}

/* =====================================
   FOOTER
===================================== */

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
    line-height: 1.7;
}

.footer-column h3 {
    margin-bottom: 15px;
    font-size: 16px;
}

.footer-column a {
    display: block;
    margin-bottom: 11px;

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

/* =====================================
   ANIMATIONS
===================================== */

@keyframes navbarDrop {
    from {
        opacity: 0;
        transform: translateY(-25px);
    }

    to {
        opacity: 1;
        transform: translateY(0);
    }
}

@keyframes slideUp {
    from {
        opacity: 0;
        transform: translateY(35px);
    }

    to {
        opacity: 1;
        transform: translateY(0);
    }
}

@keyframes cardAppear {
    from {
        opacity: 0;
        transform: translateY(30px);
    }

    to {
        opacity: 1;
        transform: translateY(0);
    }
}

@keyframes heroGlow {
    from {
        transform: scale(0.9);
        opacity: 0.5;
    }

    to {
        transform: scale(1.2);
        opacity: 1;
    }
}

@keyframes rotateCircle {
    from {
        transform: rotate(0deg);
    }

    to {
        transform: rotate(360deg);
    }
}

/* =====================================
   RESPONSIVE DESIGN
===================================== */

@media (max-width: 950px) {

    .navbar {
        flex-wrap: wrap;
    }

    .restaurant-container {
        grid-template-columns: repeat(2, minmax(0, 1fr));
    }

    .footer-content {
        grid-template-columns: 1fr 1fr;
    }

    .footer-about {
        grid-column: 1 / -1;
    }
}

@media (max-width: 620px) {

    .navbar {
        justify-content: center;
        padding: 16px 5%;
    }

    .nav-links {
        order: 3;
        width: 100%;
        justify-content: center;
        flex-wrap: wrap;
        gap: 17px;
    }

    .nav-actions {
        margin-left: auto;
        gap: 6px;
    }

    .nav-btn {
        padding: 8px 10px;
        font-size: 12px;
    }

    .logo {
        font-size: 24px;
    }

    .hero {
        min-height: 390px;
        padding: 55px 7%;
        background-position: center;
    }

    .hero h1 {
        font-size: 39px;
    }

    .hero p {
        font-size: 14px;
    }

    .section-heading {
        padding-top: 45px;
    }

    .section-heading h2 {
        font-size: 27px;
    }

    .restaurant-container {
        width: 100%;
        grid-template-columns: 1fr;
        gap: 20px;
    }

    .restaurant-image {
        height: 220px;
    }

    .offer-banner {
        flex-direction: column;
        align-items: flex-start;
        padding: 32px 25px;
    }

    .offer-banner h2 {
        font-size: 24px;
    }

    .footer-content {
        grid-template-columns: 1fr 1fr;
        gap: 25px 15px;
    }

    .footer-about {
        grid-column: 1 / -1;
    }
}

/* =====================================
   REDUCED MOTION ACCESSIBILITY
===================================== */

@media (prefers-reduced-motion: reduce) {

    *,
    *::before,
    *::after {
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
		<a href="<%=request.getContextPath()%>/RestaurantServlet#restaurants" class="logo"><span>Zing</span>Bites</a>

		<nav class="nav-links">
            <a href="<%=request.getContextPath()%>/RestaurantServlet">Home</a>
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

	<!-- HERO BANNER -->
	<section class="hero">
		<div class="hero-content">
			<span class="hero-tag">GOOD FOOD. GOOD MOOD.</span>
			<h1>
				Discover the Best Food <span>Near You!</span>
			</h1>
			<p>Find your favourite restaurants, explore delicious dishes and
				enjoy fresh food delivered straight to your doorstep.</p>
			<a href="#restaurants" class="hero-btn">Explore Restaurants</a>
		</div>
	</section>








	<!-- RESTAURANT LIST -->

	<section class="section-heading" id="restaurants">
		<span>OUR COLLECTION</span>
		<h2>Popular Restaurants</h2>
		<p>Choose a restaurant and explore its delicious menu.</p>
	</section>

	<section class="restaurants" id="restaurants">

		<div class="restaurant-container" >


			<%
			List<Restaurant> allRestaurant = (List<Restaurant>) request.getAttribute("allRestaurant");

			if (allRestaurant != null && !allRestaurant.isEmpty()) {

				for (Restaurant restaurant : allRestaurant) {
			%>

			<a href="MenuServlet?restaurantId=<%= restaurant.getRestaurantId() %>">

				<article class="restaurant-card">

					<img class="restaurant-image"
						src="<%=request.getContextPath()%>/<%=restaurant.getImagePath()%>"
						alt="<%=restaurant.getName()%>">

					<div class="restaurant-info">

						<h3><%=restaurant.getName()%></h3>

						<p class="restaurant-type">
							<%=restaurant.getCusineType()%>
						</p>

						<div class="restaurant-meta">
							<span class="rating"> ★ <%=restaurant.getRating()%>
							</span> <span>30 - 45 mins</span>
						</div>

						<p class="restaurant-address">
							<%=restaurant.getAddress()%>
						</p>



					</div>

				</article>
			</a>

			<%
			}

			} else {
			%>

			<h3>No restaurants available.</h3>

			<%
			}
			%>

		</div>

	</section>







	</section>



	<!-- OFFER BANNER -->
	<section class="offer-banner" id="offers">
		<div>
			<span>EXCLUSIVE OFFERS</span>
			<h2>Delicious Food, Amazing Deals!</h2>
			<p>Discover your favourite meals and enjoy great value on every
				order.</p>
		</div>
		<a href="#restaurants" class="offer-btn">Explore Restaurants</a>
	</section>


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

</body>
</html>
