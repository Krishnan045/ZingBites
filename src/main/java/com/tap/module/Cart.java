package com.tap.module;

import java.util.HashMap;


public class Cart {
	
	HashMap<Integer, CartItem> items;
	
	
	public Cart() {
	    items = new HashMap<>();
	}

	/**
	 * @return the items
	 */
	public HashMap<Integer, CartItem> getItems() {
		return items;
	}

	/**
	 * @param items the items to set
	 */
	public void setItems(HashMap<Integer, CartItem> items) {
		this.items = items;
	}

	
	
	
	public void addItems(CartItem cartItem) {
		
		// Check the HaspMap is null
		if(items==null) {
		     items = new HashMap<>();
		}
		
		//Get a menuId
		int menuId = cartItem.getMenuId();
		
		
		
		//Check the Item is already Exist 
		if(items.containsKey(menuId))
		{
			
			CartItem existingItem  = items.get(menuId);
			
			existingItem.setQuantity(existingItem.getQuantity()+ cartItem.getQuantity());
		}
		else {
			items.put(menuId, cartItem);
		}

		
	}

	

	public void updateItems(CartItem cartItem) {
		
		//Get a menuId
		int menuId = cartItem.getMenuId();
		
		
		
		if (items.containsKey(menuId)) {
			items.put(menuId, cartItem);
		}
		
	}

	public void deleteItems(int menuId) {
		
		
		if(items !=null && items.containsKey(menuId)) {
		    items.remove(menuId);	
		}
		
	}
	
	

}
