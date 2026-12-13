package com.tap.dao;

import java.util.List;
import com.tap.module.Menu;

public interface AdminMenuDao {

    List<Menu> getAllMenuItems();

    boolean addMenuItem(Menu menu);
    
    List<Menu> getMenuByRestaurantId(int restaurantId);

}