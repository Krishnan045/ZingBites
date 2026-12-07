
package com.tap.servlet;

import java.io.IOException;
import java.math.BigDecimal;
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

        System.out.println("==================================");
        System.out.println("OrderServlet doPost() called");
        System.out.println("Request URI: " + req.getRequestURI());

        HttpSession session = req.getSession();

        // 1. Check login
        User user = (User) session.getAttribute("loggedInUser");

        if (user == null) {
            System.out.println("User is not logged in.");

            session.setAttribute("redirectAfterLogin", "checkout.jsp");
            resp.sendRedirect(req.getContextPath() + "/login.html");
            return;
        }

        System.out.println("Logged-in User ID: " + user.getUserId());

        // 2. Retrieve cart
        Cart cart = (Cart) session.getAttribute("cart");

        if (cart == null || cart.getItems().isEmpty()) {
            System.out.println("Cart is empty.");

            session.setAttribute("orderError", "Your cart is empty.");
            resp.sendRedirect(req.getContextPath() + "/cart.jsp");
            return;
        }

        System.out.println("Cart Items Count: " + cart.getItems().size());

        // 3. Retrieve payment method
        String selectedPayment = req.getParameter("paymentMethod");
        String paymentMethod;

        System.out.println("Selected Payment: " + selectedPayment);

        if ("CARD".equals(selectedPayment)) {
            paymentMethod = "card";
        } else if ("UPI".equals(selectedPayment)) {
            paymentMethod = "upi";
        } else if ("COD".equals(selectedPayment)) {
            paymentMethod = "cash";
        } else {
            System.out.println("Invalid payment method.");

            session.setAttribute("orderError",
                    "Please select a payment method.");

            resp.sendRedirect(req.getContextPath() + "/checkout.jsp");
            return;
        }

        // 4. Calculate subtotal and restaurant ID
        BigDecimal subTotal = BigDecimal.ZERO;
        int restaurantId = -1;

        for (CartItem cartItem : cart.getItems().values()) {

            System.out.println("Menu ID: " + cartItem.getMenuId());
            System.out.println("Item Name: " + cartItem.getItemName());
            System.out.println("Price: " + cartItem.getPrice());
            System.out.println("Quantity: " + cartItem.getQuantity());

            if (cartItem.getQuantity() <= 0 || cartItem.getPrice() == null) {
                System.out.println("Invalid cart item.");

                session.setAttribute("orderError", "Invalid cart item.");
                resp.sendRedirect(req.getContextPath() + "/checkout.jsp");
                return;
            }

            if (restaurantId == -1) {
                restaurantId = cartItem.getRestaurantId();

            } else if (restaurantId != cartItem.getRestaurantId()) {

                System.out.println("Multiple restaurants found in cart.");

                session.setAttribute("orderError",
                        "Please order from one restaurant at a time.");

                resp.sendRedirect(req.getContextPath() + "/cart.jsp");
                return;
            }

            BigDecimal itemTotal = cartItem.getPrice()
                    .multiply(BigDecimal.valueOf(cartItem.getQuantity()));

            subTotal = subTotal.add(itemTotal);
        }

        System.out.println("Subtotal: " + subTotal);
        System.out.println("Restaurant ID: " + restaurantId);

        // 5. Calculate final amount
        BigDecimal cgst = subTotal.multiply(new BigDecimal("0.025"))
                .setScale(2, BigDecimal.ROUND_HALF_UP);

        BigDecimal sgst = subTotal.multiply(new BigDecimal("0.025"))
                .setScale(2, BigDecimal.ROUND_HALF_UP);

        BigDecimal deliveryCharge = new BigDecimal("40.00");

        BigDecimal totalAmount = subTotal.add(cgst)
                .add(sgst).add(deliveryCharge);

        System.out.println("CGST: " + cgst);
        System.out.println("SGST: " + sgst);
        System.out.println("Delivery Charge: " + deliveryCharge);
        System.out.println("Total Amount: " + totalAmount);

        // 6. Prepare DAO objects
        OrderDaoImpl orderDao = new OrderDaoImpl();
        OrderItemDaoImpl orderItemDao = new OrderItemDaoImpl();

        Connection connection = null;

        try {

            // 7. Database connection
            System.out.println("Connecting to database...");

            connection = DBconnection.getConnection();

            if (connection == null) {
                throw new SQLException("Database connection failed.");
            }

            System.out.println("Database connected successfully.");

            // 8. Start transaction
            connection.setAutoCommit(false);

            System.out.println("Transaction started.");

            // 9. Create Order object
            Order order = new Order();

            order.setUserId(user.getUserId());
            order.setRestaurantId(restaurantId);
            order.setOrderDate(new Date(System.currentTimeMillis()));
            order.setTotalAmount(totalAmount.floatValue());
            order.setStatus("pending");
            order.setPaymentMode(paymentMethod);

            // 10. Insert order and retrieve generated ID
            System.out.println("Inserting order...");

            int orderId = orderDao.addOrder(connection, order);

            System.out.println("Generated Order ID: " + orderId);

            // 11. Insert all cart items
            for (Map.Entry<Integer, CartItem> entry :
                    cart.getItems().entrySet()) {

                CartItem cartItem = entry.getValue();

                BigDecimal itemTotal = cartItem.getPrice()
                        .multiply(BigDecimal.valueOf(cartItem.getQuantity()));

                OrderItem orderItem = new OrderItem();

                orderItem.setOrderId(orderId);
                orderItem.setMenuId(cartItem.getMenuId());
                orderItem.setQuantity(cartItem.getQuantity());
                orderItem.setTotalPrice(itemTotal.floatValue());

                System.out.println("Inserting Order Item:");
                System.out.println("Order ID: " + orderId);
                System.out.println("Menu ID: " + cartItem.getMenuId());
                System.out.println("Quantity: " + cartItem.getQuantity());
                System.out.println("Item Total: " + itemTotal);

                orderItemDao.addOrderItems(connection, orderItem);
            }

            // 12. Commit transaction
            connection.commit();

            System.out.println("Order transaction committed successfully.");
            System.out.println("Generated Order ID: " + orderId);

            // 13. Store actual order details in session
            session.setAttribute("orderId", orderId);
            session.setAttribute("totalAmount", totalAmount);

            session.removeAttribute("cart");

            System.out.println("Order details stored in session.");
            System.out.println("Cart cleared successfully.");

            // 14. Redirect to success page
            System.out.println("Redirecting to order.jsp");

            resp.sendRedirect(req.getContextPath() + "/order.jsp");
            return;

        } catch (SQLException e) {

            // Rollback if any insertion fails
            System.out.println("DATABASE ERROR OCCURRED:");

            e.printStackTrace();

            if (connection != null) {
                try {
                    connection.rollback();
                    System.out.println("Transaction rolled back.");
                } catch (SQLException rollbackException) {
                    rollbackException.printStackTrace();
                }
            }

            session.setAttribute("orderError",
                    "Unable to place your order. Please try again.");

            resp.sendRedirect(req.getContextPath() + "/checkout.jsp");

        } finally {

            if (connection != null) {
                try {
                    connection.setAutoCommit(true);
                    connection.close();

                    System.out.println("Database connection closed.");

                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }

            System.out.println("OrderServlet execution completed.");
            System.out.println("==================================");
        }
    }
}
