package com.tap.daoimplementation;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.tap.dao.OrderItemDAO;
import com.tap.module.OrderItem;
import com.tap.utility.DBconnection;

public class OrderItemDaoImpl implements OrderItemDAO {

	private static final String INSERT_ORDER_ITEM_QUERY = "INSERT INTO `orderitem` (`orderId`, `menuId`, `quantity`, `itemTotal`) VALUES (?, ?, ?, ?)";

	private static final String GET_ORDER_ITEM_QUERY = "SELECT * FROM `orderitem` WHERE `orderItemId`=?";

	private static final String UPDATE_ORDER_ITEM_QUERY = "UPDATE `orderitem` SET `menuId`=?, `quantity`=?, `itemTotal`=? WHERE `orderItemId`=?";

	private static final String DELETE_ORDER_ITEM_QUERY = "DELETE FROM `orderitem` WHERE `orderItemId`=?";

	private static final String GET_ALL_ORDER_ITEM_QUERY = "SELECT * FROM `orderitem`";

	@Override
	public void addOrderItems(OrderItem orderItem) {

		try (Connection connection = DBconnection.getConnection();
				PreparedStatement preparedStatement = connection.prepareStatement(INSERT_ORDER_ITEM_QUERY)) {

			preparedStatement.setInt(1, orderItem.getOrderId());
			preparedStatement.setInt(2, orderItem.getMenuId());
			preparedStatement.setInt(3, orderItem.getQuantity());
			preparedStatement.setFloat(4, orderItem.getTotalPrice());

			preparedStatement.executeUpdate();

		} catch (SQLException e) {
			e.printStackTrace();
		}
	}

	
	
	public void addOrderItems(Connection connection, OrderItem orderItem)
	        throws SQLException {

	    try (PreparedStatement preparedStatement =
	            connection.prepareStatement(INSERT_ORDER_ITEM_QUERY)) {

	        preparedStatement.setInt(1, orderItem.getOrderId());
	        preparedStatement.setInt(2, orderItem.getMenuId());
	        preparedStatement.setInt(3, orderItem.getQuantity());
	        preparedStatement.setFloat(4, orderItem.getTotalPrice());

	        int rows = preparedStatement.executeUpdate();

	        if (rows == 0) {
	            throw new SQLException("Order item insertion failed.");
	        }
	    }
	}
	
	
	
	@Override
	public OrderItem getOrderItem(int orderItemId) {

		OrderItem orderItem = null;

		try (Connection connection = DBconnection.getConnection();
				PreparedStatement preparedStatement = connection.prepareStatement(GET_ORDER_ITEM_QUERY)) {

			preparedStatement.setInt(1, orderItemId);

			try (ResultSet res = preparedStatement.executeQuery()) {

				if (res.next()) {

					int orderId = res.getInt("orderId");
					int menuId = res.getInt("menuId");
					int quantity = res.getInt("quantity");
					float totalPrice = res.getFloat("itemTotal");

					orderItem = new OrderItem(orderItemId, orderId, menuId, quantity, totalPrice);
				}
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return orderItem;
	}

	@Override
	public void updateOrderItem(OrderItem orderitem) {

		try (Connection connection = DBconnection.getConnection();
				PreparedStatement preparedStatement = connection.prepareStatement(UPDATE_ORDER_ITEM_QUERY)) {

			preparedStatement.setInt(1, orderitem.getMenuId());
			preparedStatement.setInt(2, orderitem.getQuantity());
			preparedStatement.setFloat(3, orderitem.getTotalPrice());
			preparedStatement.setInt(4, orderitem.getOrderItemId());

			preparedStatement.executeUpdate();

		} catch (SQLException e) {
			e.printStackTrace();
		}
	}

	@Override
	public void deleteOrderItem(int orderItemId) {

		try (Connection connection = DBconnection.getConnection();
				PreparedStatement preparedStatement = connection.prepareStatement(DELETE_ORDER_ITEM_QUERY)) {

			preparedStatement.setInt(1, orderItemId);

			preparedStatement.executeUpdate();

		} catch (SQLException e) {
			e.printStackTrace();
		}
	}

	@Override
	public List<OrderItem> getAllOrderItem() {

		OrderItem orderItem;

		ArrayList<OrderItem> orderList = new ArrayList<OrderItem>();

		try (Connection connection = DBconnection.getConnection();
				Statement statement = connection.createStatement();
				ResultSet res = statement.executeQuery(GET_ALL_ORDER_ITEM_QUERY)) {

			while (res.next()) {

				int orderItemId = res.getInt("orderItemId");
				int orderId = res.getInt("orderId");
				int menuId = res.getInt("menuId");
				int quantity = res.getInt("quantity");
				float totalPrice = res.getFloat("itemTotal");

				orderItem = new OrderItem(orderItemId, orderId, menuId, quantity, totalPrice);

				orderList.add(orderItem);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return orderList;
	}

}
