package com.tap.servlet;

import java.io.IOException;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.sql.Connection;
import java.sql.Date;
import java.sql.SQLException;
import java.util.Map;

import com.tap.daoimplementation.OrderDaoImpl;
import com.tap.daoimplementation.OrderItemDaoImpl;
import com.tap.module.Cart;
import com.tap.module.CartItem;
import com.tap.module.Order;
import com.tap.module.OrderItem;
import com.tap.module.User;
import com.tap.utility.DBconnection;


import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/OrderServlet")
public class OrderServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();

        // 1. Check whether user is logged in
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null) {
            session.setAttribute("redirectAfterLogin", "checkout.jsp");
            resp.sendRedirect(req.getContextPath() + "/login.html");
            return;
        }

        // 2. Retrieve cart
        Cart cart = (Cart) session.getAttribute("cart");
        if (cart == null || cart.getItems().isEmpty()) {
            session.setAttribute("orderError", "Your cart is empty.");
            resp.sendRedirect(req.getContextPath() + "/cart.jsp");
            return;
        }

        // 3. Validate delivery details
        String fullName = req.getParameter("fullName");
        String phone = req.getParameter("phone");
        String address = req.getParameter("address");

        if (fullName == null || fullName.trim().isEmpty()
                || phone == null || phone.trim().isEmpty()
                || address == null || address.trim().isEmpty()) {
            session.setAttribute("orderError", "Please complete all delivery details.");
            resp.sendRedirect(req.getContextPath() + "/checkout.jsp");
            return;
        }

        // 4. Retrieve & validate payment method (CARD, UPI, COD)
        String selectedPayment = req.getParameter("paymentMethod");
        String paymentMethod;

        if ("CARD".equalsIgnoreCase(selectedPayment)) {
            paymentMethod = "card";
        } else if ("UPI".equalsIgnoreCase(selectedPayment)) {
            paymentMethod = "upi";
        } else if ("COD".equalsIgnoreCase(selectedPayment)) {
            paymentMethod = "cash";
        } else {
            session.setAttribute("orderError", "Please select a valid payment method (Card, UPI, or Cash on Delivery).");
            resp.sendRedirect(req.getContextPath() + "/checkout.jsp");
            return;
        }

        // 5. Verify Razorpay payment for CARD / UPI orders
        String razorpayPaymentId = req.getParameter("razorpayPaymentId");
        String orderStatus;

        if ("cash".equals(paymentMethod)) {
            orderStatus = "pending";
        } else {
            if (razorpayPaymentId == null || razorpayPaymentId.trim().isEmpty()) {
                session.setAttribute("orderError", "Online payment was not completed. Please try again.");
                resp.sendRedirect(req.getContextPath() + "/checkout.jsp");
                return;
            }
            orderStatus = "paid";
        }

        // 6. Calculate subtotal & verify single restaurant
        BigDecimal subTotal = BigDecimal.ZERO;
        int restaurantId = -1;

        for (CartItem cartItem : cart.getItems().values()) {
            if (cartItem.getQuantity() <= 0 || cartItem.getPrice() == null) {
                session.setAttribute("orderError", "Invalid cart item.");
                resp.sendRedirect(req.getContextPath() + "/checkout.jsp");
                return;
            }

            if (restaurantId == -1) {
                restaurantId = cartItem.getRestaurantId();
            } else if (restaurantId != cartItem.getRestaurantId()) {
                session.setAttribute("orderError", "Please order from one restaurant at a time.");
                resp.sendRedirect(req.getContextPath() + "/cart.jsp");
                return;
            }

            BigDecimal itemTotal = cartItem.getPrice()
                    .multiply(BigDecimal.valueOf(cartItem.getQuantity()));
            subTotal = subTotal.add(itemTotal);
        }

        // 7. Calculate taxes, delivery fee, and final total
        BigDecimal cgst = subTotal.multiply(new BigDecimal("0.025")).setScale(2, RoundingMode.HALF_UP);
        BigDecimal sgst = subTotal.multiply(new BigDecimal("0.025")).setScale(2, RoundingMode.HALF_UP);
        BigDecimal deliveryCharge = new BigDecimal("40.00");
        BigDecimal totalAmount = subTotal.add(cgst).add(sgst).add(deliveryCharge);

        // 8. Save order & order items in a database transaction
        OrderDaoImpl orderDao = new OrderDaoImpl();
        OrderItemDaoImpl orderItemDao = new OrderItemDaoImpl();
        Connection connection = null;

        try {
            connection = DBconnection.getConnection();
            if (connection == null) {
                throw new SQLException("Database connection failed.");
            }

            connection.setAutoCommit(false);

            Order order = new Order();
            order.setUserId(user.getUserId());
            order.setRestaurantId(restaurantId);
            order.setOrderDate(new Date(System.currentTimeMillis()));
            order.setTotalAmount(totalAmount.floatValue());
            order.setStatus(orderStatus);
            order.setPaymentMode(paymentMethod);

            int orderId = orderDao.addOrder(connection, order);

            for (Map.Entry<Integer, CartItem> entry : cart.getItems().entrySet()) {
                CartItem cartItem = entry.getValue();
                BigDecimal itemTotal = cartItem.getPrice()
                        .multiply(BigDecimal.valueOf(cartItem.getQuantity()));

                OrderItem orderItem = new OrderItem();
                orderItem.setOrderId(orderId);
                orderItem.setMenuId(cartItem.getMenuId());
                orderItem.setQuantity(cartItem.getQuantity());
                orderItem.setTotalPrice(itemTotal.floatValue());

                orderItemDao.addOrderItems(connection, orderItem);
            }

            connection.commit();

           

            // 10. Store order details in session & clear cart
            session.setAttribute("orderId", orderId);
            session.setAttribute("totalAmount", totalAmount);
            session.setAttribute("paymentMethod", paymentMethod);
            session.setAttribute("deliveryAddress", address.trim());
            session.setAttribute("deliveryPhone", phone.trim());
            session.removeAttribute("cart");
            
            
            session.setAttribute("orderSuccessMessage", "Order placed! Your order #" + orderId + " has been confirmed.");
            resp.sendRedirect(req.getContextPath() + "/success.jsp");

           

        } catch (SQLException e) {
            e.printStackTrace();
            if (connection != null) {
                try {
                    connection.rollback();
                } catch (SQLException rollbackException) {
                    rollbackException.printStackTrace();
                }
            }
            session.setAttribute("orderError", "Unable to place your order. Please try again.");
            resp.sendRedirect(req.getContextPath() + "/checkout.jsp");

        } finally {
            if (connection != null) {
                try {
                    connection.setAutoCommit(true);
                    connection.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        }
    }
}