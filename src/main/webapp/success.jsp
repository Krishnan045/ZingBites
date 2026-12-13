<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.math.BigDecimal" %>

<%
    Integer orderId = (Integer) session.getAttribute("orderId");
    BigDecimal totalAmount = (BigDecimal) session.getAttribute("totalAmount");
    String paymentMethod = (String) session.getAttribute("paymentMethod");
    String deliveryOtp = (String) session.getAttribute("deliveryOtp");
    String deliveryPhone = (String) session.getAttribute("deliveryPhone");
    String deliveryAddress = (String) session.getAttribute("deliveryAddress");
    String orderSuccessMessage = (String) session.getAttribute("orderSuccessMessage");

    if (orderSuccessMessage != null) {
        session.removeAttribute("orderSuccessMessage");
    }

    boolean orderSuccessful = orderId != null;
%>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>ZingBites | Order Confirmation</title>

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
   RESET & ZINGBITES THEME VARIABLES
========================================= */

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Segoe UI', system-ui, -apple-system, Arial, sans-serif;
}

:root {
    --burgundy: #6E1E2B;
    --burgundy-dark: #3B0E16;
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
}

body {
    min-height: 100vh;
    background:
        linear-gradient(135deg, rgba(59, 14, 22, 0.88) 0%, rgba(41, 40, 32, 0.82) 55%, rgba(110, 30, 43, 0.86) 100%),
        url("https://images.unsplash.com/photo-1504674900247-0877df9cc836?auto=format&fit=crop&w=1800&q=80")
        center / cover fixed no-repeat;
    color: var(--espresso);
    display: flex;
    flex-direction: column;
    justify-content: center;
    align-items: center;
    padding: 36px 18px;
}

/* =========================================
   CONFIRMATION CARD
========================================= */

.success-container {
    position: relative;
    width: 100%;
    max-width: 580px;
    background: var(--cream);
    border: 1px solid rgba(255, 255, 255, 0.7);
    border-radius: 26px;
    padding: 42px 36px 36px;
    text-align: center;
    box-shadow: 0 28px 65px rgba(0, 0, 0, 0.42);
    overflow: hidden;
    animation: slideUp 0.75s cubic-bezier(0.22, 1, 0.36, 1) both;
}

.success-container::before {
    content: "";
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 5px;
    background: linear-gradient(90deg, var(--burgundy), var(--terracotta), var(--mustard), var(--burgundy));
    background-size: 200% 100%;
    animation: barFlow 5s linear infinite;
}

.brand-tag {
    display: inline-block;
    font-size: 20px;
    font-weight: 900;
    letter-spacing: -0.4px;
    color: var(--burgundy);
    margin-bottom: 18px;
}

.brand-tag span {
    color: var(--terracotta);
}

/* =========================================
   SUCCESS & FAILURE ICONS
========================================= */

.success-icon {
    width: 88px;
    height: 88px;
    margin: 0 auto 20px;
    background: linear-gradient(135deg, rgba(31, 139, 76, 0.14), rgba(232, 180, 74, 0.22));
    border: 2.5px solid var(--green);
    border-radius: 50%;
    display: flex;
    justify-content: center;
    align-items: center;
    color: var(--green);
    font-size: 42px;
    font-weight: 900;
    box-shadow: 0 12px 24px rgba(31, 139, 76, 0.18);
    animation: popIn 0.65s cubic-bezier(0.22, 1, 0.36, 1) both;
}

.failure-icon {
    width: 84px;
    height: 84px;
    margin: 0 auto 20px;
    background: rgba(217, 74, 58, 0.12);
    border: 2px solid var(--red);
    border-radius: 50%;
    display: flex;
    justify-content: center;
    align-items: center;
    color: var(--red);
    font-size: 38px;
    font-weight: 900;
    animation: popIn 0.6s ease both;
}

/* =========================================
   HEADING & BADGES
========================================= */

h1 {
    color: var(--espresso);
    font-size: clamp(24px, 3.5vw, 30px);
    font-weight: 900;
    letter-spacing: -0.4px;
    margin-bottom: 10px;
}

