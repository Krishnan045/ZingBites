package com.tap.daoimplementation;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.tap.dao.AdminProfileDao;
import com.tap.module.AdminProfile;
import com.tap.utility.DBconnection;

public class AdminProfileDaoImpl implements AdminProfileDao {

	@Override
	public AdminProfile getAdminProfile() {

		AdminProfile admin = null;

		String sql = "SELECT id, name, email, phone, address, role, " + "createdDate, lastLoginDate " + "FROM user "
				+ "WHERE role = 'admin' " + "ORDER BY id LIMIT 1";

		try (Connection con = DBconnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql);
				ResultSet rs = ps.executeQuery()) {

			if (rs.next()) {

				admin = new AdminProfile();

				admin.setId(rs.getInt("id"));
				admin.setName(rs.getString("name"));
				admin.setEmail(rs.getString("email"));
				admin.setPhone(rs.getString("phone"));
				admin.setAddress(rs.getString("address"));
				admin.setRole(rs.getString("role"));
				admin.setCreatedDate(rs.getTimestamp("createdDate"));
				admin.setLastLoginDate(rs.getTimestamp("lastLoginDate"));
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return admin;
	}
}