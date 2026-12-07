package Test;

import java.util.List;

import com.tap.dao.RestaurantDAO;
import com.tap.daoimplementation.RestaurantDaoImpl;
import com.tap.module.Restaurant;



public class RestaurantTest {

    public static void main(String[] args) {

       RestaurantDaoImpl restaurantDaoImpl = new RestaurantDaoImpl();

        List<Restaurant> allReastaurant = restaurantDaoImpl.getAllRestaurant();

        if (allReastaurant != null && !allReastaurant.isEmpty()) {

            System.out.println("Restaurants Retrieved Successfully!");

            for (Restaurant restaurant : allReastaurant) {

                System.out.println("----------------------------");
                System.out.println("Restaurant ID: " + restaurant.getRestaurantId());
                System.out.println("Name: " + restaurant.getName());
                System.out.println("Cuisine: " + restaurant.getCusineType());
                System.out.println("Address: " + restaurant.getAddress());
                System.out.println("Rating: " + restaurant.getRating());
            }

        } else {
            System.out.println("No Restaurants Found!");
        }
    }
}