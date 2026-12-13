package com.tap.daoimplementation;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.tap.dao.AdminOrderDao;
import com.tap.module.AdminOrder;
import com.tap.utility.DBconnection;

public class AdminOrderDaoImpl implements AdminOrderDao {

    @Override
    public List<AdminOrder> getAllOrders(String search, String dateFilter) {

        List<AdminOrder> orderList = new ArrayList<>();

        StringBuilder sql = new StringBuilder(
                "SELECT " +
                "o.orderId, " +
                "u.name AS customerName, " +
                "r.name AS restaurantName, " +
                "o.orderDate, " +
                "o.totalAmount, " +
                "o.paymentMethod, " +
                "o.status " +
                "FROM `order` o " +
                "JOIN `user` u ON o.id = u.id " +
                "LEFT JOIN restaurant r ON o.restaurantId = r.restaurantId "
            );

        boolean hasSearch = search != null && !search.trim().isEmpty();

        if (hasSearch) {
            sql.append(
                "WHERE (CAST(o.orderId AS CHAR) LIKE ? " +
                "OR u.name LIKE ? " +
                "OR r.name LIKE ?) "
            );
        }

        if ("today".equalsIgnoreCase(dateFilter)) {
            sql.append(hasSearch ? "AND " : "WHERE ");
            sql.append("DATE(o.orderDate) = CURDATE() ");
        } else if ("week".equalsIgnoreCase(dateFilter)) {
            sql.append(hasSearch ? "AND " : "WHERE ");
            sql.append("YEARWEEK(o.orderDate, 1) = YEARWEEK(CURDATE(), 1) ");
        } else if ("month".equalsIgnoreCase(dateFilter)) {
            sql.append(hasSearch ? "AND " : "WHERE ");
            sql.append("YEAR(o.orderDate) = YEAR(CURDATE()) " +
                       "AND MONTH(o.orderDate) = MONTH(CURDATE()) ");
        }

        sql.append("ORDER BY o.orderDate DESC");

        try (Connection con = DBconnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql.toString())) {

            if (hasSearch) {
                String value = "%" + search.trim() + "%";
                ps.setString(1, value);
                ps.setString(2, value);
                ps.setString(3, value);
            }

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    AdminOrder order = new AdminOrder();
                    order.setOrderId(rs.getInt("orderId"));
                    order.setCustomerName(rs.getString("customerName"));
                    order.setRestaurantName(rs.getString("restaurantName"));
                    order.setOrderDate(rs.getTimestamp("orderDate"));
                    order.setTotalAmount(rs.getBigDecimal("totalAmount"));
                    order.setPaymentMethod(rs.getString("paymentMethod"));
                    order.setStatus(rs.getString("status"));
                    orderList.add(order);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return orderList;
    }

    @Override
    public boolean updateOrderStatus(int orderId, String status) {
        String sql = "UPDATE `order` SET status = ? WHERE orderId = ?";

        try (Connection con = DBconnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, status);
            ps.setInt(2, orderId);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
}