<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="com.tap.module.AdminProfile"%>
<%@ page import="java.text.SimpleDateFormat"%>
<%
String cp = request.getContextPath();
AdminProfile admin = (AdminProfile) request.getAttribute("admin");
String errorMessage = (String) request.getAttribute("errorMessage");

// If adminProfile.jsp was opened directly, redirect to the servlet to load data
if (admin == null && errorMessage == null) {
    response.sendRedirect(cp + "/adminProfile");
    return;
}

SimpleDateFormat dateFormat = new SimpleDateFormat("dd MMM yyyy, hh:mm a");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>ZingBites | Admin Profile</title>

<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css">

<style>
/* =========================================
   RESET & VARIABLES
========================================= */

* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
	font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
}

:root {
	--primary: #ff5e3a;
	--primary-dark: #e04322;
	--primary-soft: rgba(255, 94, 58, 0.12);
	--gold: #f5b971;
	--bg-main: #f4f5fa;
	--surface: #ffffff;
	--dark: #1d1b26;
	--text: #6e6b7b;
	--border: #e8e6f0;
	--shadow-sm: 0 4px 16px rgba(18, 16, 28, 0.04);
	--shadow-md: 0 14px 32px rgba(18, 16, 28, 0.09);
	--radius: 18px;
}

body {
	background: var(--bg-main);
	color: var(--dark);
	overflow-x: hidden;
}

.container {
	display: flex;
	min-height: 100vh;
}

/* =========================================
   FOOD-THEMED SIDEBAR & BRAND LOGO
========================================= */

.sidebar {
	width: 268px;
	min-width: 268px;
	background:
		linear-gradient(180deg, rgba(28, 15, 10, 0.78) 0%, rgba(20, 10, 8, 0.90) 100%),
		url('https://images.unsplash.com/photo-1585937421612-70a008356fbe?auto=format&fit=crop&w=800&q=80')
		center / cover no-repeat;
	display: flex;
	flex-direction: column;
	padding: 26px 16px;
	position: sticky;
	top: 0;
	height: 100vh;
	border-right: 1px solid rgba(255, 255, 255, 0.10);
	box-shadow: 6px 0 30px rgba(0, 0, 0, 0.18);
	z-index: 100;
}

.logo {
	display: flex;
	align-items: center;
	gap: 14px;
	padding: 16px 14px;
	margin-bottom: 32px;
	border-radius: 16px;
	background: rgba(255, 255, 255, 0.10);
	backdrop-filter: blur(8px);
	-webkit-backdrop-filter: blur(8px);
	border: 1px solid rgba(255, 255, 255, 0.18);
	text-decoration: none;
}

