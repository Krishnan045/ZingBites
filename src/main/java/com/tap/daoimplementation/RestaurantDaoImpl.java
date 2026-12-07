//	private String name;
//	private String address;
//	private String phone;
//	private int rating;
//	private String cusineType;
//	private boolean isActive;
//	private String eta;
//	private String adminUser;
//	private String imagePath;
//	


package com.tap.daoimplementation;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.tap.dao.RestaurantDAO;
import com.tap.module.Restaurant;

import com.tap.utility.DBconnection;

public class RestaurantDaoImpl implements RestaurantDAO {

    private static final String INSERT_RESTAURANT_QUERY =
            "INSERT INTO restaurant (name, address, phone, rating, cusineType, isActive, deliveryTime, adminUserId, imagePath) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

    private static final String GET_RESTAURANT_QUERY =
            "SELECT * FROM restaurant WHERE restaurantId = ?";

    private static final String GET_ALL_RESTAURANT_QUERY =
            "SELECT * FROM restaurant";

    private static final String UPDATE_RESTAURANT_QUERY =
            "UPDATE restaurant SET name = ?, address = ?, phone = ?, rating = ?, cusineType = ?, isActive = ?, deliveryTime = ?, adminUserId = ?, imagePath = ? WHERE restaurantId = ?";

    private static final String DELETE_RESTAURANT_QUERY =
            "DELETE FROM restaurant WHERE restaurantId = ?";

    @Override
    public void addRestaurant(Restaurant restaurant) {

        try (Connection connection = DBconnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(INSERT_RESTAURANT_QUERY)) {

            preparedStatement.setString(1, restaurant.getName());
            preparedStatement.setString(2, restaurant.getAddress());
            preparedStatement.setString(3, restaurant.getPhone());
            preparedStatement.setFloat(4, restaurant.getRating());
            preparedStatement.setString(5, restaurant.getCusineType());
            preparedStatement.setBoolean(6, restaurant.isActive());
            preparedStatement.setString(7, restaurant.getEta());
            preparedStatement.setInt(8, restaurant.getAdminUserId());
            preparedStatement.setString(9, restaurant.getImagePath());

            int rows = preparedStatement.executeUpdate();

            System.out.println(rows > 0 ? "Restaurant Added Successfully!" : "Restaurant Not Added!");

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public Restaurant getRestaurant(int restaurantId) {

        Restaurant restaurant = null;

        try (Connection connection = DBconnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(GET_RESTAURANT_QUERY)) {

            preparedStatement.setInt(1, restaurantId);

            ResultSet res = preparedStatement.executeQuery();

            while(res.next()) {
            	
            	 restaurant = getAllRestaurantfromResturant(res);
            	
            }
            
           
          

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return restaurant;
    }

    @Override
    public List<Restaurant> getAllRestaurant() {

        List<Restaurant> restaurantList = new ArrayList<>();

        try (Connection connection = DBconnection.getConnection()) {

            PreparedStatement preparedStatement =connection.prepareStatement(GET_ALL_RESTAURANT_QUERY);

            ResultSet res = preparedStatement.executeQuery();

            while (res.next()) {

                Restaurant restaurant = getAllRestaurantfromResturant(res);

                restaurantList.add(restaurant);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return restaurantList;
    }
    
    
    @Override
    public void updateRestaurant(Restaurant restaurant) {

        try (Connection connection = DBconnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(UPDATE_RESTAURANT_QUERY)) {

            preparedStatement.setString(1, restaurant.getName());
            preparedStatement.setString(2, restaurant.getAddress());
            preparedStatement.setString(3, restaurant.getPhone());
            preparedStatement.setFloat(4, restaurant.getRating());
            preparedStatement.setString(5, restaurant.getCusineType());
            preparedStatement.setBoolean(6, restaurant.isActive());
            preparedStatement.setString(7, restaurant.getEta());
            preparedStatement.setInt(8, restaurant.getAdminUserId());
            preparedStatement.setString(9, restaurant.getImagePath());
            preparedStatement.setInt(10, restaurant.getRestaurantId());

            int rows = preparedStatement.executeUpdate();

            System.out.println(rows > 0 ? "Restaurant Updated Successfully!" : "Restaurant Not Found!");

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void deleteRestaurant(int restaurantId) {

        try (Connection connection = DBconnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(DELETE_RESTAURANT_QUERY)) {

            preparedStatement.setInt(1, restaurantId);

            int rows = preparedStatement.executeUpdate();

            System.out.println(rows > 0 ? "Restaurant Deleted Successfully!" : "Restaurant Not Found!");

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
    
    
    
    public static Restaurant getAllRestaurantfromResturant(ResultSet res) throws SQLException {

    	Restaurant restaurant=null;
    	
        int restaurantId = res.getInt("restaurantId");
        String name = res.getString("name");
        String address = res.getString("address");
        String phone = res.getString("phone");
        float rating = res.getFloat("rating");
        String cusineType = res.getString("cusineType");
        boolean isActive = res.getBoolean("isActive");
        String eta = res.getString("deliveryTime");
        int adminUserId = res.getInt("adminUserId");
        String imagePath = res.getString("imagePath");

       restaurant = new Restaurant(restaurantId, name, address, phone, rating, cusineType, isActive, eta, adminUserId, imagePath);

       return restaurant;
    }
    
}