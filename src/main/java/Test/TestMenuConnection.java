package Test;

import java.util.List;

import com.tap.daoimplementation.MenuDaoImpl;
import com.tap.module.Menu;

public class TestMenuConnection {

    public static void main(String[] args) {

        MenuDaoImpl menuDaoImpl = new MenuDaoImpl();

        List<Menu> menuList = menuDaoImpl.getAllMenu();

        if (menuList.isEmpty()) {

            System.out.println("No Menu Items Found!");

        } else {

            for (Menu menu : menuList) {

                System.out.println("Menu ID: " + menu.getMenuId());
                System.out.println("Restaurant ID: " + menu.getRestaurantId());
                System.out.println("Item Name: " + menu.getItemName());
                System.out.println("Description: " + menu.getDescription());
                System.out.println("Price: " + menu.getPrice());
                System.out.println("Available: " + menu.isAvailable());
                System.out.println("Category: " + menu.getCategory());
                System.out.println("Ratings: " + menu.getRatings());
                System.out.println("Image Path: " + menu.getImagePath());
                System.out.println("Created At: " + menu.getCreatedAt());

                System.out.println("--------------------------------");
            }
        }
    }
}