package com.tap.daoimplementation;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.tap.dao.AdminDashboardDao;
import com.tap.module.AdminDashboard;
import com.tap.utility.DBconnection;

public class AdminDashboardDaoImpl implements AdminDashboardDao {

	@Override
	public AdminDashboard getDashboardDetails() {

		AdminDashboard dashboard = new AdminDashboard();

		String restaurantQuery = "SELECT COUNT(*) FROM restaurant";

		String menuQuery = "SELECT COUNT(*) FROM menu WHERE deletedAt IS NULL";

		String customerQuery = "SELECT COUNT(*) FROM user WHERE role = 'customer'";

		String orderQuery = "SELECT COUNT(*) FROM `order`";

		try (Connection con = DBconnection.getConnection()) {

			dashboard.setTotalRestaurants(getCount(con, restaurantQuery));

			dashboard.setTotalMenuItems(getCount(con, menuQuery));

			dashboard.setTotalCustomers(getCount(con, customerQuery));

			dashboard.setTotalOrders(getCount(con, orderQuery));

		} catch (Exception e) {
			e.printStackTrace();
		}

		return dashboard;
	}

	private int getCount(Connection con, String query) throws Exception {

		try (PreparedStatement ps = con.prepareStatement(query); ResultSet rs = ps.executeQuery()) {

			if (rs.next()) {
				return rs.getInt(1);
			}
		}

		return 0;
	}
}