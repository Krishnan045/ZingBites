package com.tap.daoimplementation;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import java.util.List;


import com.tap.dao.OrderDAO;
import com.tap.module.Order;
import com.tap.utility.DBconnection;

public class OrderDaoImpl implements OrderDAO {
	
	private static final String INSERT_ORDER_QUERY ="INSERT INTO `order` (`id`, `restaurantId`, `orderDate`, `totalAmount`, `status`, `paymentMethod`) VALUES (?, ?, ?, ?, ?, ?)";
	private static final String GET_ORDER_QUERY ="SELECT * FROM `order` WHERE `orderId` = ?";
	private static final String UPDATE_ORDER_QUERY ="UPDATE `order` SET `id`=?, `restaurantId`=?, `orderDate`=?, `totalAmount`=?, `status`=?, `paymentMethod`=? WHERE `orderId`=?";
	public static final String DELETE_ORDER_QUERY="DELETE FROM `order` WHERE `orderId`=?";
	private static final String GET_ALL_ORDER_QUERY ="SELECT * FROM `order`";
	private static final String GET_ORDERS_BY_USER_ID ="SELECT * FROM `order` WHERE `id` = ? ORDER BY `orderDate` DESC";

	
	
	@Override
	public int addOrder(Order order) {

	    int generatedOrderId = -1;

	    try (Connection connection = DBconnection.getConnection();
	         PreparedStatement preparedStatement =
	             connection.prepareStatement(
	                 INSERT_ORDER_QUERY,
	                 Statement.RETURN_GENERATED_KEYS
	             )) {

	        preparedStatement.setInt(1, order.getUserId());
	        preparedStatement.setInt(2, order.getRestaurantId());
	        preparedStatement.setDate(3, order.getOrderDate());
	        preparedStatement.setFloat(4, order.getTotalAmount());
	        preparedStatement.setString(5, order.getStatus());
	        preparedStatement.setString(6, order.getPaymentMode());

	        int rows = preparedStatement.executeUpdate();

	        if (rows > 0) {
	            try (ResultSet res = preparedStatement.getGeneratedKeys()) {
	                if (res.next()) {
	                    generatedOrderId = res.getInt(1);
	                }
	            }
	        }

	    } catch (SQLException e) {
	        e.printStackTrace();
	    }

	    return generatedOrderId;
	}
	
	
	public int addOrder(Connection connection, Order order) throws SQLException {

	    int generatedOrderId = -1;

	    try (PreparedStatement preparedStatement =
	            connection.prepareStatement(
	                    INSERT_ORDER_QUERY,
	                    Statement.RETURN_GENERATED_KEYS)) {

	        preparedStatement.setInt(1, order.getUserId());
	        preparedStatement.setInt(2, order.getRestaurantId());
	        preparedStatement.setDate(3, order.getOrderDate());
	        preparedStatement.setFloat(4, order.getTotalAmount());
	        preparedStatement.setString(5, order.getStatus());
	        preparedStatement.setString(6, order.getPaymentMode());

	        int rows = preparedStatement.executeUpdate();

	        if (rows > 0) {
	            try (ResultSet res = preparedStatement.getGeneratedKeys()) {
	                if (res.next()) {
	                    generatedOrderId = res.getInt(1);
	                }
	            }
	        }
	    }

	    if (generatedOrderId == -1) {
	        throw new SQLException("Order insertion failed.");
	    }

	    return generatedOrderId;
	}
	
	
	
	
	@Override
	public Order getOrder(int orderId) {

	    Order order = null;

	    try (Connection connection = DBconnection.getConnection();
	         PreparedStatement preparedStatement =connection.prepareStatement(GET_ORDER_QUERY)) {

	        preparedStatement.setInt(1, orderId);

	        try (ResultSet res = preparedStatement.executeQuery()) {

	            if (res.next()) {

	                int userId = res.getInt("id");
	                int restaurantId = res.getInt("restaurantId");
	                Date orderDate = res.getDate("orderDate");
	                float totalAmount = res.getFloat("totalAmount");
	                String status = res.getString("status");
	                String paymentMode = res.getString("paymentMethod");

	                order = new Order(
	                    orderId, userId, restaurantId,
	                    orderDate, totalAmount, status, paymentMode
	                );
	            }
	        }

	    } catch (SQLException e) {
	        e.printStackTrace();
	    }

	    return order;
	}
	
	
	
	
	@Override
	public void updateOrder(Order order) {

	    try (Connection connection = DBconnection.getConnection();
	         PreparedStatement preparedStatement =
	             connection.prepareStatement(UPDATE_ORDER_QUERY)) {

	        preparedStatement.setInt(1, order.getUserId());
	        preparedStatement.setInt(2, order.getRestaurantId());
	        preparedStatement.setDate(3, order.getOrderDate());
	        preparedStatement.setFloat(4, order.getTotalAmount());
	        preparedStatement.setString(5, order.getStatus());
	        preparedStatement.setString(6, order.getPaymentMode());
	        preparedStatement.setInt(7, order.getOrderId());

	        preparedStatement.executeUpdate();

	    } catch (SQLException e) {
	        e.printStackTrace();
	    }
	}
	
	
	
	
	
	

	@Override
	public void deleteOrder(int orderId) {
		  
		  try(Connection connection = DBconnection.getConnection();
			 PreparedStatement preparedStatement = connection.prepareStatement(DELETE_ORDER_QUERY);) {
			
			  
			  preparedStatement.setInt(1, orderId);
			  
			  preparedStatement.executeUpdate();
			 
		} 
		  catch (SQLException e) {
			e.printStackTrace();
		}

		
	}
	
	
	
	
	
	
	
	
	
	
	@Override
	public List<Order> getALLOrder() {

		Order order = null;


		ArrayList<Order> orderList = new ArrayList<Order>();

		try (Connection connection = DBconnection.getConnection();
				Statement statement = connection.createStatement();
				ResultSet res = statement.executeQuery(GET_ALL_ORDER_QUERY);) {

			while (res.next()) {

				int orderId = res.getInt("orderId");
				int userId = res.getInt("id");
				int restaurantId = res.getInt("restaurantId");
				Date orderDate = res.getDate("orderDate");
				float totalAmount = res.getFloat("totalAmount");
				String status = res.getString("status");
				String paymentMode = res.getString("paymentMethod");

				order = new Order(
				    orderId, userId, restaurantId,
				    orderDate, totalAmount, status, paymentMode
				);

				orderList.add(order);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return orderList;
	}
	
	
	
	
	@Override
	public List<Order> getOrdersByUserId(int userId) {

	    List<Order> orders = new ArrayList<>();

	    try (Connection connection = DBconnection.getConnection();
	         PreparedStatement ps =
	             connection.prepareStatement(GET_ORDERS_BY_USER_ID)) {

	        ps.setInt(1, userId);

	        try (ResultSet rs = ps.executeQuery()) {

	            while (rs.next()) {

	                Order order = new Order(
	                    rs.getInt("orderId"),
	                    rs.getInt("id"),
	                    rs.getInt("restaurantId"),
	                    rs.getDate("orderDate"),
	                    rs.getFloat("totalAmount"),
	                    rs.getString("status"),
	                    rs.getString("paymentMethod")
	                );

	                orders.add(order);
	            }
	        }

	    } catch (SQLException e) {
	        e.printStackTrace();
	    }

	    return orders;
	}

}
