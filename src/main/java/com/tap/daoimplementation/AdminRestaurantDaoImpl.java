package com.tap.daoimplementation;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.tap.dao.AdminRestaurantDao;
import com.tap.module.AdminRestaurant;
import com.tap.utility.DBconnection;

public class AdminRestaurantDaoImpl implements AdminRestaurantDao {

	@Override
	public List<AdminRestaurant> getAllRestaurants() {

		List<AdminRestaurant> restaurants = new ArrayList<>();

		String query = "SELECT * FROM restaurant ORDER BY restaurantId DESC";

		try (Connection con = DBconnection.getConnection();
				PreparedStatement ps = con.prepareStatement(query);
				ResultSet rs = ps.executeQuery()) {

			while (rs.next()) {

				AdminRestaurant restaurant = new AdminRestaurant();

				restaurant.setRestaurantId(rs.getInt("restaurantId"));
				restaurant.setName(rs.getString("name"));
				restaurant.setCusineType(rs.getString("cusineType"));
				restaurant.setDeliveryTime(rs.getString("deliveryTime"));
				restaurant.setAddress(rs.getString("address"));
				restaurant.setRating(rs.getDouble("rating"));
				restaurant.setActive(rs.getBoolean("isActive"));
				restaurant.setPhone(rs.getString("phone"));
				restaurant.setImagePath(rs.getString("imagePath"));

				restaurants.add(restaurant);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return restaurants;
	}

	@Override
	public boolean addRestaurant(AdminRestaurant restaurant) {

		String query = "INSERT INTO restaurant "
				+ "(name, cusineType, deliveryTime, address, rating, isActive, phone, imagePath) "
				+ "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

		try (Connection con = DBconnection.getConnection(); PreparedStatement ps = con.prepareStatement(query)) {

			ps.setString(1, restaurant.getName());
			ps.setString(2, restaurant.getCusineType());
			ps.setString(3, restaurant.getDeliveryTime());
			ps.setString(4, restaurant.getAddress());
			ps.setDouble(5, restaurant.getRating());
			ps.setBoolean(6, restaurant.isActive());
			ps.setString(7, restaurant.getPhone());
			ps.setString(8, restaurant.getImagePath());

			return ps.executeUpdate() > 0;

		} catch (Exception e) {
			e.printStackTrace();
		}

		return false;
	}
}