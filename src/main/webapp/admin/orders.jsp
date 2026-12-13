<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="java.text.SimpleDateFormat"%>
<%@ page import="com.tap.module.AdminOrder"%>

<%
List<AdminOrder> orderList =
    (List<AdminOrder>) request.getAttribute("orderList");

String cp = request.getContextPath();

String search = (String) request.getAttribute("search");
String dateFilter = (String) request.getAttribute("dateFilter");

if (dateFilter == null) {
    dateFilter = "all";
}

SimpleDateFormat dateFormat =
    new SimpleDateFormat("dd-MM-yyyy hh:mm a");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>ZingBites | Order Management</title>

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
   ORDERS PAGE BANNER
========================================= */

.page-banner {
	background:
		linear-gradient(120deg, rgba(25, 14, 10, 0.80) 0%, rgba(92, 39, 29, 0.70) 100%),
		url('https://images.unsplash.com/photo-1526367790999-0150786686a2?auto=format&fit=crop&w=1400&q=80')
		center / cover no-repeat;
	color: #ffffff;
	border-radius: var(--radius);
	padding: 26px 30px;
	margin-bottom: 24px;
	display: flex;
	justify-content: space-between;
	align-items: center;
	gap: 20px;
	box-shadow: var(--shadow-md);
}

.page-banner h2 {
	font-size: 23px;
	font-weight: 800;
	margin-bottom: 5px;
}

.page-banner h2 span {
	color: var(--gold);
}

.page-banner p {
	font-size: 14px;
	color: rgba(255, 255, 255, 0.82);
}

.order-count-badge {
	padding: 10px 18px;
	border-radius: 12px;
	background: rgba(255, 255, 255, 0.14);
	backdrop-filter: blur(6px);
	border: 1px solid rgba(255, 255, 255, 0.22);
	font-size: 13px;
	font-weight: 700;
	white-space: nowrap;
}

/* =========================================
   FILTER SECTION
========================================= */

.filter-section {
	display: flex;
	align-items: center;
	justify-content: space-between;
	gap: 14px;
	flex-wrap: wrap;
	margin-bottom: 22px;
	padding: 16px 20px;
	background: var(--surface);
	border: 1px solid var(--border);
	border-radius: var(--radius);
	box-shadow: var(--shadow-sm);
}

.filter-form {
	display: flex;
	align-items: center;
	gap: 12px;
	flex-wrap: wrap;
	flex: 1;
}

.search-box {
	position: relative;
	flex: 1;
	min-width: 240px;
	max-width: 380px;
}

.search-box i {
	position: absolute;
	left: 14px;
	top: 50%;
	transform: translateY(-50%);
	color: var(--text);
	font-size: 13px;
}

.filter-form input,
.filter-form select {
	padding: 11px 14px;
	border: 1px solid var(--border);
	border-radius: 10px;
	outline: none;
	background: var(--bg-main);
	color: var(--dark);
	font-size: 13px;
	transition: 0.25s;
}

.search-box input {
	width: 100%;
	padding-left: 38px;
}

.filter-form input:focus,
.filter-form select:focus {
	background: var(--surface);
	border-color: var(--primary);
	box-shadow: 0 0 0 3px rgba(255, 94, 58, 0.12);
}