.logo-badge {
	width: 48px;
	height: 48px;
	min-width: 48px;
	display: flex;
	align-items: center;
	justify-content: center;
	border-radius: 14px;
	background: linear-gradient(135deg, #ff5e3a, #ff9966);
	color: #ffffff;
	font-size: 22px;
	box-shadow: 0 8px 20px rgba(255, 94, 58, 0.4);
	transition: transform 0.3s ease;
}

.logo:hover .logo-badge {
	transform: rotate(-8deg) scale(1.06);
}

.logo-text h2 {
	font-size: 22px;
	font-weight: 800;
	color: #ffffff;
	letter-spacing: -0.3px;
	line-height: 1.1;
}

.logo-text h2 span {
	color: var(--primary);
}

.logo-text p {
	font-size: 11px;
	font-weight: 600;
	letter-spacing: 1.4px;
	text-transform: uppercase;
	color: var(--gold);
	margin-top: 4px;
}

.nav-label {
	font-size: 11px;
	font-weight: 700;
	letter-spacing: 1.5px;
	text-transform: uppercase;
	color: rgba(255, 255, 255, 0.62);
	padding: 0 14px;
	margin-bottom: 10px;
}

.sidebar-menu {
	display: flex;
	flex-direction: column;
	gap: 6px;
}

.sidebar a.nav-item {
	display: flex;
	align-items: center;
	gap: 14px;
	padding: 13px 16px;
	text-decoration: none;
	color: rgba(255, 255, 255, 0.86);
	font-size: 14px;
	font-weight: 600;
	border-radius: 12px;
	transition: all 0.25s ease;
}

.sidebar a.nav-item i {
	width: 20px;
	text-align: center;
	font-size: 17px;
	color: var(--gold);
	transition: color 0.25s ease;
}

.sidebar a.nav-item:hover {
	background: rgba(255, 255, 255, 0.12);
	color: #ffffff;
	transform: translateX(4px);
}

.sidebar a.nav-item:hover i {
	color: var(--primary);
}

.sidebar a.nav-item.active {
	background: linear-gradient(135deg, #ff5e3a, #ff8152);
	color: #ffffff;
	box-shadow: 0 8px 20px rgba(255, 94, 58, 0.35);
}

.sidebar a.nav-item.active i {
	color: #ffffff;
}

.sidebar-bottom {
	margin-top: auto;
	padding-top: 16px;
	border-top: 1px solid rgba(255, 255, 255, 0.12);
}

.sidebar-bottom a.nav-item {
	color: #ff9c8a;
}

.sidebar-bottom a.nav-item i {
	color: #ff7a66;
}

.sidebar-bottom a.nav-item:hover {
	background: rgba(255, 94, 58, 0.18);
	color: #ffffff;
}

/* =========================================
   MAIN CONTENT & TOP BAR
========================================= */

.main-content {
	flex: 1;
	min-width: 0;
	padding: 24px 32px 42px;
	animation: fadeUp 0.45s ease-out;
}

@keyframes fadeUp {
	from { opacity: 0; transform: translateY(12px); }
	to { opacity: 1; transform: translateY(0); }
}

.top-header {
	background: var(--surface);
	border: 1px solid var(--border);
	border-radius: var(--radius);
	padding: 14px 24px;
	display: flex;
	justify-content: space-between;
	align-items: center;
	gap: 16px;
	margin-bottom: 24px;
	box-shadow: var(--shadow-sm);
}

.header-left {
	display: flex;
	align-items: center;
	gap: 16px;
}

.menu-icon {
	width: 40px;
	height: 40px;
	display: inline-flex;
	align-items: center;
	justify-content: center;
	font-size: 17px;
	color: var(--primary);
	background: var(--primary-soft);
	border-radius: 11px;
}

.header-left h1 {
	font-size: 20px;
	font-weight: 800;
}

.admin-profile {
	display: flex;
	align-items: center;
	gap: 10px;
	padding: 6px 14px 6px 8px;
	background: var(--bg-main);
	border: 1px solid var(--border);
	border-radius: 30px;
	text-decoration: none;
	color: var(--dark);
	transition: 0.25s;
}

.admin-profile:hover {
	border-color: var(--primary);
}

.admin-avatar {
	width: 32px;
	height: 32px;
	border-radius: 50%;
	background: linear-gradient(135deg, #ff5e3a, #ff9966);
	color: #ffffff;
	display: flex;
	align-items: center;
	justify-content: center;
	font-size: 14px;
	font-weight: 700;
}

.admin-profile span {
	font-size: 13px;
	font-weight: 700;
}

/* =========================================
   PROFILE CARD & BANNER
========================================= */

.profile-container {
	max-width: 960px;
}

.error-message {
	display: flex;
	align-items: center;
	gap: 10px;
	background: #fef2f2;
	color: #dc2626;
	border: 1px solid #fecaca;
	padding: 16px 20px;
	border-radius: 14px;
	font-size: 14px;
	font-weight: 600;
	margin-bottom: 20px;
}

.profile-card {
	background: var(--surface);
	border: 1px solid var(--border);
	border-radius: var(--radius);
	overflow: hidden;
	box-shadow: var(--shadow-md);
}

.profile-banner {
	background:
		linear-gradient(120deg, rgba(25, 14, 10, 0.82) 0%, rgba(92, 39, 29, 0.72) 100%),
		url('https://images.unsplash.com/photo-1556910103-1c02745aae4d?auto=format&fit=crop&w=1400&q=80')
		center / cover no-repeat;
	padding: 36px 32px;
	display: flex;
	align-items: center;
	gap: 24px;
	color: #ffffff;
}

.profile-avatar {
	width: 92px;
	height: 92px;
	min-width: 92px;
	border-radius: 50%;
	background: linear-gradient(135deg, #ff5e3a, #ff9966);
	display: flex;
	justify-content: center;
	align-items: center;
	font-size: 42px;
	color: #ffffff;
	border: 4px solid rgba(255, 255, 255, 0.35);
	box-shadow: 0 10px 24px rgba(0, 0, 0, 0.25);
}

.profile-banner h2 {
	font-size: 26px;
	font-weight: 800;
	margin-bottom: 5px;
}

.profile-banner p {
	color: rgba(255, 255, 255, 0.82);
	font-size: 14px;
}

.role-badge {
	display: inline-flex;
	align-items: center;
	gap: 6px;
	background: rgba(255, 255, 255, 0.15);
	backdrop-filter: blur(6px);
	border: 1px solid rgba(255, 255, 255, 0.25);
	color: var(--gold);
	padding: 6px 14px;
	border-radius: 20px;
	font-size: 12px;
	font-weight: 700;
	margin-top: 12px;
	text-transform: uppercase;
	letter-spacing: 0.6px;
}

/* =========================================
   PERSONAL DETAILS GRID
========================================= */

.profile-details {
	padding: 28px 32px;
}

.section-heading {
	display: flex;
	align-items: center;
	gap: 12px;
	margin-bottom: 22px;
}

.section-heading i {
	width: 38px;
	height: 38px;
	display: inline-flex;
	align-items: center;
	justify-content: center;
	background: var(--primary-soft);
	color: var(--primary);
	border-radius: 10px;
	font-size: 17px;
}

.section-heading h3 {
	font-size: 18px;
	font-weight: 700;
}

.details-grid {
	display: grid;
	grid-template-columns: repeat(2, minmax(0, 1fr));
	gap: 18px;
}

.detail-item {
	padding: 16px 18px;
	background: var(--bg-main);
	border: 1px solid var(--border);
	border-radius: 12px;
	transition: border-color 0.25s ease;
}

.detail-item:hover {
	border-color: var(--primary);
}

.detail-item label {
	display: block;
	font-size: 11px;
	text-transform: uppercase;
	letter-spacing: 0.8px;
	color: var(--text);
	font-weight: 700;
	margin-bottom: 6px;
}

.detail-item p {
	font-size: 15px;
	font-weight: 700;
	color: var(--dark);
	overflow-wrap: anywhere;
}

/* =========================================
   PROFILE FOOTER
========================================= */

.profile-footer {
	padding: 18px 32px;
	border-top: 1px solid var(--border);
	background: #faf9fd;
	display: flex;
	justify-content: flex-end;
}

.edit-btn {
	background: linear-gradient(135deg, #ff5e3a, #ff8152);
	color: #ffffff;
	border: none;
	padding: 12px 22px;
	border-radius: 11px;
	font-size: 13px;
	font-weight: 700;
	display: inline-flex;
	align-items: center;
	gap: 8px;
}

/* =========================================
   RESPONSIVE DESIGN
========================================= */

@media (max-width: 850px) {
	.container { flex-direction: column; }
	.sidebar {
		width: 100%;
		min-width: 100%;
		height: auto;
		position: relative;
	}
	.sidebar-menu {
		display: grid;
		grid-template-columns: repeat(2, 1fr);
	}
	.main-content { padding: 18px; }
}

@media (max-width: 600px) {
	.sidebar-menu,
	.details-grid { grid-template-columns: 1fr; }
	.profile-banner {
		flex-direction: column;
		text-align: center;
		padding: 28px 20px;
	}
	.profile-details,
	.profile-footer { padding: 20px; }
}
</style>
</head>

<body>

	<div class="container">

		<!-- SIDEBAR -->
		<aside class="sidebar">

			<a href="<%=cp%>/adminDashboard" class="logo">
				<div class="logo-badge">
					<i class="fa-solid fa-fire-flame-curved"></i>
				</div>
				<div class="logo-text">
					<h2>Zing<span>Bites</span></h2>
					<p>Admin Panel</p>
				</div>
			</a>

			<div class="nav-label">Main Menu</div>

			<nav class="sidebar-menu">
				<a href="<%=cp%>/adminDashboard" class="nav-item">
					<i class="fa-solid fa-house"></i> Dashboard
				</a>
				<a href="<%=cp%>/adminRestaurants" class="nav-item">
					<i class="fa-solid fa-store"></i> Manage Restaurants
				</a>
				<a href="<%=cp%>/adminMenu" class="nav-item">
					<i class="fa-solid fa-utensils"></i> Manage Menu
				</a>
				<a href="<%=cp%>/adminOrders" class="nav-item">
					<i class="fa-solid fa-cart-shopping"></i> View Orders
				</a>
				
				<a href="<%=cp%>/adminProfile" class="nav-item"> <i
					class="fa-solid fa-user-gear"></i> Admin Profile
				</a>
			</nav>

			

		</aside>

		<!-- MAIN CONTENT -->
		<main class="main-content">

			<!-- TOP HEADER -->
			<header class="top-header">
				<div class="header-left">
					<div class="menu-icon">
						<i class="fa-solid fa-user-gear"></i>
					</div>
					<h1>Admin Profile</h1>
				</div>

				<a href="<%=cp%>/adminProfile" class="admin-profile">
					<div class="admin-avatar">A</div>
					<span>Admin</span>
				</a>
			</header>
			
			
			
			

			<div class="profile-container">
			
			 

				<% if (errorMessage != null) { %>
				<div class="error-message">
					<i class="fa-solid fa-circle-exclamation"></i>
					<%=errorMessage%>
				</div>
				<% } else if (admin != null) { %>

				<div class="profile-card">

					<div class="profile-banner">
						<div class="profile-avatar">
							<i class="fa-solid fa-user"></i>
						</div>

						<div>
							<h2><%=admin.getName()%></h2>
							<p><%=admin.getEmail()%></p>
							<span class="role-badge">
								<i class="fa-solid fa-shield-halved"></i> <%=admin.getRole()%>
							</span>
						</div>
					</div>

					<div class="profile-details">

						<div class="section-heading">
							<i class="fa-solid fa-id-card"></i>
							<h3>Personal Information</h3>
						</div>

						<div class="details-grid">

							<div class="detail-item">
								<label>Admin ID</label>
								<p>#<%=admin.getId()%></p>
							</div>

							<div class="detail-item">
								<label>Full Name</label>
								<p><%=admin.getName()%></p>
							</div>

							<div class="detail-item">
								<label>Email Address</label>
								<p><%=admin.getEmail()%></p>
							</div>

							<div class="detail-item">
								<label>Phone Number</label>
								<p><%=admin.getPhone() != null ? admin.getPhone() : "Not provided"%></p>
							</div>

							<div class="detail-item">
								<label>Address</label>
								<p><%=admin.getAddress() != null ? admin.getAddress() : "Not provided"%></p>
							</div>

							<div class="detail-item">
								<label>Account Role</label>
								<p><%=admin.getRole()%></p>
							</div>

							<div class="detail-item">
								<label>Account Created</label>
								<p><%=admin.getCreatedDate() != null ? dateFormat.format(admin.getCreatedDate()) : "Not available"%></p>
							</div>

							<div class="detail-item">
								<label>Last Login</label>
								<p><%=admin.getLastLoginDate() != null ? dateFormat.format(admin.getLastLoginDate()) : "Not available"%></p>
							</div>

						</div>

					</div>

					<div class="profile-footer">
						<button type="button" class="edit-btn" disabled
							title="Profile editing will be enabled after login implementation"
							style="opacity: 0.6; cursor: not-allowed;">
							<i class="fa-solid fa-pen-to-square"></i> Edit Profile
						</button>
					</div>

				</div>

				<% } %>

			</div>

		</main>

	</div>

</body>
</html>