package com.tap.module;

import java.math.BigDecimal;

public class CartItem {

	private int menuId;
	private int restaurantId;
	private String itemName;
	private int quantity;
	private BigDecimal price;
	private String imagePath;

	public CartItem() {
		// TODO Auto-generated constructor stub
	}

	public CartItem(int menuId, int restaurantId, String itemName, int quantity, BigDecimal price, String imagePath) {

		this.menuId = menuId;
		this.restaurantId = restaurantId;
		this.itemName = itemName;
		this.quantity = quantity;
		this.price = price;
		this.imagePath = imagePath;
	}

	public int getMenuId() {
		return menuId;
	}

	public void setMenuId(int menuId) {
		this.menuId = menuId;
	}

	public int getRestaurantId() {
		return restaurantId;
	}

	public void setRestaurantId(int restaurantId) {
		this.restaurantId = restaurantId;
	}

	public String getItemName() {
		return itemName;
	}

	public void setItemName(String itemName) {
		this.itemName = itemName;
	}

	public int getQuantity() {
		return quantity;
	}

	public void setQuantity(int quantity) {
		this.quantity = quantity;
	}

	public BigDecimal getPrice() {
		return price;
	}

	public void setPrice(BigDecimal price) {
		this.price = price;
	}

	public String getImagePath() {
		return imagePath;
	}

	public void setImagePath(String imagePath) {
		this.imagePath = imagePath;
	}

	@Override
	public String toString() {
		return "CartItem [menuId=" + menuId + ", restaurantId=" + restaurantId + ", itemName=" + itemName
				+ ", quantity=" + quantity + ", price=" + price + "]";
	}

}
