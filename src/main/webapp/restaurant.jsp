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
   ANIMATED TRANSPARENT NAVBAR
========================================= */

header.navbar {
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 86px;
    padding: 0 7%;

    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 24px;

    background: linear-gradient(
        180deg,
        rgba(42, 14, 19, 0.82) 0%,
        rgba(42, 14, 19, 0.32) 65%,
        rgba(42, 14, 19, 0) 100%
    );
    z-index: 1000;
    animation: navSlideDown 0.7s cubic-bezier(0.22, 1, 0.36, 1) both;
}

/* LOGO: Zing (white) + Bites (mustard gold) */
.navbar .logo {
    flex-shrink: 0;
    white-space: nowrap;
    font-size: 30px;
    font-weight: 900;
    letter-spacing: -0.6px;
    color: var(--mustard);
    transition: transform 0.3s ease, text-shadow 0.3s ease;
}

.navbar .logo span {
    color: var(--white);
}

.navbar .logo:hover {
    transform: scale(1.06);
    text-shadow: 0 0 18px rgba(232, 180, 74, 0.55);
}

/* NAVIGATION LINKS */
.navbar .nav-links {
    display: flex;
    align-items: center;
    justify-content: center;
    gap: clamp(22px, 3vw, 44px);
    flex: 1;
}

