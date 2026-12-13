package com.tap.dao;

import java.util.List;
import com.tap.module.AdminRestaurant;

public interface AdminRestaurantDao {

    List<AdminRestaurant> getAllRestaurants();

    boolean addRestaurant(AdminRestaurant restaurant);
}