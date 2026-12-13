package com.tap.dao;

import java.util.List;
import com.tap.module.AdminOrder;

public interface AdminOrderDao {
	
    List<AdminOrder> getAllOrders(String search, String dateFilter);
    
    boolean updateOrderStatus(int orderId, String status);
}