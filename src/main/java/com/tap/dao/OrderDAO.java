package com.tap.dao;

import java.util.List;
import com.tap.module.Order;

public interface OrderDAO {

    public int addOrder(Order order);

    public Order getOrder(int orderId);

    public void updateOrder(Order order);

    public void deleteOrder(int orderId);

    public List<Order> getALLOrder();
    
    public List<Order> getOrdersByUserId(int userId);

}