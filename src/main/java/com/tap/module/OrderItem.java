package com.tap.module;

public class OrderItem {
	
	// 1.variables
	private int orderItemId;
	private int orderId;
	private int menuId;
	private int quantity;
	private float totalPrice;
	

	// 2.Zero Parameter Constructor
	public OrderItem() {

	}
	

	// 3.Parameterized Constructor
	public OrderItem(int orderItemId, int orderId, int menuId, int quantity, float totalPrice) {

		this.orderItemId = orderItemId;
		this.orderId = orderId;
		this.menuId = menuId;
		this.quantity = quantity;
		this.totalPrice = totalPrice;
	}

	
	

	// 4.setter and getters
	public int getOrderItemId() {
		return orderItemId;
	}


	public void setOrderItemId(int orderItemId) {
		this.orderItemId = orderItemId;
	}


	public int getOrderId() {
		return orderId;
	}


	public void setOrderId(int orderId) {
		this.orderId = orderId;
	}


	public int getMenuId() {
		return menuId;
	}


	public void setMenuId(int menuId) {
		this.menuId = menuId;
	}


	public int getQuantity() {
		return quantity;
	}


	public void setQuantity(int quantity) {
		this.quantity = quantity;
	}


	public float getTotalPrice() {
		return totalPrice;
	}


	public void setTotalPrice(float totalPrice) {
		this.totalPrice = totalPrice;
	}
	

	
      
}
