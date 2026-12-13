<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.tap.module.Menu"%>
<%@ page import="com.tap.module.AdminRestaurant"%>

<%
List<Menu> menuList = (List<Menu>) request.getAttribute("menuList");
List<AdminRestaurant> restaurants = (List<AdminRestaurant>) request.getAttribute("restaurants");
String cp = request.getContextPath();
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>ZingBites | Menu Management</title>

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
   DARK SIDEBAR & BRAND LOGO
========================================= */

.sidebar {
	width: 268px;
	min-width: 268px;
	background: linear-gradient(180deg, #1b1926 0%, #111017 100%);
	display: flex;
	flex-direction: column;
	padding: 26px 16px;
	position: sticky;
	top: 0;
	height: 100vh;
	border-right: 1px solid rgba(255, 255, 255, 0.06);
	box-shadow: 6px 0 30px rgba(0, 0, 0, 0.14);
	z-index: 100;
}

.logo {
	display: flex;
	align-items: center;
	gap: 14px;
	padding: 16px 14px;
	margin-bottom: 32px;
	border-radius: 16px;
	background: rgba(255, 255, 255, 0.04);
	border: 1px solid rgba(255, 255, 255, 0.07);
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
	color: #6b677e;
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
	color: #b4b0c7;
	font-size: 14px;
	font-weight: 600;
	border-radius: 12px;
	transition: all 0.25s ease;
}

.sidebar a.nav-item i {
	width: 20px;
	text-align: center;
	font-size: 17px;
	color: #827d99;
	transition: color 0.25s ease;
}

.sidebar a.nav-item:hover {
	background: rgba(255, 255, 255, 0.06);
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
	border-top: 1px solid rgba(255, 255, 255, 0.08);
}

.sidebar-bottom a.nav-item {
	color: #ff8c7a;
}

.sidebar-bottom a.nav-item i {
	color: #ff6b57;
}

.sidebar-bottom a.nav-item:hover {
	background: rgba(255, 94, 58, 0.16);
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
	cursor: pointer;
	transition: 0.25s;
}

.menu-icon:hover {
	background: var(--primary);
	color: #ffffff;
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
   PAGE BANNER
========================================= */

.page-banner {
	background: linear-gradient(125deg, #1b1926 0%, #2c2128 55%, #5c271d 100%);
	color: #ffffff;
	border-radius: var(--radius);
	padding: 24px 28px;
	margin-bottom: 24px;
	display: flex;
	justify-content: space-between;
	align-items: center;
	gap: 20px;
	position: relative;
	overflow: hidden;
	box-shadow: var(--shadow-md);
}

.page-banner::after {
	content: "";
	position: absolute;
	right: -40px;
	top: -60px;
	width: 220px;
	height: 220px;
	border-radius: 50%;
	background: radial-gradient(circle, rgba(255, 94, 58, 0.35), transparent 70%);
	pointer-events: none;
}

.page-banner h2 {
	font-size: 22px;
	font-weight: 800;
	margin-bottom: 5px;
}

.page-banner h2 span {
	color: var(--gold);
}

.page-banner p {
	font-size: 14px;
	color: rgba(255, 255, 255, 0.78);
}

.add-btn, .submit-btn {
	background: linear-gradient(135deg, #ff5e3a, #ff8152);
	color: #ffffff;
	border: none;
	padding: 12px 22px;
	border-radius: 12px;
	font-size: 13px;
	font-weight: 700;
	cursor: pointer;
	display: inline-flex;
	align-items: center;
	gap: 8px;
	box-shadow: 0 8px 18px rgba(255, 94, 58, 0.32);
	transition: all 0.25s ease;
	z-index: 2;
}

.add-btn:hover, .submit-btn:hover {
	transform: translateY(-3px);
	box-shadow: 0 12px 24px rgba(255, 94, 58, 0.45);
}

/* =========================================
   ALERTS
========================================= */

.alert-success, .alert-error {
	display: flex;
	align-items: center;
	gap: 10px;
	padding: 14px 18px;
	border-radius: 12px;
	font-size: 14px;
	font-weight: 600;
	margin-bottom: 20px;
}

.alert-success {
	background: #ecfdf5;
	color: #047857;
	border: 1px solid #a7f3d0;
}

.alert-error {
	background: #fef2f2;
	color: #dc2626;
	border: 1px solid #fecaca;
}

/* =========================================
   CONTENT BOX & FORM
========================================= */

.content-box {
	background: var(--surface);
	border: 1px solid var(--border);
	border-radius: var(--radius);
	padding: 24px;
	margin-bottom: 24px;
	box-shadow: var(--shadow-sm);
}

.section-heading {
	display: flex;
	align-items: center;
	justify-content: space-between;
	gap: 12px;
	margin-bottom: 20px;
}

.section-heading-left {
	display: flex;
	align-items: center;
	gap: 12px;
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

.form-grid {
	display: grid;
	grid-template-columns: repeat(2, minmax(0, 1fr));
	gap: 16px;
}

.form-grid input,
.form-grid select,
.form-grid textarea {
	width: 100%;
	padding: 13px 15px;
	border: 1px solid var(--border);
	background: var(--bg-main);
	border-radius: 11px;
	font-size: 13px;
	color: var(--dark);
	outline: none;
	transition: 0.25s;
}

.form-grid textarea {
	min-height: 92px;
	resize: vertical;
	grid-column: 1 / -1;
}

.form-grid input:focus,
.form-grid select:focus,
.form-grid textarea:focus {
	background: var(--surface);
	border-color: var(--primary);
	box-shadow: 0 0 0 3px rgba(255, 94, 58, 0.12);
}

.submit-btn {
	margin-top: 20px;
}

/* =========================================
   FILTER BAR & RESTAURANT CHIPS
========================================= */

.filter-section {
	margin-bottom: 20px;
	padding: 18px 22px;
	background: var(--surface);
	border: 1px solid var(--border);
	border-radius: var(--radius);
	box-shadow: var(--shadow-sm);
}

.filter-top {
	display: flex;
	align-items: center;
	justify-content: space-between;
	flex-wrap: wrap;
	gap: 14px;
	margin-bottom: 14px;
}

.filter-left {
	display: flex;
	align-items: center;
	gap: 12px;
	flex-wrap: wrap;
}

.filter-icon {
	width: 38px;
	height: 38px;
	display: inline-flex;
	align-items: center;
	justify-content: center;
	background: var(--primary-soft);
	color: var(--primary);
	border-radius: 10px;
	font-size: 16px;
}

.filter-section select {
	padding: 11px 14px;
	border: 1px solid var(--border);
	border-radius: 10px;
	outline: none;
	min-width: 230px;
	background: var(--bg-main);
	color: var(--dark);
	font-size: 13px;
}

.filter-section select:focus {
	border-color: var(--primary);
	background: var(--surface);
}

.filter-btn {
	padding: 11px 18px;
	background: linear-gradient(135deg, #ff5e3a, #ff7e50);
	color: #ffffff;
	border: none;
	border-radius: 10px;
	cursor: pointer;
	font-size: 13px;
	font-weight: 700;
	transition: 0.25s;
}

.filter-btn:hover {
	transform: translateY(-2px);
	box-shadow: 0 6px 14px rgba(255, 94, 58, 0.3);
}

.all-menu-btn {
	padding: 11px 18px;
	background: #1d1b26;
	color: #ffffff;
	border: none;
	border-radius: 10px;
	cursor: pointer;
	font-size: 13px;
	font-weight: 700;
	transition: 0.25s;
}

.all-menu-btn:hover {
	background: var(--primary);
	transform: translateY(-2px);
}

.reset-btn {
	border: none;
	cursor: pointer;
	color: var(--primary);
	background: var(--primary-soft);
	padding: 10px 14px;
	border-radius: 10px;
	font-size: 13px;
	font-weight: 700;
	transition: 0.25s;
}

.reset-btn:hover {
	background: var(--primary);
	color: #ffffff;
}

.restaurant-chips {
	display: flex;
	flex-wrap: wrap;
	gap: 8px;
	padding-top: 12px;
	border-top: 1px solid var(--border);
}

.rest-chip {
	padding: 8px 14px;
	border-radius: 20px;
	border: 1px solid var(--border);
	background: var(--bg-main);
	color: var(--dark);
	font-size: 12px;
	font-weight: 600;
	cursor: pointer;
	transition: all 0.2s ease;
}

.rest-chip:hover,
.rest-chip.active {
	background: var(--primary);
	border-color: var(--primary);
	color: #ffffff;
}

/* =========================================
   MENU TABLE & ACTIONS
========================================= */

.table-wrapper {
	width: 100%;
	overflow-x: auto;
	border-radius: 12px;
	border: 1px solid var(--border);
}

table {
	width: 100%;
	border-collapse: collapse;
	min-width: 960px;
	background: var(--surface);
}

th {
	background: #f8f7fc;
	color: var(--text);
	padding: 14px 16px;
	font-size: 12px;
	font-weight: 700;
	text-transform: uppercase;
	letter-spacing: 0.6px;
	text-align: left;
	border-bottom: 1px solid var(--border);
	white-space: nowrap;
}

td {
	padding: 15px 16px;
	border-bottom: 1px solid #f2f1f7;
	font-size: 13px;
	color: var(--dark);
}

tbody tr:hover {
	background: #faf9fd;
}

.item-name {
	font-weight: 700;
	color: var(--dark);
}

.category-pill {
	display: inline-block;
	padding: 4px 10px;
	border-radius: 8px;
	background: var(--bg-main);
	border: 1px solid var(--border);
	font-size: 12px;
	font-weight: 600;
	color: var(--text);
}

.status-available {
	display: inline-flex;
	align-items: center;
	gap: 6px;
	padding: 6px 12px;
	background: #d1fae5;
	color: #047857;
	border-radius: 20px;
	font-size: 12px;
	font-weight: 700;
}

.status-unavailable {
	display: inline-flex;
	align-items: center;
	gap: 6px;
	padding: 6px 12px;
	background: #fee2e2;
	color: #dc2626;
	border-radius: 20px;
	font-size: 12px;
	font-weight: 700;
}

.action-group {
	display: flex;
	align-items: center;
	gap: 8px;
}

.action-btn {
	display: inline-flex;
	align-items: center;
	gap: 6px;
	padding: 7px 12px;
	border: none;
	border-radius: 9px;
	font-size: 12px;
	font-weight: 700;
	cursor: pointer;
	transition: transform 0.2s ease;
}

.action-btn:hover {
	transform: translateY(-2px);
}

.edit-btn {
	background: #fef3c7;
	color: #b45309;
}

.delete-btn {
	background: #fee2e2;
	color: #dc2626;
}

.empty-state {
	padding: 36px 20px;
	text-align: center;
	color: var(--text);
	font-size: 14px;
	background: var(--bg-main);
	border: 1px dashed #d6d3e3;
	border-radius: 14px;
}

.empty-state i {
	font-size: 32px;
	color: var(--primary);
	display: block;
	margin-bottom: 10px;
}

/* =========================================
   EDIT MODAL
========================================= */

.modal-overlay {
	position: fixed;
	inset: 0;
	background: rgba(15, 14, 22, 0.65);
	backdrop-filter: blur(4px);
	display: none;
	align-items: center;
	justify-content: center;
	padding: 20px;
	z-index: 2000;
}

.modal-overlay.show {
	display: flex;
}

.modal-card {
	width: 100%;
	max-width: 680px;
	background: var(--surface);
	border-radius: var(--radius);
	padding: 26px;
	box-shadow: 0 24px 60px rgba(0, 0, 0, 0.25);
	animation: fadeUp 0.25s ease-out;
}

.modal-header {
	display: flex;
	justify-content: space-between;
	align-items: center;
	margin-bottom: 20px;
	padding-bottom: 14px;
	border-bottom: 1px solid var(--border);
}

.modal-header h3 {
	font-size: 19px;
	font-weight: 800;
}

.close-modal {
	width: 34px;
	height: 34px;
	border-radius: 10px;
	border: none;
	background: var(--bg-main);
	color: var(--text);
	font-size: 16px;
	cursor: pointer;
}

.close-modal:hover {
	background: #fee2e2;
	color: #dc2626;
}

.modal-actions {
	display: flex;
	justify-content: flex-end;
	gap: 10px;
	margin-top: 20px;
}

.cancel-btn {
	padding: 12px 20px;
	border-radius: 12px;
	border: 1px solid var(--border);
	background: var(--bg-main);
	color: var(--text);
	font-size: 13px;
	font-weight: 700;
	cursor: pointer;
}


.sidebar {
	width: 268px;
	min-width: 268px;
	/* Food image background + warm dark overlay for readability */
	background:
		linear-gradient(180deg, rgba(35, 18, 12, 0.78) 0%, rgba(28, 14, 10, 0.88) 100%),
		url('https://images.unsplash.com/photo-1504674900247-0877df9cc836?auto=format&fit=crop&w=1400&q=80(https://images.unsplash.com/photo-1504674900247-0877df9cc836?auto=format&fit=crop&w=1400&q=80')
		center / cover no-repeat;
	display: flex;
	flex-direction: column;
	padding: 26px 16px;
	position: sticky;
	top: 0;
	height: 100vh;
	border-right: 1px solid rgba(255, 255, 255, 0.12);
	box-shadow: 6px 0 30px rgba(0, 0, 0, 0.18);
	z-index: 100;
}

/* Frosted glass effect on the logo box so it stands out over the food image */
.logo {
	background: rgba(255, 255, 255, 0.1);
	backdrop-filter: blur(8px);
	-webkit-backdrop-filter: blur(8px);
	border: 1px solid rgba(255, 255, 255, 0.18);
}

/* Lighter link color for better contrast over the image */
.sidebar a.nav-item {
	color: rgba(255, 255, 255, 0.88);
}

.sidebar a.nav-item i {
	color: #f5b971;
}

.nav-label {
	color: rgba(255, 255, 255, 0.65);
}

.page-banner,
.welcome-banner {
	background:
		linear-gradient(120deg, rgba(40, 18, 12, 0.82) 0%, rgba(92, 39, 29, 0.72) 100%),
		url('https://images.unsplash.com/photo-1504674900247-0877df9cc836?auto=format&fit=crop&w=1400&q=80(https://images.unsplash.com/photo-1504674900247-0877df9cc836?auto=format&fit=crop&w=1400&q=80')
		center / cover no-repeat;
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
	.page-banner {
		flex-direction: column;
		align-items: flex-start;
	}
}

@media (max-width: 600px) {
	.form-grid,
	.sidebar-menu { grid-template-columns: 1fr; }
	.filter-section select { width: 100%; min-width: 0; }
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
				<a href="<%=cp%>/adminMenu" class="nav-item active">
					<i class="fa-solid fa-utensils"></i> Manage Menu
				</a>
				<a href="<%=cp%>/adminOrders" class="nav-item">
					<i class="fa-solid fa-cart-shopping"></i> View Orders
				</a>
				<a href="<%=cp%>/admin/adminProfile.jsp" class="nav-item">
					<i class="fa-solid fa-user-gear"></i> Admin Profile
				</a>
			</nav>

			

		</aside>

		<!-- MAIN CONTENT -->
		<main class="main-content">

			<!-- TOP HEADER -->
			<header class="top-header">
				<div class="header-left">
					<div class="menu-icon">
						<i class="fa-solid fa-utensils"></i>
					</div>
					<h1>Menu Management</h1>
				</div>

				<a href="<%=cp%>/admin/adminProfile.jsp" class="admin-profile">
					<div class="admin-avatar">A</div>
					<span>Admin</span>
				</a>
			</header>

			<!-- PAGE BANNER -->
			<section class="page-banner">
				<div>
					<h2>Menu <span>Management</span></h2>
					<p>Click a restaurant to view its menu, or click Show All Menu.</p>
				</div>

				<button class="add-btn"
					onclick="document.getElementById('addForm').scrollIntoView({behavior:'smooth'})">
					<i class="fa-solid fa-plus"></i> Add Menu Item
				</button>
			</section>

			<!-- ALERTS -->
			<%
				String success = request.getParameter("success");
				String error = request.getParameter("error");
			%>

			<% if ("added".equals(success)) { %>
			<div class="alert-success"><i class="fa-solid fa-circle-check"></i> Menu item added successfully!</div>
			<% } else if ("updated".equals(success)) { %>
			<div class="alert-success"><i class="fa-solid fa-circle-check"></i> Menu item updated successfully!</div>
			<% } else if ("deleted".equals(success)) { %>
			<div class="alert-success"><i class="fa-solid fa-circle-check"></i> Menu item deleted successfully!</div>
			<% } %>

			<% if (error != null) { %>
			<div class="alert-error"><i class="fa-solid fa-circle-exclamation"></i> Action failed. Check the server console.</div>
			<% } %>

			<!-- ADD MENU FORM -->
			<section class="content-box" id="addForm">

				<div class="section-heading">
					<div class="section-heading-left">
						<i class="fa-solid fa-circle-plus"></i>
						<h3>Add New Menu Item</h3>
					</div>
				</div>

				<form action="<%=cp%>/adminMenu" method="post">
					<input type="hidden" name="action" value="add">

					<div class="form-grid">
						<select name="restaurantId" required>
							<option value="">Select Restaurant</option>
							<%
							if (restaurants != null) {
								for (AdminRestaurant restaurant : restaurants) {
							%>
							<option value="<%=restaurant.getRestaurantId()%>"><%=restaurant.getName()%></option>
							<%
								}
							}
							%>
						</select>

						<input type="text" name="itemName" placeholder="Food Item Name" required>
						<input type="number" name="price" placeholder="Price (₹)" min="0.01" step="0.01" required>

						<select name="category" required>
							<option value="">Select Category</option>
							<option value="Starter">Starter</option>
							<option value="Main Course">Main Course</option>
							<option value="Biryani">Biryani</option>
							<option value="Pizza">Pizza</option>
							<option value="Burger">Burger</option>
							<option value="Dessert">Dessert</option>
							<option value="Beverage">Beverage</option>
							<option value="Other">Other</option>
						</select>

						<input type="number" name="ratings" placeholder="Rating (0 to 5)" min="0" max="5" step="0.1" value="0">

						<select name="isAvailable">
							<option value="1">Available</option>
							<option value="0">Unavailable</option>
						</select>

						<input type="text" name="imagePath" placeholder="Food Image Path">
						<textarea name="description" placeholder="Food Description" required></textarea>
					</div>

					<button type="submit" class="submit-btn">
						<i class="fa-solid fa-floppy-disk"></i> Save Menu Item
					</button>
				</form>

			</section>

			<!-- RESTAURANT-WISE FILTER (NO PAGE REFRESH) -->
			<section class="filter-section">
				<div class="filter-top">
					<div class="filter-left">
						<div class="filter-icon">
							<i class="fa-solid fa-filter"></i>
						</div>

						<select id="restaurantFilter">
							<option value="">-- Select Restaurant --</option>
							<%
							if (restaurants != null) {
								for (AdminRestaurant restaurant : restaurants) {
							%>
							<option value="<%=restaurant.getRestaurantId()%>"><%=restaurant.getName()%></option>
							<%
								}
							}
							%>
						</select>

						<button type="button" class="filter-btn" onclick="applyDropdownFilter()">
							<i class="fa-solid fa-magnifying-glass"></i> Filter
						</button>

						<button type="button" class="all-menu-btn" onclick="showAllMenu()">
							<i class="fa-solid fa-utensils"></i> Show All Menu
						</button>
					</div>

					<button type="button" class="reset-btn" onclick="hideMenu()">
						<i class="fa-solid fa-rotate-left"></i> Reset
					</button>
				</div>

				<!-- QUICK CLICKABLE RESTAURANT CHIPS -->
				
			</section>

			<!-- MENU TABLE SECTION -->
			<section class="content-box">

				<div class="section-heading">
					<div class="section-heading-left">
						<i class="fa-solid fa-list"></i>
						<h3 id="menuTableTitle">Menu Item Details</h3>
					</div>
				</div>

				<!-- INITIAL PROMPT (SHOWN BEFORE USER CLICKS A RESTAURANT OR SHOW ALL) -->
				<div class="empty-state" id="initialPrompt">
					<i class="fa-solid fa-hand-pointer"></i>
					<p>Select a restaurant above or click <strong>Show All Menu</strong> to view menu items.</p>
				</div>

				<!-- NO MATCHING ITEMS MESSAGE -->
				<div class="empty-state" id="noItemsMsg" style="display: none;">
					<i class="fa-solid fa-utensils"></i>
					<p>No menu items found for this restaurant.</p>
				</div>

				<!-- MENU TABLE (HIDDEN INITIALLY) -->
				<div class="table-wrapper" id="menuTableWrapper" style="display: none;">
					<table>
						<thead>
							<tr>
								<th>ID</th>
								<th>Restaurant ID</th>
								<th>Item Name</th>
								<th>Category</th>
								<th>Price</th>
								<th>Rating</th>
								<th>Availability</th>
								<th>Actions</th>
							</tr>
						</thead>

						<tbody id="menuTableBody">
							<%
							if (menuList != null && !menuList.isEmpty()) {
								for (Menu menu : menuList) {
							%>
							<tr class="menu-row" data-restaurant-id="<%=menu.getRestaurantId()%>">
								<td>#<%=menu.getMenuId()%></td>
								<td><%=menu.getRestaurantId()%></td>
								<td class="item-name"><%=menu.getItemName()%></td>
								<td><span class="category-pill"><%=menu.getCategory()%></span></td>
								<td><strong>₹<%=menu.getPrice()%></strong></td>
								<td><i class="fa-solid fa-star" style="color: #f59e0b;"></i> <%=menu.getRatings()%></td>
								<td>
									<% if (menu.isAvailable()) { %>
										<span class="status-available"><i class="fa-solid fa-circle-check"></i> Available</span>
									<% } else { %>
										<span class="status-unavailable"><i class="fa-solid fa-circle-xmark"></i> Unavailable</span>
									<% } %>
								</td>
								<td>
									<div class="action-group">
										<button type="button" class="action-btn edit-btn"
											data-id="<%=menu.getMenuId()%>"
											data-restaurant="<%=menu.getRestaurantId()%>"
											data-name="<%=menu.getItemName()%>"
											data-category="<%=menu.getCategory()%>"
											data-price="<%=menu.getPrice()%>"
											data-ratings="<%=menu.getRatings()%>"
											data-available="<%=menu.isAvailable() ? "1" : "0"%>"
											data-image="<%=menu.getImagePath() != null ? menu.getImagePath() : ""%>"
											data-description="<%=menu.getDescription() != null ? menu.getDescription() : ""%>"
											onclick="openEditModal(this)">
											<i class="fa-solid fa-pen-to-square"></i> Edit
										</button>

										<form action="<%=cp%>/adminMenu" method="post" style="display:inline;"
											onsubmit="return confirm('Delete <%=menu.getItemName()%>?');">
											<input type="hidden" name="action" value="delete">
											<input type="hidden" name="menuId" value="<%=menu.getMenuId()%>">
											<button type="submit" class="action-btn delete-btn">
												<i class="fa-solid fa-trash"></i> Delete
											</button>
										</form>
									</div>
								</td>
							</tr>
							<%
								}
							}
							%>
						</tbody>
					</table>
				</div>

			</section>

		</main>

	</div>

	<!-- EDIT MENU ITEM MODAL -->
	<div class="modal-overlay" id="editModal">
		<div class="modal-card">
			<div class="modal-header">
				<h3><i class="fa-solid fa-pen-to-square" style="color: var(--primary); margin-right: 8px;"></i> Edit Menu Item</h3>
				<button type="button" class="close-modal" onclick="closeEditModal()">
					<i class="fa-solid fa-xmark"></i>
				</button>
			</div>

			<form action="<%=cp%>/adminMenu" method="post">
				<input type="hidden" name="action" value="update">
				<input type="hidden" name="menuId" id="editMenuId">

				<div class="form-grid">
					<select name="restaurantId" id="editRestaurantId" required>
						<option value="">Select Restaurant</option>
						<%
						if (restaurants != null) {
							for (AdminRestaurant restaurant : restaurants) {
						%>
						<option value="<%=restaurant.getRestaurantId()%>"><%=restaurant.getName()%></option>
						<%
							}
						}
						%>
					</select>

					<input type="text" name="itemName" id="editItemName" placeholder="Food Item Name" required>
					<input type="number" name="price" id="editPrice" placeholder="Price (₹)" min="0.01" step="0.01" required>

					<select name="category" id="editCategory" required>
						<option value="Starter">Starter</option>
						<option value="Main Course">Main Course</option>
						<option value="Biryani">Biryani</option>
						<option value="Pizza">Pizza</option>
						<option value="Burger">Burger</option>
						<option value="Dessert">Dessert</option>
						<option value="Beverage">Beverage</option>
						<option value="Other">Other</option>
					</select>

					<input type="number" name="ratings" id="editRatings" placeholder="Rating (0 to 5)" min="0" max="5" step="0.1">

					<select name="isAvailable" id="editAvailable">
						<option value="1">Available</option>
						<option value="0">Unavailable</option>
					</select>

					<input type="text" name="imagePath" id="editImagePath" placeholder="Food Image Path">
					<textarea name="description" id="editDescription" placeholder="Food Description" required></textarea>
				</div>

				<div class="modal-actions">
					<button type="button" class="cancel-btn" onclick="closeEditModal()">Cancel</button>
					<button type="submit" class="submit-btn" style="margin-top: 0;">
						<i class="fa-solid fa-floppy-disk"></i> Update Menu Item
					</button>
				</div>
			</form>
		</div>
	</div>

	<script>
		const rows = document.querySelectorAll(".menu-row");
		const tableWrapper = document.getElementById("menuTableWrapper");
		const initialPrompt = document.getElementById("initialPrompt");
		const noItemsMsg = document.getElementById("noItemsMsg");
		const titleEl = document.getElementById("menuTableTitle");
		const dropdown = document.getElementById("restaurantFilter");
		const chips = document.querySelectorAll(".rest-chip");

		function setActiveChip(restId) {
			chips.forEach(chip => {
				chip.classList.toggle("active", chip.dataset.restId === String(restId));
			});
		}

		function filterByRestaurant(restId, restName) {
			if (!restId) {
				hideMenu();
				return;
			}

			dropdown.value = restId;
			setActiveChip(restId);

			let visibleCount = 0;
			rows.forEach(row => {
				if (row.dataset.restaurantId === String(restId)) {
					row.style.display = "";
					visibleCount++;
				} else {
					row.style.display = "none";
				}
			});

			initialPrompt.style.display = "none";
			titleEl.textContent = restName ? ("Menu Items - " + restName) : "Menu Item Details";

			if (visibleCount > 0) {
				tableWrapper.style.display = "block";
				noItemsMsg.style.display = "none";
			} else {
				tableWrapper.style.display = "none";
				noItemsMsg.style.display = "block";
			}
		}

		function applyDropdownFilter() {
			const restId = dropdown.value;
			const restName = dropdown.options[dropdown.selectedIndex].text;
			if (!restId) {
				hideMenu();
				return;
			}
			filterByRestaurant(restId, restName);
		}

		function showAllMenu() {
			dropdown.value = "";
			setActiveChip("");
			initialPrompt.style.display = "none";
			titleEl.textContent = "All Menu Items (" + rows.length + ")";

			if (rows.length > 0) {
				rows.forEach(row => row.style.display = "");
				tableWrapper.style.display = "block";
				noItemsMsg.style.display = "none";
			} else {
				tableWrapper.style.display = "none";
				noItemsMsg.style.display = "block";
			}
		}

		function hideMenu() {
			dropdown.value = "";
			setActiveChip("");
			tableWrapper.style.display = "none";
			noItemsMsg.style.display = "none";
			initialPrompt.style.display = "block";
			titleEl.textContent = "Menu Item Details";
		}

		function openEditModal(btn) {
			document.getElementById("editMenuId").value = btn.dataset.id;
			document.getElementById("editRestaurantId").value = btn.dataset.restaurant;
			document.getElementById("editItemName").value = btn.dataset.name;
			document.getElementById("editCategory").value = btn.dataset.category;
			document.getElementById("editPrice").value = btn.dataset.price;
			document.getElementById("editRatings").value = btn.dataset.ratings;
			document.getElementById("editAvailable").value = btn.dataset.available;
			document.getElementById("editImagePath").value = btn.dataset.image;
			document.getElementById("editDescription").value = btn.dataset.description;
			document.getElementById("editModal").classList.add("show");
		}

		function closeEditModal() {
			document.getElementById("editModal").classList.remove("show");
		}

		document.getElementById("editModal").addEventListener("click", function (e) {
			if (e.target === this) closeEditModal();
		});
	</script>

</body>
</html>