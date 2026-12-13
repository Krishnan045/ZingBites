package com.tap.daoimplementation;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.tap.dao.AdminMenuDao;
import com.tap.module.Menu;
import com.tap.utility.DBconnection;

public class AdminMenuDaoImpl implements AdminMenuDao {

	@Override
	public List<Menu> getAllMenuItems() {

		List<Menu> menuList = new ArrayList<>();

		String sql = "SELECT * FROM menu " + "WHERE deletedAt IS NULL " + "ORDER BY menuId DESC";

		try (Connection con = DBconnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql);
				ResultSet rs = ps.executeQuery()) {

			while (rs.next()) {

				Menu menu = new Menu();

				menu.setMenuId(rs.getInt("menuId"));
				menu.setRestaurantId(rs.getInt("restaurantId"));
				menu.setItemName(rs.getString("itemName"));
				menu.setDescription(rs.getString("description"));
				menu.setPrice(rs.getBigDecimal("price"));
				menu.setAvailable(rs.getBoolean("isAvailable"));
				menu.setCategory(rs.getString("category"));
				menu.setCreatedAt(rs.getTimestamp("createdAt"));
				menu.setRatings(rs.getFloat("ratings"));
				menu.setImagePath(rs.getString("imagePath"));

				menuList.add(menu);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return menuList;
	}

	@Override
	public boolean addMenuItem(Menu menu) {

		String sql = "INSERT INTO menu " + "(restaurantId, itemName, description, price, "
				+ "isAvailable, category, ratings, imagePath) " + "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

		try (Connection con = DBconnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, menu.getRestaurantId());
			ps.setString(2, menu.getItemName());
			ps.setString(3, menu.getDescription());
			ps.setBigDecimal(4, menu.getPrice());
			ps.setBoolean(5, menu.isAvailable());
			ps.setString(6, menu.getCategory());
			ps.setFloat(7, menu.getRatings());
			ps.setString(8, menu.getImagePath());

			return ps.executeUpdate() > 0;

		} catch (Exception e) {
			e.printStackTrace();
		}

		return false;
	}

	@Override
	public List<Menu> getMenuByRestaurantId(int restaurantId) {

		List<Menu> menuList = new ArrayList<>();

		String sql = "SELECT * FROM menu " + "WHERE restaurantId = ? " + "AND deletedAt IS NULL "
				+ "ORDER BY menuId DESC";

		try (Connection con = DBconnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, restaurantId);

			try (ResultSet rs = ps.executeQuery()) {

				while (rs.next()) {

					Menu menu = new Menu();

					menu.setMenuId(rs.getInt("menuId"));
					menu.setRestaurantId(rs.getInt("restaurantId"));
					menu.setItemName(rs.getString("itemName"));
					menu.setDescription(rs.getString("description"));
					menu.setPrice(rs.getBigDecimal("price"));
					menu.setAvailable(rs.getBoolean("isAvailable"));
					menu.setCategory(rs.getString("category"));
					menu.setCreatedAt(rs.getTimestamp("createdAt"));
					menu.setRatings(rs.getFloat("ratings"));
					menu.setImagePath(rs.getString("imagePath"));

					menuList.add(menu);
				}
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return menuList;
	}
}