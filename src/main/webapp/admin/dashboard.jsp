<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="java.text.SimpleDateFormat"%>
<%@ page import="com.tap.module.AdminDashboard"%>
<%@ page import="com.tap.module.AdminOrder"%>

<%
    AdminDashboard dashboard =
        (AdminDashboard) request.getAttribute("dashboard");

    if (dashboard == null) {
        response.sendRedirect(request.getContextPath() + "/adminDashboard");
        return;
    }

    List<AdminOrder> orderList =
        (List<AdminOrder>) request.getAttribute("orderList");

    String cp = request.getContextPath();
    SimpleDateFormat displayDate = new SimpleDateFormat("dd-MM-yyyy hh:mm a");
    SimpleDateFormat isoDate = new SimpleDateFormat("yyyy-MM-dd");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>ZingBites | Admin Dashboard</title>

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
	--shadow-sm: 0 4px 14px rgba(18, 16, 28, 0.04);
	--shadow-md: 0 12px 28px rgba(18, 16, 28, 0.08);
	--radius: 16px;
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
	width: 260px;
	min-width: 260px;
	background:
		linear-gradient(180deg, rgba(28, 15, 10, 0.78) 0%, rgba(20, 10, 8, 0.90) 100%),
		url('https://images.unsplash.com/photo-1585937421612-70a008356fbe?auto=format&fit=crop&w=800&q=80')
		center / cover no-repeat;
	display: flex;
	flex-direction: column;
	padding: 22px 14px;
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
	gap: 12px;
	padding: 14px 12px;
	margin-bottom: 24px;
	border-radius: 14px;
	background: rgba(255, 255, 255, 0.10);
	backdrop-filter: blur(8px);
	-webkit-backdrop-filter: blur(8px);
	border: 1px solid rgba(255, 255, 255, 0.18);
	text-decoration: none;
}