.success-title {
    color: var(--burgundy);
}

.message {
    color: var(--warm-grey);
    font-size: 14.5px;
    line-height: 1.7;
    max-width: 440px;
    margin: 0 auto 20px;
}

.status-badge {
    display: inline-flex;
    align-items: center;
    gap: 6px;
    padding: 7px 18px;
    background: rgba(31, 139, 76, 0.12);
    border: 1px solid rgba(31, 139, 76, 0.3);
    color: var(--green);
    border-radius: 30px;
    font-size: 12px;
    font-weight: 800;
    letter-spacing: 0.9px;
    text-transform: uppercase;
    margin-bottom: 24px;
}

/* =========================================
   ORDER DETAILS CARD
========================================= */

.order-details {
    background: var(--white);
    padding: 22px 24px;
    border: 1.5px solid var(--border);
    border-radius: 18px;
    margin-bottom: 20px;
    text-align: left;
    box-shadow: 0 8px 20px rgba(41, 40, 32, 0.04);
}

.order-details h2 {
    font-size: 14px;
    font-weight: 800;
    text-transform: uppercase;
    letter-spacing: 1px;
    color: var(--burgundy);
    margin-bottom: 14px;
    padding-bottom: 10px;
    border-bottom: 1px solid var(--border);
}

.detail-row {
    display: flex;
    justify-content: space-between;
    align-items: flex-start;
    gap: 16px;
    margin: 12px 0;
    font-size: 14px;
}

.detail-row span:first-child {
    color: var(--warm-grey);
    font-weight: 600;
    flex-shrink: 0;
}

.detail-row span:last-child {
    color: var(--espresso);
    font-weight: 700;
    text-align: right;
    word-break: break-word;
}

.otp-pill {
    background: rgba(232, 180, 74, 0.22);
    border: 1px solid var(--mustard);
    color: var(--burgundy) !important;
    padding: 3px 10px;
    border-radius: 8px;
    letter-spacing: 1.5px;
    font-weight: 900 !important;
}

.amount-row {
    border-top: 1.5px dashed var(--border);
    padding-top: 14px;
    margin-top: 16px;
}

.amount-row span:last-child {
    color: var(--burgundy);
    font-size: 20px;
    font-weight: 900;
}

/* =========================================
   INFO BOX & ACTION BUTTONS
========================================= */

.info-message {
    background: var(--white);
    border-left: 4px solid var(--terracotta);
    border-top: 1px solid var(--border);
    border-right: 1px solid var(--border);
    border-bottom: 1px solid var(--border);
    padding: 14px 16px;
    border-radius: 12px;
    color: var(--warm-grey);
    font-size: 13px;
    line-height: 1.6;
    text-align: left;
    margin-bottom: 26px;
}

.action-group {
    display: flex;
    justify-content: center;
    gap: 12px;
    flex-wrap: wrap;
}

