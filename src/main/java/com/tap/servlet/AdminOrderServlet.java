package com.tap.servlet;

import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.List;

import com.tap.dao.AdminOrderDao;
import com.tap.daoimplementation.AdminOrderDaoImpl;
import com.tap.module.AdminOrder;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/adminOrders")
public class AdminOrderServlet extends HttpServlet {

    private AdminOrderDao orderDao;

    @Override
    public void init() throws ServletException {
        orderDao = new AdminOrderDaoImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String search = request.getParameter("search");
        String dateFilter = request.getParameter("dateFilter");

        if (dateFilter == null || dateFilter.trim().isEmpty()) {
            dateFilter = "all";
        }

        List<AdminOrder> orderList = orderDao.getAllOrders(search, dateFilter);

        request.setAttribute("orderList", orderList);
        request.setAttribute("search", search != null ? search : "");
        request.setAttribute("dateFilter", dateFilter);

        request.getRequestDispatcher("/admin/orders.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String orderIdParam = request.getParameter("orderId");
        String status = request.getParameter("status");

        if (orderIdParam != null && status != null && !status.trim().isEmpty()) {
            try {
                int orderId = Integer.parseInt(orderIdParam.trim());
                boolean updated = orderDao.updateOrderStatus(orderId, status.trim().toLowerCase());
                request.getSession().setAttribute(
                        "orderUpdateMsg",
                        updated
                                ? "Order #" + orderId + " status updated to " + status.trim().toLowerCase() + "."
                                : "Could not update Order #" + orderId + "."
                );
            } catch (NumberFormatException e) {
                request.getSession().setAttribute("orderUpdateMsg", "Invalid order ID.");
            }
        }

        String search = request.getParameter("search");
        String dateFilter = request.getParameter("dateFilter");

        StringBuilder redirectUrl = new StringBuilder(request.getContextPath() + "/adminOrders");
        boolean hasQuery = false;

        if (search != null && !search.trim().isEmpty()) {
            redirectUrl.append(hasQuery ? "&" : "?")
                       .append("search=")
                       .append(URLEncoder.encode(search.trim(), StandardCharsets.UTF_8));
            hasQuery = true;
        }
        if (dateFilter != null && !dateFilter.trim().isEmpty() && !"all".equalsIgnoreCase(dateFilter.trim())) {
            redirectUrl.append(hasQuery ? "&" : "?")
                       .append("dateFilter=")
                       .append(URLEncoder.encode(dateFilter.trim(), StandardCharsets.UTF_8));
        }

        if (!response.isCommitted()) {
            response.sendRedirect(redirectUrl.toString());
        }
    }
}