package com.tap.dao;

import java.util.List;

import com.tap.module.Menu;

public interface MenuDAO {

    void addMenu(Menu menu);

    Menu getMenu(int menuId);

    List<Menu> getAllMenu();

    List<Menu> getMenuByRestaurantId(int restaurantId);

    void updateMenu(Menu menu);

    void deleteMenu(int menuId);
}