<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.math.BigDecimal" %>

<%
    Integer orderId = (Integer) session.getAttribute("orderId");

    BigDecimal totalAmount =
        (BigDecimal) session.getAttribute("totalAmount");

    boolean orderSuccessful = orderId != null;
%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>ZingBites | Order Confirmation</title>

<style>

/* =====================================
   GLOBAL STYLES
===================================== */

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Segoe UI', Arial, sans-serif;
}

:root {
    --peach: #FFD6C2;
    --coral: #FF6B61;
    --coral-dark: #F05249;
    --light-peach: #FFF0E8;
    --cream: #FFF9F3;
    --dark-brown: #3B2925;
    --text-brown: #80675E;
    --white: #FFFFFF;
    --border: #F5DCD0;
}

body {
    min-height: 100vh;
    background: var(--cream);
    color: var(--dark-brown);

    display: flex;
    justify-content: center;
    align-items: center;

    padding: 30px 15px;
}

/* =====================================
   CONFIRMATION CARD
===================================== */

.success-container {
    width: 100%;
    max-width: 550px;

    background: var(--white);

    padding: 45px 40px;

    text-align: center;

    border: 1px solid var(--border);
    border-radius: 20px;

    box-shadow: 0 10px 35px rgba(100, 55, 40, 0.08);

    animation: slideUp 0.8s ease both;
}

/* =====================================
   SUCCESS ICON
===================================== */

.success-icon {
    width: 95px;
    height: 95px;

    margin: 0 auto 25px;

    background: var(--light-peach);
    border: 3px solid var(--peach);

    border-radius: 50%;

    display: flex;
    justify-content: center;
    align-items: center;

    color: var(--coral);
    font-size: 48px;
    font-weight: bold;

    animation: popIn 0.6s ease both;
}

/* =====================================
   HEADING
===================================== */

h1 {
    color: var(--dark-brown);
    font-size: 27px;
    margin-bottom: 12px;
}

.success-title {
    color: var(--coral);
}

.message {
    color: var(--text-brown);
    font-size: 14px;
    line-height: 1.7;
    margin-bottom: 28px;
}

/* =====================================
   ORDER STATUS
===================================== */

.status-badge {
    display: inline-block;

    padding: 8px 20px;

    background: var(--light-peach);
    color: var(--coral-dark);

    border-radius: 25px;

    font-size: 13px;
    font-weight: 700;

    margin-bottom: 25px;
}

/* =====================================
   ORDER DETAILS
===================================== */

.order-details {
    background: var(--cream);

    padding: 22px;

    border: 1px solid var(--border);
    border-radius: 12px;

    margin-bottom: 28px;

    text-align: left;
}

.order-details h2 {
    font-size: 17px;
    color: var(--dark-brown);

    margin-bottom: 15px;
    padding-bottom: 12px;

    border-bottom: 1px solid var(--border);
}

.detail-row {
    display: flex;
    justify-content: space-between;
    align-items: center;

    gap: 15px;

    margin: 14px 0;

    font-size: 14px;
}

.detail-row span:first-child {
    color: var(--text-brown);
}

.detail-row span:last-child {
    color: var(--dark-brown);
    font-weight: 700;
    text-align: right;
}

.amount-row {
    border-top: 1px dashed var(--peach);

    padding-top: 15px;
    margin-top: 18px;
}

.amount-row span:last-child {
    color: var(--coral);
    font-size: 19px;
}

/* =====================================
   INFORMATION MESSAGE
===================================== */

.info-message {
    background: var(--light-peach);

    padding: 15px;

    border-radius: 10px;

    color: var(--text-brown);
    font-size: 13px;
    line-height: 1.6;

    margin-bottom: 25px;
}

/* =====================================
   BUTTONS
===================================== */

.home-btn {
    display: inline-block;

    padding: 14px 30px;

    background: var(--coral);
    color: var(--white);

    text-decoration: none;

    border-radius: 9px;

    font-size: 14px;
    font-weight: 700;

    transition: all 0.3s ease;
}

.home-btn:hover {
    background: var(--coral-dark);
    transform: translateY(-3px);

    box-shadow: 0 6px 15px rgba(240, 82, 73, 0.2);
}

/* =====================================
   FAILURE ICON
===================================== */

.failure-icon {
    width: 85px;
    height: 85px;

    margin: 0 auto 25px;

    background: #FFF0E8;
    color: var(--coral);

    border-radius: 50%;

    display: flex;
    justify-content: center;
    align-items: center;

    font-size: 42px;
    font-weight: bold;
}

/* =====================================
   ANIMATIONS
===================================== */

@keyframes slideUp {
    from {
        opacity: 0;
        transform: translateY(30px);
    }

    to {
        opacity: 1;
        transform: translateY(0);
    }
}

@keyframes popIn {
    0% {
        opacity: 0;
        transform: scale(0.4);
    }

    70% {
        transform: scale(1.15);
    }

    100% {
        opacity: 1;
        transform: scale(1);
    }
}

/* =====================================
   RESPONSIVE
===================================== */

@media(max-width: 500px) {

    .success-container {
        padding: 35px 20px;
    }

    h1 {
        font-size: 22px;
    }

    .detail-row {
        font-size: 13px;
    }

    .home-btn {
        width: 100%;
    }
}

@media(prefers-reduced-motion: reduce) {
    *,
    *::before,
    *::after {
        animation: none !important;
        transition: none !important;
    }
}

</style>

</head>

<body>

<div class="success-container">

<% if (orderSuccessful) { %>

    <!-- SUCCESS ICON -->

    <div class="success-icon">
        &#10003;
    </div>

    <!-- SUCCESS MESSAGE -->

    <h1>
        Order Placed
        <span class="success-title">Successfully!</span>
    </h1>

    <p class="message">
        Thank you for choosing ZingBites!

        Your delicious food is being prepared.
        Get ready to enjoy your meal!
    </p>

    <!-- ORDER STATUS -->

    <div class="status-badge">
        &#10003; ORDER CONFIRMED
    </div>

    <!-- ORDER DETAILS -->

    <div class="order-details">

        <h2>ORDER DETAILS</h2>

        <div class="detail-row">
            <span>Order ID</span>
            <span>#<%= orderId %></span>
        </div>

        <div class="detail-row">
            <span>Order Status</span>
            <span>Placed</span>
        </div>

        <div class="detail-row amount-row">
            <span>Total Amount</span>

            <span>
                ₹<%= totalAmount != null
                    ? totalAmount
                    : "Not available" %>
            </span>
        </div>

    </div>

    <!-- INFORMATION -->

    <div class="info-message">

        Your order has been recorded successfully.
        Please keep your Order ID for future reference.

    </div>

    <!-- CONTINUE SHOPPING -->

    <a href="<%=request.getContextPath()%>/RestaurantServlet"
       class="home-btn">

        CONTINUE SHOPPING &#8594;

    </a>

<% } else { %>

    <!-- FAILURE MESSAGE -->

    <div class="failure-icon">
        &#10005;
    </div>

    <h1>Order Not Confirmed</h1>

    <p class="message">

        We couldn't find a confirmed order.
        Please check your order details or try again.

    </p>

    <a href="<%=request.getContextPath()%>/checkout.jsp"
       class="home-btn">

        BACK TO CHECKOUT

    </a>

<% } %>

</div>

</body>

</html>