package com.tap.dao;

import java.util.List;

import com.tap.module.OrderItem;

public interface OrderItemDAO {

	public void addOrderItems(OrderItem orderItem);

	public OrderItem getOrderItem(int orderItemId);

	public void updateOrderItem(OrderItem orderItem);

	public void deleteOrderItem(int orderItemId);

	public List<OrderItem> getAllOrderItem();

}