.logo-badge {
	width: 44px;
	height: 44px;
	min-width: 44px;
	display: flex;
	align-items: center;
	justify-content: center;
	border-radius: 12px;
	background: linear-gradient(135deg, #ff5e3a, #ff9966);
	color: #ffffff;
	font-size: 20px;
	box-shadow: 0 8px 18px rgba(255, 94, 58, 0.35);
	transition: transform 0.3s ease;
}

.logo:hover .logo-badge {
	transform: rotate(-8deg) scale(1.05);
}

.logo-text h2 {
	font-size: 20px;
	font-weight: 800;
	color: #ffffff;
	letter-spacing: -0.3px;
	line-height: 1.1;
}

.logo-text h2 span {
	color: var(--primary);
}

.logo-text p {
	font-size: 10.5px;
	font-weight: 600;
	letter-spacing: 1.3px;
	text-transform: uppercase;
	color: var(--gold);
	margin-top: 3px;
}

.nav-label {
	font-size: 10.5px;
	font-weight: 700;
	letter-spacing: 1.4px;
	text-transform: uppercase;
	color: rgba(255, 255, 255, 0.62);
	padding: 0 12px;
	margin-bottom: 8px;
}

.sidebar-menu {
	display: flex;
	flex-direction: column;
	gap: 5px;
}

.sidebar a.nav-item {
	display: flex;
	align-items: center;
	gap: 12px;
	padding: 12px 14px;
	text-decoration: none;
	color: rgba(255, 255, 255, 0.86);
	font-size: 13.5px;
	font-weight: 600;
	border-radius: 11px;
	transition: all 0.22s ease;
}

.sidebar a.nav-item i {
	width: 18px;
	text-align: center;
	font-size: 16px;
	color: var(--gold);
	transition: color 0.22s ease;
}

.sidebar a.nav-item:hover {
	background: rgba(255, 255, 255, 0.12);
	color: #ffffff;
	transform: translateX(3px);
}

.sidebar a.nav-item:hover i {
	color: var(--primary);
}

.sidebar a.nav-item.active {
	background: linear-gradient(135deg, #ff5e3a, #ff8152);
	color: #ffffff;
	box-shadow: 0 8px 18px rgba(255, 94, 58, 0.32);
}

.sidebar a.nav-item.active i {
	color: #ffffff;
}

.sidebar-bottom {
	margin-top: auto;
	padding-top: 14px;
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
	padding: 20px 26px 36px;
	animation: fadeUp 0.4s ease-out;
}

@keyframes fadeUp {
	from { opacity: 0; transform: translateY(10px); }
	to { opacity: 1; transform: translateY(0); }
}

.top-header {
	background: var(--surface);
	border: 1px solid var(--border);
	border-radius: var(--radius);
	padding: 12px 20px;
	display: flex;
	justify-content: space-between;
	align-items: center;
	gap: 14px;
	margin-bottom: 18px;
	box-shadow: var(--shadow-sm);
}

.header-left {
	display: flex;
	align-items: center;
	gap: 14px;
}

.menu-icon {
	width: 36px;
	height: 36px;
	display: inline-flex;
	align-items: center;
	justify-content: center;
	font-size: 16px;
	color: var(--primary);
	background: var(--primary-soft);
	border-radius: 10px;
}

.header-left h1 {
	font-size: 19px;
	font-weight: 800;
}

.admin-profile {
	display: flex;
	align-items: center;
	gap: 10px;
	padding: 5px 12px 5px 7px;
	background: var(--bg-main);
	border: 1px solid var(--border);
	border-radius: 30px;
	text-decoration: none;
	color: var(--dark);
	transition: 0.2s;
}

.admin-profile:hover {
	border-color: var(--primary);
}

.admin-avatar {
	width: 30px;
	height: 30px;
	border-radius: 50%;
	background: linear-gradient(135deg, #ff5e3a, #ff9966);
	color: #ffffff;
	display: flex;
	align-items: center;
	justify-content: center;
	font-size: 13px;
	font-weight: 700;
}

.admin-profile span {
	font-size: 13px;
	font-weight: 700;
}

/* =========================================
   WELCOME HERO BANNER
========================================= */

.welcome-banner {
	background:
		linear-gradient(120deg, rgba(25, 14, 10, 0.80) 0%, rgba(92, 39, 29, 0.68) 100%),
		url('https://images.unsplash.com/photo-1555939594-58d7cb561ad1?auto=format&fit=crop&w=1400&q=80')
		center / cover no-repeat;
	color: #ffffff;
	border-radius: var(--radius);
	padding: 20px 24px;
	margin-bottom: 18px;
	display: flex;
	justify-content: space-between;
	align-items: center;
	gap: 16px;
	box-shadow: var(--shadow-md);
}

.welcome-text h2 {
	font-size: 22px;
	font-weight: 800;
	margin-bottom: 4px;
}

.welcome-text h2 span {
	color: var(--gold);
}

.welcome-text p {
	font-size: 13.5px;
	color: rgba(255, 255, 255, 0.84);
}

.quick-actions {
	display: flex;
	gap: 10px;
	flex-shrink: 0;
}

.quick-btn {
	display: inline-flex;
	align-items: center;
	gap: 7px;
	padding: 10px 15px;
	border-radius: 11px;
	font-size: 12.5px;
	font-weight: 700;
	text-decoration: none;
	transition: all 0.22s ease;
}

.quick-btn.primary {
	background: linear-gradient(135deg, #ff5e3a, #ff8152);
	color: #ffffff;
	box-shadow: 0 6px 14px rgba(255, 94, 58, 0.32);
}

.quick-btn.primary:hover {
	transform: translateY(-2px);
}

.quick-btn.outline {
	background: rgba(255, 255, 255, 0.12);
	backdrop-filter: blur(6px);
	color: #ffffff;
	border: 1px solid rgba(255, 255, 255, 0.25);
}

.quick-btn.outline:hover {
	background: rgba(255, 255, 255, 0.22);
	transform: translateY(-2px);
}

/* =========================================
   DASHBOARD STAT CARDS
========================================= */

.dashboard-cards {
	display: grid;
	grid-template-columns: repeat(4, 1fr);
	gap: 16px;
	margin-bottom: 20px;
}

.stat-card {
	background: var(--surface);
	padding: 18px 18px;
	border-radius: var(--radius);
	border: 1px solid var(--border);
	box-shadow: var(--shadow-sm);
	display: flex;
	flex-direction: column;
	gap: 12px;
	transition: all 0.25s ease;
}

.stat-card:hover {
	transform: translateY(-4px);
	box-shadow: var(--shadow-md);
}

.stat-top {
	display: flex;
	justify-content: space-between;
	align-items: center;
}

.stat-icon {
	width: 46px;
	height: 46px;
	display: flex;
	align-items: center;
	justify-content: center;
	border-radius: 12px;
	font-size: 20px;
	color: #ffffff;
}

.stat-badge {
	font-size: 11px;
	font-weight: 700;
	padding: 3px 9px;
	border-radius: 20px;
	background: #f0fdf4;
	color: #15803d;
}

.stat-card:nth-child(1) .stat-icon { background: linear-gradient(135deg, #ff5e3a, #ff8f5e); }
.stat-card:nth-child(2) .stat-icon { background: linear-gradient(135deg, #f59e0b, #fbbf24); }
.stat-card:nth-child(3) .stat-icon { background: linear-gradient(135deg, #6366f1, #8b5cf6); }
.stat-card:nth-child(4) .stat-icon { background: linear-gradient(135deg, #10b981, #34d399); }

.stat-info p {
	font-size: 12.5px;
	font-weight: 600;
	color: var(--text);
	margin-bottom: 3px;
}

.stat-info h2 {
	font-size: 28px;
	font-weight: 800;
	color: var(--dark);
	line-height: 1.1;
}

/* =========================================
   ORDER MANAGEMENT SECTION
========================================= */

.section-box {
	background: var(--surface);
	border: 1px solid var(--border);
	border-radius: var(--radius);
	padding: 20px;
	margin-bottom: 20px;
	box-shadow: var(--shadow-sm);
}

.order-management-card {
	border-top: 3px solid var(--primary);
}

.section-heading {
	display: flex;
	justify-content: space-between;
	align-items: center;
	margin-bottom: 14px;
}

.section-title {
	display: flex;
	align-items: center;
	gap: 10px;
}

.section-title i {
	width: 34px;
	height: 34px;
	display: inline-flex;
	align-items: center;
	justify-content: center;
	background: var(--primary-soft);
	color: var(--primary);
	border-radius: 9px;
	font-size: 15px;
}

.section-title h2 {
	font-size: 17px;
	font-weight: 700;
}

.order-count-pill {
	background: var(--primary-soft);
	color: var(--primary-dark);
	padding: 5px 12px;
	border-radius: 20px;
	font-size: 12px;
	font-weight: 800;
}

.filter-row {
	display: grid;
	grid-template-columns: 2fr 150px 140px 12px 140px auto auto;
	gap: 8px;
	margin-bottom: 14px;
	align-items: center;
}

.search-box {
	position: relative;
}

.search-box i {
	position: absolute;
	left: 12px;
	top: 50%;
	transform: translateY(-50%);
	color: var(--text);
	font-size: 12.5px;
}

.search-box input {
	padding-left: 34px !important;
}

.filter-row span {
	text-align: center;
	color: var(--text);
	font-weight: 700;
}

.filter-row input,
.filter-row select {
	width: 100%;
	padding: 9px 12px;
	border: 1px solid var(--border);
	background: var(--bg-main);
	color: var(--dark);
	border-radius: 10px;
	outline: none;
	font-size: 12.5px;
	transition: 0.2s;
}

.filter-row input:focus,
.filter-row select:focus {
	background: var(--surface);
	border-color: var(--primary);
	box-shadow: 0 0 0 3px rgba(255, 94, 58, 0.12);
}

.apply-btn {
	background: linear-gradient(135deg, #ff5e3a, #ff7e50);
	color: #ffffff;
	border: none;
	padding: 9px 16px;
	border-radius: 10px;
	font-size: 12.5px;
	font-weight: 700;
	cursor: pointer;
	box-shadow: 0 4px 12px rgba(255, 94, 58, 0.25);
	transition: all 0.2s ease;
}

.apply-btn:hover {
	transform: translateY(-1px);
}

.reset-btn {
	background: var(--primary-soft);
	color: var(--primary);
	border: none;
	padding: 9px 12px;
	border-radius: 10px;
	font-size: 12.5px;
	font-weight: 700;
	cursor: pointer;
	transition: 0.2s;
}

.reset-btn:hover {
	background: var(--primary);
	color: #ffffff;
}

/* ORDER TABLE */
.table-wrapper {
	width: 100%;
	overflow-x: auto;
	border-radius: 12px;
	border: 1px solid var(--border);
	background: var(--surface);
}

table {
	width: 100%;
	border-collapse: collapse;
	min-width: 920px;
	background: var(--surface);
}

thead th {
	background: linear-gradient(180deg, #faf8fe 0%, #f3f1fa 100%);
	color: var(--dark);
	padding: 12px 14px;
	font-size: 11px;
	font-weight: 800;
	text-transform: uppercase;
	letter-spacing: 0.6px;
	text-align: left;
	border-bottom: 1.5px solid var(--border);
	white-space: nowrap;
}

tbody td {
	padding: 12px 14px;
	border-bottom: 1px solid #f1eff7;
	font-size: 12.5px;
	color: var(--dark);
	vertical-align: middle;
}

tbody tr {
	transition: background-color 0.2s ease;
}

tbody tr.order-row:hover {
	background: #fcf9f7;
}

.order-id-badge {
	display: inline-flex;
	align-items: center;
	padding: 4px 9px;
	border-radius: 8px;
	background: var(--primary-soft);
	color: var(--primary-dark);
	font-weight: 800;
	font-size: 12px;
}

.customer-cell {
	display: flex;
	align-items: center;
	gap: 9px;
}

.customer-avatar {
	width: 30px;
	height: 30px;
	border-radius: 50%;
	background: linear-gradient(135deg, var(--primary), #ff9966);
	color: #ffffff;
	font-size: 12px;
	font-weight: 800;
	display: inline-flex;
	align-items: center;
	justify-content: center;
	flex-shrink: 0;
}

.customer-sub {
	display: block;
	font-size: 11px;
	color: var(--text);
	margin-top: 1px;
}

.amount-text {
	font-size: 13px;
	font-weight: 800;
	color: var(--dark);
}

.payment-chip {
	display: inline-flex;
	align-items: center;
	gap: 5px;
	padding: 4px 8px;
	border-radius: 7px;
	background: var(--bg-main);
	border: 1px solid var(--border);
	font-size: 11px;
	font-weight: 700;
	text-transform: uppercase;
	color: var(--dark);
}

.status {
	display: inline-flex;
	align-items: center;
	gap: 5px;
	padding: 4px 10px;
	border-radius: 20px;
	font-size: 11px;
	font-weight: 800;
	text-transform: capitalize;
	white-space: nowrap;
}

.status::before {
	content: "";
	width: 5px;
	height: 5px;
	border-radius: 50%;
	background: currentColor;
}

.status-paid { background: #d1fae5; color: #047857; }
.status-process { background: #fef3c7; color: #b45309; }
.status-pending { background: #dbeafe; color: #1d4ed8; }
.status-unpaid { background: #fee2e2; color: #dc2626; }

.manage-actions {
	display: flex;
	align-items: center;
	gap: 6px;
}

.status-select {
	padding: 5px 8px;
	border-radius: 8px;
	border: 1px solid var(--border);
	background: var(--bg-main);
	color: var(--dark);
	font-size: 11.5px;
	font-weight: 700;
	cursor: pointer;
}

.update-mini-btn {
	padding: 6px 10px;
	border: none;
	border-radius: 8px;
	background: var(--dark);
	color: #ffffff;
	font-size: 11px;
	font-weight: 700;
	cursor: pointer;
	display: inline-flex;
	align-items: center;
	gap: 4px;
	transition: background 0.2s ease;
}

.update-mini-btn:hover {
	background: var(--primary);
}

/* =========================================
   LEFT: COMPACT CONTINUOUS RECENT ORDERS BANNER
   RIGHT: RECENT ACTIVITY
========================================= */

.bottom-sections {
	display: grid;
	grid-template-columns: 1fr 1fr;
	gap: 16px;
	align-items: start;
}

.bottom-box {
	background: var(--surface);
	border: 1px solid var(--border);
	border-radius: var(--radius);
	padding: 16px 18px;
	min-width: 0;
	box-shadow: var(--shadow-sm);
}

.bottom-heading {
	display: flex;
	justify-content: space-between;
	align-items: center;
	margin-bottom: 12px;
	padding-bottom: 10px;
	border-bottom: 1px solid var(--border);
}

.bottom-heading h2 {
	font-size: 15.5px;
	font-weight: 700;
	display: flex;
	align-items: center;
	gap: 7px;
}

.bottom-heading i {
	color: var(--primary);
}

.live-dot {
	width: 8px;
	height: 8px;
	border-radius: 50%;
	background: #10b981;
	display: inline-block;
	animation: pulseLive 1.6s infinite;
}

@keyframes pulseLive {
	0% { box-shadow: 0 0 0 0 rgba(16, 185, 129, 0.7); }
	70% { box-shadow: 0 0 0 6px rgba(16, 185, 129, 0); }
	100% { box-shadow: 0 0 0 0 rgba(16, 185, 129, 0); }
}

.view-all {
	text-decoration: none;
	color: var(--primary);
	font-size: 11.5px;
	font-weight: 700;
	padding: 4px 10px;
	border-radius: 8px;
	background: var(--primary-soft);
	transition: 0.2s;
}

.view-all:hover {
	background: var(--primary);
	color: #ffffff;
}

/* Compact continuous full-frame left-sliding banner */
.recent-banner-viewport {
	position: relative;
	width: 100%;
	overflow: hidden;
	border-radius: 12px;
	background: var(--bg-main);
	border: 1px solid var(--border);
}

.recent-banner-track {
	display: flex;
	width: max-content;
	animation: recentBannerMarquee var(--marquee-duration, 24s) linear infinite;
	will-change: transform;
}

.recent-banner-viewport:hover .recent-banner-track {
	animation-play-state: paused;
}

@keyframes recentBannerMarquee {
	0% {
		transform: translateX(0);
	}
	100% {
		transform: translateX(-50%);
	}
}

.recent-full-slide {
	width: var(--slide-width, 460px);
	flex-shrink: 0;
	padding: 12px 14px;
	display: flex;
	align-items: center;
	justify-content: space-between;
	gap: 12px;
	background: var(--bg-main);
	border-right: 1px solid var(--border);
}

.recent-full-left {
	display: flex;
	align-items: center;
	gap: 11px;
	min-width: 0;
}

.recent-full-icon {
	width: 38px;
	height: 38px;
	border-radius: 10px;
	background: linear-gradient(135deg, var(--primary), #ff9966);
	color: #ffffff;
	display: flex;
	align-items: center;
	justify-content: center;
	font-size: 15px;
	flex-shrink: 0;
}

.recent-full-meta {
	min-width: 0;
}

.recent-full-top {
	display: flex;
	align-items: center;
	gap: 7px;
	margin-bottom: 2px;
	min-width: 0;
}

.recent-full-id {
	font-size: 11.5px;
	font-weight: 800;
	color: var(--primary-dark);
	background: var(--primary-soft);
	padding: 2px 7px;
	border-radius: 6px;
	flex-shrink: 0;
}

.recent-full-customer {
	font-size: 13.5px;
	font-weight: 800;
	color: var(--dark);
	white-space: nowrap;
	overflow: hidden;
	text-overflow: ellipsis;
}

.recent-full-sub {
	font-size: 11.5px;
	color: var(--text);
	display: flex;
	align-items: center;
	gap: 8px;
	white-space: nowrap;
	overflow: hidden;
	text-overflow: ellipsis;
}

.recent-full-right {
	text-align: right;
	flex-shrink: 0;
}

.recent-full-amount {
	font-size: 14px;
	font-weight: 800;
	color: var(--dark);
	margin-bottom: 3px;
}

/* Compact Recent Activity on the right */
.activity-list {
	display: flex;
	flex-direction: column;
	gap: 8px;
}

.activity-item {
	display: flex;
	align-items: center;
	gap: 10px;
	padding: 9px 12px;
	border-radius: 10px;
	background: var(--bg-main);
	border: 1px solid var(--border);
	font-size: 12.5px;
}

.activity-dot {
	width: 8px;
	height: 8px;
	min-width: 8px;
	border-radius: 50%;
	background: var(--primary);
}

.empty-state {
	padding: 24px 16px;
	text-align: center;
	color: var(--text);
	font-size: 13px;
	background: var(--bg-main);
	border: 1px dashed #d6d3e3;
	border-radius: 12px;
}

.empty-state i {
	font-size: 24px;
	color: var(--primary);
	display: block;
	margin-bottom: 6px;
}

@media (prefers-reduced-motion: reduce) {
	.recent-banner-track {
		animation: none;
	}
}

/* =========================================
   RESPONSIVE DESIGN
========================================= */

@media (max-width: 1180px) {
	.dashboard-cards { grid-template-columns: repeat(2, 1fr); }
	.filter-row { grid-template-columns: repeat(2, 1fr); }
	.filter-row span { display: none; }
}

@media (max-width: 900px) {
	.bottom-sections { grid-template-columns: 1fr; }
}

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
	.main-content { padding: 16px; }
	.welcome-banner { flex-direction: column; align-items: flex-start; }
}

@media (max-width: 520px) {
	.dashboard-cards,
	.filter-row,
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
			
			<br>

			<div class="nav-label">Main Menu</div>

			<nav class="sidebar-menu">
				<a href="<%=cp%>/adminDashboard" class="nav-item active">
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
				<a href="<%=cp%>/adminProfile" class="nav-item">
					<i class="fa-solid fa-user-gear"></i> Admin Profile
				</a>
			</nav>

			

		</aside>

		<!-- MAIN CONTENT -->
		<main class="main-content">

			<!-- TOP BAR -->
			<header class="top-header">
				<div class="header-left">
					<div class="menu-icon">
					<i class="fa-solid fa-house"></i>	
					</div>
					<h1>Dashboard Overview</h1>
				</div>

				<a href="<%=cp%>/adminProfile" class="admin-profile">
					<div class="admin-avatar">A</div>
					<span>Admin</span>
					
				</a>
			</header>

			<!-- WELCOME BANNER -->
			<section class="welcome-banner">
				<div class="welcome-text">
					<h2>Welcome back, <span>Admin!</span></h2>
					<p>Monitor live orders, restaurants, and menu activity across ZingBites.</p>
				</div>

				<div class="quick-actions">
					<a href="<%=cp%>/adminRestaurants" class="quick-btn primary">
						<i class="fa-solid fa-plus"></i> Manage Restaurants
					</a>
					<a href="<%=cp%>/adminMenu" class="quick-btn outline">
						<i class="fa-solid fa-utensils"></i> Manage Menu
					</a>
				</div>
			</section>

			<!-- STAT CARDS -->
			<section class="dashboard-cards">
				<div class="stat-card">
					<div class="stat-top">
						<div class="stat-icon"><i class="fa-solid fa-store"></i></div>
						<span class="stat-badge">Active</span>
					</div>
					<div class="stat-info">
						<p>Total Restaurants</p>
						<h2><%=dashboard.getTotalRestaurants()%></h2>
					</div>
				</div>

				<div class="stat-card">
					<div class="stat-top">
						<div class="stat-icon"><i class="fa-solid fa-burger"></i></div>
						<span class="stat-badge">Menu</span>
					</div>
					<div class="stat-info">
						<p>Total Menu Items</p>
						<h2><%=dashboard.getTotalMenuItems()%></h2>
					</div>
				</div>

				<div class="stat-card">
					<div class="stat-top">
						<div class="stat-icon"><i class="fa-solid fa-users"></i></div>
						<span class="stat-badge">Registered</span>
					</div>
					<div class="stat-info">
						<p>Total Customers</p>
						<h2><%=dashboard.getTotalCustomers()%></h2>
					</div>
				</div>

				<div class="stat-card">
					<div class="stat-top">
						<div class="stat-icon"><i class="fa-solid fa-cart-shopping"></i></div>
						<span class="stat-badge">Live</span>
					</div>
					<div class="stat-info">
						<p>Total Orders</p>
						<h2><%=dashboard.getTotalOrders()%></h2>
					</div>
				</div>
			</section>

			<%
			String dashMsg = (String) session.getAttribute("orderUpdateMsg");
			if (dashMsg != null) {
				session.removeAttribute("orderUpdateMsg");
			%>
			<div style="margin-bottom: 14px; padding: 10px 14px; border-radius: 10px; background: #ecfdf5; border: 1px solid #a7f3d0; color: #065f46; font-size: 12.5px; font-weight: 700;">
				<i class="fa-solid fa-circle-check"></i> <%=dashMsg%>
			</div>
			<%
			}
			%>

			<!-- WORKING ORDER MANAGEMENT -->
			<section class="section-box order-management-card">
				<div class="section-heading">
					<div class="section-title">
						<i class="fa-solid fa-cart-shopping"></i>
						<h2>Order Management</h2>
					</div>
					<span class="order-count-pill">
						<%= (orderList != null ? orderList.size() : 0) %> Orders
					</span>
				</div>

				<div class="filter-row">
					<div class="search-box">
						<i class="fa-solid fa-magnifying-glass"></i>
						<input type="text" id="orderSearch" placeholder="Search by Order ID, Customer, Restaurant...">
					</div>

					<select id="quickDateFilter">
						<option value="all">All Orders</option>
						<option value="today">Today</option>
						<option value="week">This Week</option>
						<option value="month">This Month</option>
					</select>

					<input type="date" id="fromDate" title="From Date">
					<span>–</span>
					<input type="date" id="toDate" title="To Date">

					<button class="apply-btn" type="button" onclick="filterOrders()">Apply</button>
					<button class="reset-btn" type="button" onclick="resetOrderFilters()">Reset</button>
				</div>

				<div class="table-wrapper">
					<table>
						<thead>
							<tr>
								<th>#</th>
								<th>Order ID</th>
								<th>Customer</th>
								<th>Restaurant</th>
								<th>Amount</th>
								<th>Payment</th>
								<th>Status</th>
								<th>Order Date</th>
								<th>Manage</th>
							</tr>
						</thead>

						<tbody id="orderTableBody">
							<%
							if (orderList != null && !orderList.isEmpty()) {
								int idx = 1;
								for (AdminOrder order : orderList) {
									String status = order.getStatus() == null ? "pending" : order.getStatus().toLowerCase();
									String statusClass = "status-pending";
									if ("paid".equals(status)) statusClass = "status-paid";
									else if ("process".equals(status)) statusClass = "status-process";
									else if ("unpaid".equals(status)) statusClass = "status-unpaid";

									String custName = order.getCustomerName() != null ? order.getCustomerName() : "Customer";
									String initial = custName.trim().isEmpty() ? "C" : custName.trim().substring(0, 1).toUpperCase();
									String isoStr = order.getOrderDate() != null ? isoDate.format(order.getOrderDate()) : "";
									String dispStr = order.getOrderDate() != null ? displayDate.format(order.getOrderDate()) : "N/A";
							%>
							<tr class="order-row"
								data-search="<%=order.getOrderId()%> <%=custName.toLowerCase()%> <%=order.getRestaurantName() != null ? order.getRestaurantName().toLowerCase() : ""%>"
								data-date="<%=isoStr%>">
								<td><%=idx++%></td>
								<td><span class="order-id-badge">#<%=order.getOrderId()%></span></td>
								<td>
									<div class="customer-cell">
										<span class="customer-avatar"><%=initial%></span>
										<div>
											<strong><%=custName%></strong>
											<span class="customer-sub">Order #<%=order.getOrderId()%></span>
										</div>
									</div>
								</td>
								<td><strong><%=order.getRestaurantName() != null ? order.getRestaurantName() : "N/A"%></strong></td>
								<td><span class="amount-text">₹<%=order.getTotalAmount()%></span></td>
								<td>
									<span class="payment-chip">
										<i class="fa-solid fa-wallet"></i>
										<%=order.getPaymentMethod() != null ? order.getPaymentMethod() : "N/A"%>
									</span>
								</td>
								<td><span class="status <%=statusClass%>"><%=status%></span></td>
								<td><%=dispStr%></td>
								<td>
									<form action="<%=cp%>/adminOrders" method="post" class="manage-actions">
										<input type="hidden" name="orderId" value="<%=order.getOrderId()%>">
										<input type="hidden" name="returnTo" value="dashboard">
										<select name="status" class="status-select" aria-label="Change order status">
											<option value="pending" <%="pending".equals(status) ? "selected" : ""%>>Pending</option>
											<option value="process" <%="process".equals(status) ? "selected" : ""%>>Process</option>
											<option value="paid" <%="paid".equals(status) ? "selected" : ""%>>Paid</option>
											<option value="unpaid" <%="unpaid".equals(status) ? "selected" : ""%>>Unpaid</option>
										</select>
										<button type="submit" class="update-mini-btn" title="Update Order">
											<i class="fa-solid fa-check"></i> Save
										</button>
									</form>
								</td>
							</tr>
							<%
								}
							} else {
							%>
							<tr id="emptyDbRow">
								<td colspan="9">
									<div class="empty-state">
										<i class="fa-solid fa-receipt"></i>
										No orders found yet.
									</div>
								</td>
							</tr>
							<%
							}
							%>
							<tr id="noFilterMatchRow" style="display: none;">
								<td colspan="9">
									<div class="empty-state">
										<i class="fa-solid fa-magnifying-glass"></i>
										No orders match your filter.
									</div>
								</td>
							</tr>
						</tbody>
					</table>
				</div>
			</section>

			<!-- LEFT: RECENT ORDERS BANNER | RIGHT: RECENT ACTIVITY -->
			<section class="bottom-sections">

				<!-- LEFT: COMPACT CONTINUOUS FULL-FRAME RECENT ORDERS BANNER -->
				<div class="bottom-box">
					<div class="bottom-heading">
						<h2>
							<span class="live-dot"></span>
							<i class="fa-solid fa-fire"></i> Recent Orders
						</h2>
						<a href="<%=cp%>/adminOrders" class="view-all">View All &rarr;</a>
					</div>

					<%
					if (orderList != null && !orderList.isEmpty()) {
						int limit = Math.min(6, orderList.size());
					%>
					<div class="recent-banner-viewport" id="recentBannerViewport" data-slide-count="<%=limit%>">
						<div class="recent-banner-track">
							<%
							for (int pass = 0; pass < 2; pass++) {
								for (int i = 0; i < limit; i++) {
									AdminOrder recent = orderList.get(i);
									String rStatus = recent.getStatus() == null ? "pending" : recent.getStatus().toLowerCase();
									String rClass = "status-pending";
									if ("paid".equals(rStatus)) rClass = "status-paid";
									else if ("process".equals(rStatus)) rClass = "status-process";
									else if ("unpaid".equals(rStatus)) rClass = "status-unpaid";

									String rDate = recent.getOrderDate() != null ? displayDate.format(recent.getOrderDate()) : "";
							%>
							<div class="recent-full-slide" <%= (pass == 1) ? "aria-hidden=\"true\"" : "" %>>
								<div class="recent-full-left">
									<div class="recent-full-icon">
										<i class="fa-solid fa-bag-shopping"></i>
									</div>
									<div class="recent-full-meta">
										<div class="recent-full-top">
											<span class="recent-full-id">#<%=recent.getOrderId()%></span>
											<span class="recent-full-customer"><%=recent.getCustomerName()%></span>
										</div>
										<div class="recent-full-sub">
											<span>
												<i class="fa-solid fa-store" style="color: var(--primary);"></i>
												<%=recent.getRestaurantName() != null ? recent.getRestaurantName() : "ZingBites Restaurant"%>
											</span>
											<% if (!rDate.isEmpty()) { %>
											<span>&bull; <%=rDate%></span>
											<% } %>
										</div>
									</div>
								</div>

								<div class="recent-full-right">
									<div class="recent-full-amount">₹<%=recent.getTotalAmount()%></div>
									<span class="status <%=rClass%>"><%=rStatus%></span>
								</div>
							</div>
							<%
								}
							}
							%>
						</div>
					</div>
					<%
					} else {
					%>
					<div class="empty-state">
						<i class="fa-solid fa-bag-shopping"></i>
						Recent orders will appear here.
					</div>
					<%
					}
					%>
				</div>

				<!-- RIGHT: RECENT ACTIVITY -->
				<div class="bottom-box">
					<div class="bottom-heading">
						<h2><i class="fa-regular fa-clock"></i> Recent Activity</h2>
					</div>

					<div class="activity-list">
						<div class="activity-item">
							<span class="activity-dot"></span>
							<p><strong><%=dashboard.getTotalOrders()%></strong> total orders recorded on ZingBites.</p>
						</div>
						<div class="activity-item">
							<span class="activity-dot"></span>
							<p><strong><%=dashboard.getTotalRestaurants()%></strong> restaurants active in the system.</p>
						</div>
						<div class="activity-item">
							<span class="activity-dot"></span>
							<p><strong><%=dashboard.getTotalMenuItems()%></strong> menu items currently listed.</p>
						</div>
						<div class="activity-item">
							<span class="activity-dot"></span>
							<p><strong><%=dashboard.getTotalCustomers()%></strong> registered customers.</p>
						</div>
					</div>
				</div>

			</section>

		</main>

	</div>

	<script>
		(function syncRecentOrderBanner() {
			const viewport = document.getElementById("recentBannerViewport");
			if (!viewport) return;

			const count = parseInt(viewport.getAttribute("data-slide-count") || "1", 10);

			function applyFrameWidth() {
				const frameWidth = viewport.clientWidth;
				if (!frameWidth) return;
				viewport.style.setProperty("--slide-width", frameWidth + "px");
				viewport.style.setProperty("--marquee-duration", (Math.max(1, count) * 4.5) + "s");
			}

			applyFrameWidth();
			window.addEventListener("resize", applyFrameWidth);
		})();

		function toLocalIsoDate(dateObj) {
			const y = dateObj.getFullYear();
			const m = String(dateObj.getMonth() + 1).padStart(2, "0");
			const d = String(dateObj.getDate()).padStart(2, "0");
			return y + "-" + m + "-" + d;
		}

		function filterOrders() {
			const searchVal = document.getElementById("orderSearch").value.trim().toLowerCase();
			const quickFilter = document.getElementById("quickDateFilter").value;
			const fromVal = document.getElementById("fromDate").value;
			const toVal = document.getElementById("toDate").value;

			const rows = document.querySelectorAll(".order-row");
			const noMatchRow = document.getElementById("noFilterMatchRow");
			if (!rows.length) return;

			const now = new Date();
			const todayIso = toLocalIsoDate(now);

			const startOfWeek = new Date(now);
			const day = startOfWeek.getDay();
			const diffToMonday = (day === 0 ? -6 : 1 - day);
			startOfWeek.setDate(startOfWeek.getDate() + diffToMonday);
			const weekStartIso = toLocalIsoDate(startOfWeek);

			const monthStartIso = now.getFullYear() + "-" + String(now.getMonth() + 1).padStart(2, "0") + "-01";

			let visibleCount = 0;

			rows.forEach(row => {
				const haystack = (row.getAttribute("data-search") || "").toLowerCase();
				const rowDate = row.getAttribute("data-date") || "";

				let matches = true;

				if (searchVal && !haystack.includes(searchVal)) {
					matches = false;
				}

				if (matches && quickFilter === "today") {
					matches = rowDate === todayIso;
				} else if (matches && quickFilter === "week") {
					matches = rowDate >= weekStartIso && rowDate <= todayIso;
				} else if (matches && quickFilter === "month") {
					matches = rowDate >= monthStartIso && rowDate <= todayIso;
				}

				if (matches && fromVal) {
					matches = rowDate !== "" && rowDate >= fromVal;
				}
				if (matches && toVal) {
					matches = rowDate !== "" && rowDate <= toVal;
				}

				row.style.display = matches ? "" : "none";
				if (matches) visibleCount++;
			});

			if (noMatchRow) {
				noMatchRow.style.display = visibleCount === 0 ? "" : "none";
			}
		}

		function resetOrderFilters() {
			document.getElementById("orderSearch").value = "";
			document.getElementById("quickDateFilter").value = "all";
			document.getElementById("fromDate").value = "";
			document.getElementById("toDate").value = "";
			filterOrders();
		}

		document.getElementById("orderSearch").addEventListener("input", filterOrders);
		document.getElementById("quickDateFilter").addEventListener("change", filterOrders);
	</script>

</body>
</html>