.navbar .nav-links a {
    position: relative;
    color: var(--white);
    font-size: 14px;
    font-weight: 600;
    letter-spacing: 0.4px;
    white-space: nowrap;
    padding-bottom: 5px;
    transition: color 0.3s ease, transform 0.3s ease;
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

.navbar .nav-links a:hover {
    color: var(--mustard);
    transform: translateY(-2px);
}

.navbar .nav-links a:hover::after {
    width: 100%;
}

/* NAVIGATION ACTIONS */
.navbar .nav-actions {
    display: flex;
    align-items: center;
    gap: 10px;
    flex-shrink: 0;
}

.navbar .nav-btn,
.navbar .cart-btn {
    display: inline-flex;
    align-items: center;
    justify-content: center;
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

.navbar .nav-btn:hover,
.navbar .cart-btn:hover {
    background: var(--terracotta);
    border-color: var(--terracotta);
    color: var(--white);
    transform: translateY(-3px);
    box-shadow: 0 8px 20px rgba(217, 108, 69, 0.45);
}
.navbar .profile-btn {
    width: 40px;
    height: 40px;
    flex-shrink: 0;
    padding: 0;
    border: 1.5px solid rgba(255, 255, 255, 0.85);
    border-radius: 50%;
    overflow: hidden;
    background: rgba(255, 255, 255, 0.12);
    display: inline-flex;
    align-items: center;
    justify-content: center;
    text-decoration: none;
    transition: transform 0.3s ease, border-color 0.3s ease, box-shadow 0.3s ease, background 0.3s ease;
}

.navbar .profile-btn:hover {
    border-color: var(--mustard);
    background: rgba(255, 255, 255, 0.2);
    transform: scale(1.08);
    box-shadow: 0 0 14px rgba(232, 180, 74, 0.55);
}

.navbar .profile-btn img {
    width: 100%;
    height: 100%;
    object-fit: cover;
    border-radius: 50%;
    display: block;
}

.navbar .profile-fallback {
    width: 100%;
    height: 100%;
    align-items: center;
    justify-content: center;
    color: #ffffff;
    font-size: 16px;
}
/* =========================================
   SLIGHTLY TALLER NAVBAR
========================================= */

.navbar {
	min-height: 92px;
	padding: 16px 6%;
}

.navbar .logo {
	font-size: 31px;
}

.navbar .nav-links a {
	font-size: 15px;
}

.navbar .nav-btn,
.navbar .cart-btn {
	padding: 9px 18px;
	font-size: 13.5px;
}

/* =========================================
   HERO WITH EXPLORE BUTTON JUST ABOVE BOTTOM
========================================= */

.hero {
	min-height: calc(100vh - 92px);
	max-height: 760px;
	padding: 44px 6% 36px;
	display: flex;
	flex-direction: column;
	justify-content: flex-end;
	align-items: center;
	text-align: center;
	position: relative;
}

.hero-content {
	position: relative;
	z-index: 2;
	display: flex;
	flex-direction: column;
	align-items: center;
	max-width: 780px;
	margin-top: auto;
}

.hero-highlights {
	display: flex;
	flex-wrap: wrap;
	justify-content: center;
	gap: 10px;
	margin-top: 16px;
	margin-bottom: 22px;
}

.hero-highlights span {
	padding: 6px 14px;
	border-radius: 30px;
	font-size: 12px;
	font-weight: 700;
	color: #FAF7F0;
	background: rgba(41, 40, 32, 0.55);
	border: 1px solid rgba(232, 180, 74, 0.35);
	backdrop-filter: blur(6px);
}

.hero-btn {
	display: inline-flex;
	align-items: center;
	justify-content: center;
	padding: 13px 28px;
	border-radius: 40px;
	font-size: 14.5px;
	font-weight: 800;
	text-decoration: none;
	color: #FFFFFF;
	background: linear-gradient(135deg, #D96C45, #e58255);
	box-shadow: 0 12px 26px rgba(217, 108, 69, 0.38);
	transition: transform 0.25s ease, box-shadow 0.25s ease, background 0.25s ease;
}

.hero-btn:hover {
	background: linear-gradient(135deg, #6E1E2B, #872636);
	transform: translateY(-3px);
	box-shadow: 0 16px 32px rgba(110, 30, 43, 0.42);
}


/* =========================================
   CINEMATIC VIDEO HERO SECTION
========================================= */

.hero {
    position: relative;
    width: 100%;
    height: 700px;
    min-height: 560px;
    display: flex;
    justify-content: center;
    align-items: center;
    padding: 80px 8% 60px;
    overflow: hidden;
    text-align: center;
}

.hero-video {
    position: absolute;
    inset: 0;
    width: 100%;
    height: 100%;
    object-fit: cover;
    object-position: center;
    z-index: 0;
    transform: scale(1.03);
    animation: subtleZoom 18s ease-in-out infinite alternate;
}

.hero::after {
    content: "";
    position: absolute;
    inset: 0;
    background: linear-gradient(
        180deg,
        rgba(46, 15, 21, 0.48) 0%,
        rgba(41, 40, 32, 0.54) 52%,
        rgba(46, 15, 21, 0.88) 100%
    );
    z-index: 1;
    pointer-events: none;
}

.hero-content {
    position: relative;
    z-index: 3;
    width: 100%;
    max-width: 860px;
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    padding-top: 40px;
}

.hero-title {
    font-size: clamp(50px, 7.5vw, 98px);
    font-weight: 900;
    color: var(--white);
    letter-spacing: 1px;
    line-height: 1.05;
    letter-spacing: -1px;
    margin-bottom: 16px;
    text-shadow: 0 10px 30px rgba(0, 0, 0, 0.45);
    animation: fadeUp 0.8s cubic-bezier(0.22, 1, 0.36, 1) 0.15s both;
}

.hero-title span {
    background: linear-gradient(135deg, var(--mustard), var(--terracotta));
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
}

.hero-slogan {
    font-size: clamp(18px, 2.4vw, 26px);
    font-weight: 600;
    color: rgba(250, 247, 240, 0.92);
    margin-bottom: 20px;
    letter-spacing: 0.4px;
    animation: fadeUp 0.8s cubic-bezier(0.22, 1, 0.36, 1) 0.35s both;
}

.hero-btn {
    position: relative;
    display: inline-block;
    padding: 15px 36px;
    font-size: 16px;
    font-weight: 700;
    color: var(--white);
    background: linear-gradient(135deg, var(--terracotta), #e58255);
    border-radius: 50px;
    letter-spacing: 0.4px;
    overflow: hidden;
    box-shadow: 0 10px 28px rgba(217, 108, 69, 0.45);
    animation: fadeUp 0.8s cubic-bezier(0.22, 1, 0.36, 1) 0.55s both,
               btnPulse 2.6s ease-in-out 1.4s infinite;
    transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.hero-btn::before {
    content: "";
    position: absolute;
    top: 0;
    left: -100%;
    width: 70%;
    height: 100%;
    background: linear-gradient(
        120deg,
        transparent,
        rgba(255, 255, 255, 0.35),
        transparent
    );
    transition: left 0.6s ease;
}

.hero-btn:hover {
    transform: translateY(-4px) scale(1.03);
    box-shadow: 0 16px 36px rgba(217, 108, 69, 0.6);
}

.hero-btn:hover::before {
    left: 130%;
}

/* =========================================
   SECTION HEADING
========================================= */

.section-heading {
    padding: 72px 7% 24px;
    text-align: center;
    background: var(--cream);
}

#restaurants {
    scroll-margin-top: 80px;
}

.section-heading span {
    display: inline-block;
    padding: 6px 16px;
    border-radius: 30px;
    background: rgba(110, 30, 43, 0.10);
    color: var(--burgundy);
    font-size: 12px;
    font-weight: 800;
    letter-spacing: 2.5px;
}

.section-heading h2 {
    margin-top: 14px;
    font-size: clamp(28px, 3.5vw, 40px);
    color: var(--espresso);
    font-weight: 900;
    letter-spacing: -0.5px;
}

.section-heading p {
    margin-top: 10px;
    color: var(--warm-grey);
    font-size: 15px;
}

/* =========================================
   RESTAURANTS GRID & ANIMATED CARDS
========================================= */

.restaurants {
    padding: 20px 7% 85px;
    background: var(--cream);
}

.restaurant-container {
    width: 100%;
    max-width: 1320px;
    margin: 0 auto;
    display: grid;
    grid-template-columns: repeat(3, minmax(0, 1fr));
    gap: 28px;
    align-items: stretch;
}

.restaurant-container > a {
    display: flex;
    animation: cardRise 0.7s cubic-bezier(0.22, 1, 0.36, 1) both;
}

.restaurant-container > a:nth-child(2) { animation-delay: 0.08s; }
.restaurant-container > a:nth-child(3) { animation-delay: 0.16s; }
.restaurant-container > a:nth-child(4) { animation-delay: 0.24s; }
.restaurant-container > a:nth-child(5) { animation-delay: 0.32s; }
.restaurant-container > a:nth-child(6) { animation-delay: 0.40s; }

.restaurant-card {
    width: 100%;
    min-width: 0;
    display: flex;
    flex-direction: column;
    overflow: hidden;
    background: var(--white);
    border: 1px solid var(--border);
    border-radius: 20px;
    box-shadow: var(--shadow-sm);
    position: relative;
    transition: transform 0.38s cubic-bezier(0.22, 1, 0.36, 1),
                box-shadow 0.38s ease,
                border-color 0.38s ease;
}

.restaurant-card::after {
    content: "";
    position: absolute;
    bottom: 0;
    left: 0;
    width: 0;
    height: 4px;
    background: linear-gradient(90deg, var(--burgundy), var(--mustard), var(--terracotta));
    transition: width 0.4s ease;
}

.restaurant-card:hover {
    transform: translateY(-10px);
    box-shadow: var(--shadow-lg);
    border-color: rgba(110, 30, 43, 0.35);
}

.restaurant-card:hover::after {
    width: 100%;
}

.restaurant-image {
    width: 100%;
    height: 220px;
    object-fit: cover;
    display: block;
    transition: transform 0.65s cubic-bezier(0.22, 1, 0.36, 1), filter 0.4s ease;
}

.restaurant-card:hover .restaurant-image {
    transform: scale(1.08);
    filter: brightness(1.03);
}

.restaurant-info {
    padding: 20px 22px 24px;
    display: flex;
    flex-direction: column;
    flex: 1;
}

.restaurant-info h3 {
    margin-bottom: 6px;
    font-size: 20px;
    font-weight: 800;
    color: var(--espresso);
    transition: color 0.3s ease;
}

.restaurant-card:hover .restaurant-info h3 {
    color: var(--burgundy);
}

.restaurant-type {
    margin-bottom: 14px;
    color: var(--warm-grey);
    font-size: 13px;
    font-weight: 500;
}

.restaurant-meta {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 12px;
    margin-bottom: 14px;
    padding-bottom: 14px;
    border-bottom: 1px dashed var(--border);
    font-size: 13px;
    font-weight: 700;
    color: var(--espresso);
}

.rating {
    padding: 5px 11px;
    border-radius: 20px;
    background: #1f8b4c;
    color: #ffffff;
    font-size: 12px;
    font-weight: 800;
    box-shadow: 0 4px 12px rgba(31, 139, 76, 0.25);
    transition: transform 0.3s ease;
}

.restaurant-card:hover .rating {
    transform: scale(1.08);
}

.restaurant-address {
    margin-top: auto;
    color: var(--warm-grey);
    font-size: 13px;
    line-height: 1.5;
}

/* =========================================
   ANIMATED OFFER BANNER (DEEP BURGUNDY)
========================================= */

.offer-banner {
    max-width: 1320px;
    margin: 20px auto 80px;
    width: 86%;
    padding: 48px 5%;
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 28px;
    border-radius: 24px;
    background: linear-gradient(125deg, #4D131D, #6E1E2B, #912B3B, #6E1E2B);
    background-size: 250% 250%;
    color: var(--cream);
    position: relative;
    overflow: hidden;
    box-shadow: 0 18px 40px rgba(110, 30, 43, 0.28);
    animation: gradientFlow 10s ease infinite;
}

.offer-banner::before,
.offer-banner::after {
    content: "";
    position: absolute;
    border-radius: 50%;
    border: 1.5px solid rgba(232, 180, 74, 0.25);
    pointer-events: none;
}

.offer-banner::before {
    width: 240px;
    height: 240px;
    right: 12%;
    top: -110px;
    animation: rotateSlow 16s linear infinite;
}

.offer-banner::after {
    width: 160px;
    height: 160px;
    left: -50px;
    bottom: -70px;
    animation: rotateSlow 12s linear infinite reverse;
}

.offer-banner span {
    display: inline-block;
    padding: 5px 14px;
    border-radius: 20px;
    background: rgba(232, 180, 74, 0.18);
    color: var(--mustard);
    font-size: 11px;
    font-weight: 800;
    letter-spacing: 2px;
}

.offer-banner h2 {
    margin: 12px 0 8px;
    font-size: clamp(24px, 3vw, 34px);
    font-weight: 900;
    color: var(--white);
}

.offer-banner p {
    color: rgba(250, 247, 240, 0.85);
    line-height: 1.6;
    font-size: 15px;
}

.offer-btn {
    flex-shrink: 0;
    padding: 15px 30px;
    border-radius: 40px;
    background: var(--mustard);
    color: var(--espresso);
    font-size: 15px;
    font-weight: 800;
    z-index: 2;
    box-shadow: 0 10px 24px rgba(0, 0, 0, 0.2);
    transition: all 0.3s ease;
}

.offer-btn:hover {
    background: var(--terracotta);
    color: var(--white);
    transform: translateY(-4px) scale(1.03);
    box-shadow: 0 14px 28px rgba(0, 0, 0, 0.3);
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
    from { opacity: 0; transform: translateY(-28px); }
    to { opacity: 1; transform: translateY(0); }
}

@keyframes fadeUp {
    from { opacity: 0; transform: translateY(32px); }
    to { opacity: 1; transform: translateY(0); }
}

@keyframes cardRise {
    from { opacity: 0; transform: translateY(36px) scale(0.97); }
    to { opacity: 1; transform: translateY(0) scale(1); }
}

@keyframes subtleZoom {
    from { transform: scale(1.02); }
    to { transform: scale(1.10); }
}

@keyframes btnPulse {
    0%, 100% { box-shadow: 0 10px 28px rgba(217, 108, 69, 0.45); }
    50% { box-shadow: 0 10px 38px rgba(217, 108, 69, 0.78); }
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

@media (max-width: 980px) {
    header.navbar {
        padding: 0 4%;
        gap: 14px;
    }

    .navbar .logo { font-size: 24px; }
    .navbar .nav-links { gap: 18px; }
    .navbar .nav-btn,
    .navbar .cart-btn { padding: 7px 12px; font-size: 12px; }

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

@media (max-width: 680px) {
    header.navbar {
        height: auto;
        padding: 14px 4%;
        flex-wrap: wrap;
        background: rgba(42, 14, 19, 0.94);
    }

    .navbar .nav-links {
        order: 3;
        flex-basis: 100%;
        padding-top: 10px;
        gap: 20px;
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
        height: 540px;
        min-height: 460px;
        padding: 70px 6% 40px;
    }

    .restaurant-container {
        grid-template-columns: 1fr;
        gap: 22px;
    }

    .offer-banner {
        width: 90%;
        flex-direction: column;
        align-items: flex-start;
        padding: 34px 26px;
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
			</a>  <a href="#footer">Contact</a>
		</nav>

		<div class="nav-actions">
			<a href="login.html" class="nav-btn">Login</a> <a href="signUp.html"
				class="nav-btn">SignUp</a> <a href="cart.jsp"
				class="nav-btn cart-btn">Cart &#128722;</a>
				 <a href="profile.jsp" class="profile-btn" aria-label="Profile">
				<img src="images/banner/navbar/profilee.webp"alt="Profile"
				onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">
				<span class="profile-fallback" style="display: none;"> <i
					class="fa-solid fa-user"></i>
			</span>
			</a>
		</div>
	</header>
	

	<!-- HERO BANNER -->
	<section class="hero">

		<video class="hero-video" autoplay muted loop playsinline>
		   <source src="<%=request.getContextPath()%>/videos/Home-Merged.mp4"
				type="video/mp4">
		</video>

		<div class="hero-content">

    <h1 class="hero-title">
        Zing <span>Bites</span>
    </h1>	

    <h2 class="hero-slogan">
        Delicious Moments, Delivered to Your Door!
    </h2>
    <div class="hero-highlights">
	<span>🔥 Fresh Kitchen Picks</span>
	<span>⚡ Fast Delivery</span>
	<span>⭐ Top-Rated Spots</span>
</div>
    
    <br><br><br><br><br><br>

    <a href="#restaurants" class="hero-btn">
        Explore Restaurants
    </a>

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

</body>
</html>
