package com.tap.dao;

import java.util.List;

import com.tap.module.Restaurant;


public interface RestaurantDAO {

    void addRestaurant(Restaurant restaurant);

    Restaurant getRestaurant(int restaurantId);

    List<Restaurant> getAllRestaurant();

    void updateRestaurant(Restaurant restaurant);

    void deleteRestaurant(int restaurantId);
}