.home-btn {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 8px;
    padding: 14px 28px;
    background: linear-gradient(135deg, var(--terracotta), #e58255);
    color: var(--white);
    text-decoration: none;
    border-radius: 40px;
    font-size: 14px;
    font-weight: 800;
    letter-spacing: 0.5px;
    box-shadow: 0 10px 24px rgba(217, 108, 69, 0.34);
    transition: all 0.3s ease;
}

.home-btn:hover {
    background: linear-gradient(135deg, var(--burgundy), #872636);
    transform: translateY(-3px);
    box-shadow: 0 14px 28px rgba(110, 30, 43, 0.36);
}

.secondary-btn {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    padding: 14px 24px;
    background: var(--white);
    color: var(--burgundy);
    border: 1.5px solid var(--burgundy);
    text-decoration: none;
    border-radius: 40px;
    font-size: 14px;
    font-weight: 800;
    transition: all 0.25s ease;
}

.secondary-btn:hover {
    background: var(--burgundy);
    color: var(--white);
    transform: translateY(-2px);
}

/* =========================================
   KEYFRAME ANIMATIONS
========================================= */

@keyframes slideUp {
    from { opacity: 0; transform: translateY(28px) scale(0.97); }
    to { opacity: 1; transform: translateY(0) scale(1); }
}

@keyframes popIn {
    0% { opacity: 0; transform: scale(0.45); }
    70% { transform: scale(1.12); }
    100% { opacity: 1; transform: scale(1); }
}

@keyframes barFlow {
    0% { background-position: 0% 50%; }
    100% { background-position: 200% 50%; }
}

/* =========================================
   RESPONSIVE DESIGN
========================================= */

@media (max-width: 520px) {
    .success-container {
        padding: 32px 20px 28px;
        border-radius: 22px;
    }

    .order-details {
        padding: 18px 16px;
    }

    .detail-row {
        font-size: 13px;
    }

    .action-group {
        flex-direction: column;
    }

    .home-btn,
    .secondary-btn {
        width: 100%;
    }
}

@media (prefers-reduced-motion: reduce) {
    *, *::before, *::after {
        animation: none !important;
        transition: none !important;
    }
}
</style>
</head>

<body>

<main class="success-container">

    <div class="brand-tag">Zing<span>Bites</span></div>

<% if (orderSuccessful) { %>

    <div class="success-icon">&#10003;</div>

    <h1>Order Placed <span class="success-title">Successfully!</span></h1>

    <p class="message">
        <%= orderSuccessMessage != null
            ? orderSuccessMessage
            : "Thank you for choosing ZingBites! Your delicious food is being prepared and will reach you soon." %>
    </p>

    <div class="status-badge">&#10003; Order Placed &amp; Confirmed</div>

    <div class="order-details">
        <h2>Order Summary</h2>

        <div class="detail-row">
            <span>Order ID</span>
            <span>#<%= orderId %></span>
        </div>

        <div class="detail-row">
            <span>Order Status</span>
            <span>Order Placed</span>
        </div>

        <% if (paymentMethod != null) { %>
        <div class="detail-row">
            <span>Payment Method</span>
            <span><%= paymentMethod.toUpperCase() %></span>
        </div>
        <% } %>

        <% if (deliveryOtp != null) { %>
        <div class="detail-row">
            <span>Delivery OTP</span>
            <span class="otp-pill"><%= deliveryOtp %></span>
        </div>
        <% } %>

        <% if (deliveryPhone != null && !deliveryPhone.trim().isEmpty()) { %>
        <div class="detail-row">
            <span>Contact Number</span>
            <span><%= deliveryPhone %></span>
        </div>
        <% } %>

        <% if (deliveryAddress != null && !deliveryAddress.trim().isEmpty()) { %>
        <div class="detail-row">
            <span>Delivery Address</span>
            <span><%= deliveryAddress %></span>
        </div>
        <% } %>

        <div class="detail-row amount-row">
            <span>Total Amount</span>
            <span>&#8377;<%= totalAmount != null ? totalAmount : "Not available" %></span>
        </div>
    </div>

    <div class="info-message">
        Your order has been placed and recorded. Keep your <strong>Order ID</strong>
        <% if (deliveryOtp != null) { %>and <strong>Delivery OTP</strong><% } %>
        handy for order tracking and delivery confirmation.
    </div>

    <div class="action-group">
        <a href="<%= request.getContextPath() %>/RestaurantServlet" class="home-btn">
            Continue Shopping &#8594;
        </a>
        <a href="<%= request.getContextPath() %>/OrdersServlet" class="secondary-btn">
            View My Orders
        </a>
    </div>

<% } else { %>

    <div class="failure-icon">&#10005;</div>

    <h1>Order Not Confirmed</h1>

    <p class="message">
        We couldn't find a confirmed order in your session. Please review your cart or try checking out again.
    </p>

    <div class="action-group">
        <a href="<%= request.getContextPath() %>/checkout.jsp" class="home-btn">
            Back to Checkout
        </a>
        <a href="<%= request.getContextPath() %>/cart.jsp" class="secondary-btn">
            Go to Cart
        </a>
    </div>

<% } %>

</main>

</body>

</html>