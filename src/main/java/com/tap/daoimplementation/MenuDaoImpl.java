package com.tap.daoimplementation;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.math.BigDecimal;
import java.sql.Timestamp;

import com.tap.dao.MenuDAO;
import com.tap.module.Menu;
import com.tap.utility.DBconnection;

public class MenuDaoImpl implements MenuDAO {

    private static final String INSERT_MENU_QUERY =
            "INSERT INTO menu (restaurantId, itemName, description, price, isAvailable, category, ratings, imagePath) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

    private static final String GET_MENU_QUERY =
            "SELECT * FROM menu WHERE menuId = ?";

    private static final String GET_ALL_MENU_QUERY =
            "SELECT * FROM menu";

    private static final String GET_MENU_BY_RESTAURANT_ID_QUERY =
            "SELECT * FROM menu WHERE restaurantId = ?";

    private static final String UPDATE_MENU_QUERY =
            "UPDATE menu SET restaurantId = ?, itemName = ?, description = ?, price = ?, isAvailable = ?, category = ?, ratings = ?, imagePath = ? WHERE menuId = ?";

    private static final String DELETE_MENU_QUERY =
            "DELETE FROM menu WHERE menuId = ?";


    @Override
    public void addMenu(Menu menu) {

        try (Connection connection = DBconnection.getConnection();
             PreparedStatement preparedStatement =
                     connection.prepareStatement(INSERT_MENU_QUERY)) {

            preparedStatement.setInt(1, menu.getRestaurantId());
            preparedStatement.setString(2, menu.getItemName());
            preparedStatement.setString(3, menu.getDescription());
            preparedStatement.setBigDecimal(4, menu.getPrice());
            preparedStatement.setBoolean(5, menu.isAvailable());
            preparedStatement.setString(6, menu.getCategory());
            preparedStatement.setFloat(7, menu.getRatings());
            preparedStatement.setString(8, menu.getImagePath());

            int rows = preparedStatement.executeUpdate();

            System.out.println(rows > 0 ?
                    "Menu Added Successfully!" : "Menu Not Added!");

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }


    @Override
    public Menu getMenu(int menuId) {

        Menu menu = null;

        try (Connection connection = DBconnection.getConnection();
             PreparedStatement preparedStatement =
                     connection.prepareStatement(GET_MENU_QUERY)) {

            preparedStatement.setInt(1, menuId);

            ResultSet res = preparedStatement.executeQuery();

            while (res.next()) {
                menu = getMenuFromResultSet(res);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return menu;
    }


    @Override
    public List<Menu> getAllMenu() {

        List<Menu> menuList = new ArrayList<>();

        try (Connection connection = DBconnection.getConnection();
             PreparedStatement preparedStatement =
                     connection.prepareStatement(GET_ALL_MENU_QUERY)) {

            ResultSet res = preparedStatement.executeQuery();

            while (res.next()) {

                Menu menu = getMenuFromResultSet(res);

                menuList.add(menu);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return menuList;
    }


    @Override
    public List<Menu> getMenuByRestaurantId(int restaurantId) {

        List<Menu> menuList = new ArrayList<>();

        try (Connection connection = DBconnection.getConnection();
             PreparedStatement preparedStatement =
                     connection.prepareStatement(GET_MENU_BY_RESTAURANT_ID_QUERY)) {

            preparedStatement.setInt(1, restaurantId);

            ResultSet res = preparedStatement.executeQuery();

            while (res.next()) {

                Menu menu = getMenuFromResultSet(res);

                menuList.add(menu);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return menuList;
    }


    @Override
    public void updateMenu(Menu menu) {

        try (Connection connection = DBconnection.getConnection();
             PreparedStatement preparedStatement =
                     connection.prepareStatement(UPDATE_MENU_QUERY)) {

            preparedStatement.setInt(1, menu.getRestaurantId());
            preparedStatement.setString(2, menu.getItemName());
            preparedStatement.setString(3, menu.getDescription());
            preparedStatement.setBigDecimal(4, menu.getPrice());
            preparedStatement.setBoolean(5, menu.isAvailable());
            preparedStatement.setString(6, menu.getCategory());
            preparedStatement.setFloat(7, menu.getRatings());
            preparedStatement.setString(8, menu.getImagePath());
            preparedStatement.setInt(9, menu.getMenuId());

            int rows = preparedStatement.executeUpdate();

            System.out.println(rows > 0 ?
                    "Menu Updated Successfully!" : "Menu Not Found!");

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }


    @Override
    public void deleteMenu(int menuId) {

        try (Connection connection = DBconnection.getConnection();
             PreparedStatement preparedStatement =
                     connection.prepareStatement(DELETE_MENU_QUERY)) {

            preparedStatement.setInt(1, menuId);

            int rows = preparedStatement.executeUpdate();

            System.out.println(rows > 0 ?
                    "Menu Deleted Successfully!" : "Menu Not Found!");

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }


    public static Menu getMenuFromResultSet(ResultSet res)
            throws SQLException {

        int menuId = res.getInt("menuId");
        int restaurantId = res.getInt("restaurantId");
        String itemName = res.getString("itemName");
        String description = res.getString("description");
        BigDecimal price = res.getBigDecimal("price");
        boolean isAvailable = res.getBoolean("isAvailable");
        String category = res.getString("category");
        Timestamp createdAt = res.getTimestamp("createdAt");
        float ratings = res.getFloat("ratings");
        String imagePath = res.getString("imagePath");

        Menu menu = new Menu(menuId, restaurantId, itemName, description,
                price, isAvailable, category, createdAt, ratings, imagePath);

        return menu;
    }

}