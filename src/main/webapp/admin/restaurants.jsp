<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.tap.module.AdminRestaurant"%>

<%
    List<AdminRestaurant> restaurants =
        (List<AdminRestaurant>) request.getAttribute("restaurants");

    String cp = request.getContextPath();
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>ZingBites | Restaurant Management</title>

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
	gap: 12px;
	margin-bottom: 20px;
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
.form-grid select {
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

.form-grid input:focus,
.form-grid select:focus {
	background: var(--surface);
	border-color: var(--primary);
	box-shadow: 0 0 0 3px rgba(255, 94, 58, 0.12);
}

.submit-btn {
	margin-top: 20px;
}

/* =========================================
   RESTAURANT TABLE & ACTION BUTTONS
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
	min-width: 920px;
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

tbody tr {
	transition: background 0.2s ease;
}

tbody tr:hover {
	background: #faf9fd;
}

.status-active {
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

.status-inactive {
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
	justify-content: center;
	gap: 6px;
	padding: 7px 12px;
	border: none;
	border-radius: 9px;
	font-size: 12px;
	font-weight: 700;
	cursor: pointer;
	transition: transform 0.2s ease, opacity 0.2s ease;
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
		url('https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?auto=format&fit=crop&w=1400&q=80(https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?auto=format&fit=crop&w=1400&q=80)')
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
		url('https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?auto=format&fit=crop&w=1400&q=80(https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?auto=format&fit=crop&w=1400&q=80)')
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
				<a href="<%=cp%>/adminRestaurants" class="nav-item active">
					<i class="fa-solid fa-store"></i> Manage Restaurants
				</a>
				<a href="<%=cp%>/adminMenu" class="nav-item">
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
						<i class="fa-solid fa-store"></i>
					</div>
					<h1>Restaurant Management</h1>
				</div>

				<a href="<%=cp%>/admin/adminProfile.jsp" class="admin-profile">
					<div class="admin-avatar">A</div>
					<span>Admin</span>
					
				</a>
			</header>

			<!-- PAGE BANNER -->
			<section class="page-banner">
				<div>
					<h2>All <span>Restaurants</span></h2>
					<p>Add, edit, or remove restaurants listed on ZingBites.</p>
				</div>

				<button class="add-btn"
					onclick="document.getElementById('addForm').scrollIntoView({behavior:'smooth'})">
					<i class="fa-solid fa-plus"></i> Add Restaurant
				</button>
			</section>

			<!-- STATUS ALERTS -->
			<%
				String success = request.getParameter("success");
				String error = request.getParameter("error");
			%>

			<% if ("added".equals(success)) { %>
			<div class="alert-success"><i class="fa-solid fa-circle-check"></i> Restaurant added successfully!</div>
			<% } else if ("updated".equals(success)) { %>
			<div class="alert-success"><i class="fa-solid fa-circle-check"></i> Restaurant updated successfully!</div>
			<% } else if ("deleted".equals(success)) { %>
			<div class="alert-success"><i class="fa-solid fa-circle-check"></i> Restaurant deleted successfully!</div>
			<% } %>

			<% if (error != null) { %>
			<div class="alert-error"><i class="fa-solid fa-circle-exclamation"></i> Action failed. Please check the server console.</div>
			<% } %>

			<!-- ADD RESTAURANT FORM -->
			<section class="content-box" id="addForm">

				<div class="section-heading">
					<i class="fa-solid fa-circle-plus"></i>
					<h3>Add New Restaurant</h3>
				</div>

				<form action="<%=cp%>/adminRestaurants" method="post">
					<input type="hidden" name="action" value="add">

					<div class="form-grid">
						<input type="text" name="name" placeholder="Restaurant Name" required>
						<input type="text" name="cusineType" placeholder="Cuisine Type" required>
						<input type="text" name="deliveryTime" placeholder="Delivery Time (e.g. 30 - 40 mins)" required>
						<input type="text" name="phone" placeholder="Phone Number" required>
						<input type="number" name="rating" placeholder="Rating (0 to 5)" min="0" max="5" step="0.01">
						<select name="isActive">
							<option value="1">Active</option>
							<option value="0">Inactive</option>
						</select>
						<input type="text" name="imagePath" placeholder="Restaurant Image Path">
						<input type="text" name="address" placeholder="Restaurant Address" required>
					</div>

					<button type="submit" class="submit-btn">
						<i class="fa-solid fa-floppy-disk"></i> Save Restaurant
					</button>
				</form>

			</section>

			<!-- RESTAURANT TABLE -->
			<section class="content-box">

				<div class="section-heading">
					<i class="fa-solid fa-list"></i>
					<h3>Restaurant Details</h3>
				</div>

				<div class="table-wrapper">
					<table>
						<thead>
							<tr>
								<th>ID</th>
								<th>Restaurant Name</th>
								<th>Cuisine</th>
								<th>Delivery Time</th>
								<th>Phone</th>
								<th>Rating</th>
								<th>Status</th>
								<th>Actions</th>
							</tr>
						</thead>

						<tbody>
							<%
							if (restaurants != null && !restaurants.isEmpty()) {
								for (AdminRestaurant restaurant : restaurants) {
							%>
							<tr>
								<td>#<%=restaurant.getRestaurantId()%></td>
								<td><strong><%=restaurant.getName()%></strong></td>
								<td><%=restaurant.getCusineType()%></td>
								<td><%=restaurant.getDeliveryTime()%></td>
								<td><%=restaurant.getPhone()%></td>
								<td><i class="fa-solid fa-star" style="color: #f59e0b;"></i> <%=restaurant.getRating()%></td>
								<td>
									<% if (restaurant.isActive()) { %>
										<span class="status-active"><i class="fa-solid fa-circle-check"></i> Active</span>
									<% } else { %>
										<span class="status-inactive"><i class="fa-solid fa-circle-xmark"></i> Inactive</span>
									<% } %>
								</td>
								<td>
									<div class="action-group">
										<!-- EDIT BUTTON -->
										<button type="button" class="action-btn edit-btn"
											data-id="<%=restaurant.getRestaurantId()%>"
											data-name="<%=restaurant.getName()%>"
											data-cuisine="<%=restaurant.getCusineType()%>"
											data-delivery="<%=restaurant.getDeliveryTime()%>"
											data-phone="<%=restaurant.getPhone()%>"
											data-rating="<%=restaurant.getRating()%>"
											data-active="<%=restaurant.isActive() ? "1" : "0"%>"
											data-image="<%=restaurant.getImagePath() != null ? restaurant.getImagePath() : ""%>"
											data-address="<%=restaurant.getAddress() != null ? restaurant.getAddress() : ""%>"
											onclick="openEditModal(this)">
											<i class="fa-solid fa-pen-to-square"></i> Edit
										</button>

										<!-- DELETE FORM -->
										<form action="<%=cp%>/adminRestaurants" method="post" style="display:inline;"
											onsubmit="return confirm('Are you sure you want to delete <%=restaurant.getName()%>?');">
											<input type="hidden" name="action" value="delete">
											<input type="hidden" name="restaurantId" value="<%=restaurant.getRestaurantId()%>">
											<button type="submit" class="action-btn delete-btn">
												<i class="fa-solid fa-trash"></i> Delete
											</button>
										</form>
									</div>
								</td>
							</tr>
							<%
								}
							} else {
							%>
							<tr>
								<td colspan="8">
									<div class="empty-state">
										<i class="fa-solid fa-store"></i>
										<p>No restaurants found.</p>
									</div>
								</td>
							</tr>
							<% } %>
						</tbody>
					</table>
				</div>

			</section>

		</main>

	</div>

	<!-- EDIT RESTAURANT MODAL -->
	<div class="modal-overlay" id="editModal">
		<div class="modal-card">
			<div class="modal-header">
				<h3><i class="fa-solid fa-pen-to-square" style="color: var(--primary); margin-right: 8px;"></i> Edit Restaurant</h3>
				<button type="button" class="close-modal" onclick="closeEditModal()">
					<i class="fa-solid fa-xmark"></i>
				</button>
			</div>

			<form action="<%=cp%>/adminRestaurants" method="post">
				<input type="hidden" name="action" value="update">
				<input type="hidden" name="restaurantId" id="editId">

				<div class="form-grid">
					<input type="text" name="name" id="editName" placeholder="Restaurant Name" required>
					<input type="text" name="cusineType" id="editCuisine" placeholder="Cuisine Type" required>
					<input type="text" name="deliveryTime" id="editDelivery" placeholder="Delivery Time" required>
					<input type="text" name="phone" id="editPhone" placeholder="Phone Number" required>
					<input type="number" name="rating" id="editRating" placeholder="Rating (0 to 5)" min="0" max="5" step="0.01">
					<select name="isActive" id="editActive">
						<option value="1">Active</option>
						<option value="0">Inactive</option>
					</select>
					<input type="text" name="imagePath" id="editImage" placeholder="Restaurant Image Path">
					<input type="text" name="address" id="editAddress" placeholder="Restaurant Address" required>
				</div>

				<div class="modal-actions">
					<button type="button" class="cancel-btn" onclick="closeEditModal()">Cancel</button>
					<button type="submit" class="submit-btn" style="margin-top: 0;">
						<i class="fa-solid fa-floppy-disk"></i> Update Restaurant
					</button>
				</div>
			</form>
		</div>
	</div>

	<script>
		function openEditModal(btn) {
			document.getElementById("editId").value = btn.dataset.id;
			document.getElementById("editName").value = btn.dataset.name;
			document.getElementById("editCuisine").value = btn.dataset.cuisine;
			document.getElementById("editDelivery").value = btn.dataset.delivery;
			document.getElementById("editPhone").value = btn.dataset.phone;
			document.getElementById("editRating").value = btn.dataset.rating;
			document.getElementById("editActive").value = btn.dataset.active;
			document.getElementById("editImage").value = btn.dataset.image;
			document.getElementById("editAddress").value = btn.dataset.address;
			document.getElementById("editModal").classList.add("show");
		}

		function closeEditModal() {
			document.getElementById("editModal").classList.remove("show");
		}

		// Close modal when clicking outside the card
		document.getElementById("editModal").addEventListener("click", function (e) {
			if (e.target === this) closeEditModal();
		});
	</script>

</body>
</html>