.filter-form button {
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

.filter-form button:hover {
	transform: translateY(-2px);
	box-shadow: 0 6px 14px rgba(255, 94, 58, 0.3);
}

.reset-link {
	text-decoration: none;
	color: var(--primary);
	background: var(--primary-soft);
	padding: 10px 14px;
	border-radius: 10px;
	font-size: 13px;
	font-weight: 700;
	transition: 0.25s;
}

.reset-link:hover {
	background: var(--primary);
	color: #ffffff;
}

/* =========================================
   CONTENT BOX & ORDER TABLE
========================================= */

.content-box {
	background: var(--surface);
	border: 1px solid var(--border);
	border-radius: var(--radius);
	padding: 24px;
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

.order-id {
	font-weight: 800;
	color: var(--primary);
}

.customer-name {
	font-weight: 700;
	color: var(--dark);
}

.amount {
	font-weight: 800;
	white-space: nowrap;
}

.payment-method {
	display: inline-block;
	padding: 4px 10px;
	border-radius: 8px;
	background: var(--bg-main);
	border: 1px solid var(--border);
	text-transform: uppercase;
	font-size: 11px;
	font-weight: 700;
	color: var(--text);
}

/* ORDER STATUS PILLS */
.status {
	display: inline-flex;
	align-items: center;
	gap: 6px;
	padding: 6px 12px;
	border-radius: 20px;
	font-size: 12px;
	font-weight: 700;
	text-transform: capitalize;
	white-space: nowrap;
}

.status-paid {
	background: #d1fae5;
	color: #047857;
}

.status-process {
	background: #fef3c7;
	color: #b45309;
}

.status-pending {
	background: #dbeafe;
	color: #1d4ed8;
}

.status-unpaid {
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
	.sidebar-menu { grid-template-columns: 1fr; }
	.filter-form { width: 100%; }
	.search-box, .filter-form select { width: 100%; max-width: 100%; }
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
				<a href="<%=cp%>/adminOrders" class="nav-item active">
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
						<i class="fa-solid fa-cart-shopping"></i>
					</div>
					<h1>Order Management</h1>
				</div>

				<a href="<%=cp%>/admin/adminProfile.jsp" class="admin-profile">
					<div class="admin-avatar">A</div>
					<span>Admin</span>
				</a>
			</header>

			<!-- PAGE BANNER -->
			<section class="page-banner">
				<div>
					<h2>All <span>Customer Orders</span></h2>
					<p>Track incoming orders, payment methods, and delivery status in real time.</p>
				</div>
				<div class="order-count-badge">
					<i class="fa-solid fa-receipt"></i>
					Total: <%= orderList != null ? orderList.size() : 0 %> Orders
				</div>
			</section>

			<!-- SEARCH AND DATE FILTER -->
			<section class="filter-section">
				<form action="<%=cp%>/adminOrders" method="get" class="filter-form">
					<div class="search-box">
						<i class="fa-solid fa-magnifying-glass"></i>
						<input type="text" name="search"
							placeholder="Search Order ID or Customer Name..."
							value="<%=search != null ? search : ""%>">
					</div>

					<select name="dateFilter">
						<option value="all" <%="all".equals(dateFilter) ? "selected" : ""%>>All Orders</option>
						<option value="today" <%="today".equals(dateFilter) ? "selected" : ""%>>Today</option>
						<option value="week" <%="week".equals(dateFilter) ? "selected" : ""%>>This Week</option>
						<option value="month" <%="month".equals(dateFilter) ? "selected" : ""%>>This Month</option>
					</select>

					<button type="submit">
						<i class="fa-solid fa-filter"></i> Filter
					</button>
				</form>

				<a href="<%=cp%>/adminOrders" class="reset-link">
					<i class="fa-solid fa-rotate-left"></i> Reset
				</a>
			</section>

			<!-- ORDER TABLE -->
			<section class="content-box">

				<div class="section-heading">
					<i class="fa-solid fa-list"></i>
					<h3>Order Details</h3>
				</div>

				<div class="table-wrapper">
					<table>
						<thead>
							<tr>
								<th>Order ID</th>
								<th>Customer Name</th>
								<th>Restaurant</th>
								<th>Order Date</th>
								<th>Total Amount</th>
								<th>Payment Method</th>
								<th>Status</th>
							</tr>
						</thead>

						<tbody>
							<%
							if (orderList != null && !orderList.isEmpty()) {
								for (AdminOrder order : orderList) {
									String status = order.getStatus() == null ? "" : order.getStatus().toLowerCase();
									String statusClass = "status-pending";

									if ("paid".equals(status)) {
										statusClass = "status-paid";
									} else if ("process".equals(status)) {
										statusClass = "status-process";
									} else if ("unpaid".equals(status)) {
										statusClass = "status-unpaid";
									}
							%>
							<tr>
								<td class="order-id">#<%=order.getOrderId()%></td>
								<td class="customer-name"><%=order.getCustomerName()%></td>
								<td><%=order.getRestaurantName() != null ? order.getRestaurantName() : "N/A"%></td>
								<td><%=order.getOrderDate() != null ? dateFormat.format(order.getOrderDate()) : "N/A"%></td>
								<td class="amount">₹<%=order.getTotalAmount()%></td>
								<td>
									<span class="payment-method">
										<%=order.getPaymentMethod() != null ? order.getPaymentMethod() : "N/A"%>
									</span>
								</td>
								<td>
									<span class="status <%=statusClass%>">
										<%=status.isEmpty() ? "Unknown" : status%>
									</span>
								</td>
							</tr>
							<%
								}
							} else {
							%>
							<tr>
								<td colspan="7">
									<div class="empty-state">
										<i class="fa-solid fa-box-open"></i>
										<p>No orders found.</p>
									</div>
								</td>
							</tr>
							<%
							}
							%>
						</tbody>
					</table>
				</div>

			</section>

		</main>

	</div>

</body>
</html>