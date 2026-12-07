package com.tap.daoimplementation;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.tap.dao.UserDAO;
import com.tap.module.User;
import com.tap.utility.DBconnection;

public class UserDaoImpl implements UserDAO {
    
	private static final String INSERT_QUERY_USER = "INSERT INTO `user` (`name`,`email`,`password`,`phone`,`address`,`role`) VALUES (?,?,?,?,?,?)";
	private static final String GET_USER_QUERY = "SELECT * FROM `user` WHERE `id`=?";
	private static final String UPDATE_USER_QUERY ="UPDATE `user` SET `name`=?, `email`=?, `phone`=?, `address`=? WHERE `id`=?";
	private static final String DELETE_USER_QUERY = "DELETE FROM `user` WHERE `id`=?";
	private static final String GET_USER_BY_EMAIL = "SELECT * FROM `user` WHERE `email`=?";
	private static final String GET_ALL_USERS_QUERY = "SELECT * FROM `user`";
	
	
	
	
    // 1. addUser IMPL
	@Override
	public int addUser(User user) {

	    try (Connection connection = DBconnection.getConnection()) {

	        PreparedStatement preparedStatement =connection.prepareStatement(INSERT_QUERY_USER);

	        preparedStatement.setString(1, user.getName());
	        preparedStatement.setString(2, user.getEmail());
	        preparedStatement.setString(3, user.getPassword());
	        preparedStatement.setString(4,user.getPhone());
	        preparedStatement.setString(5, user.getAddress());
	        preparedStatement.setString(6, user.getRole());

	        int result = preparedStatement.executeUpdate();

	        return result ;

	    } catch (SQLException e) {
	        System.out.println("SQL Error: " + e.getMessage());
	        System.out.println("SQL Error Code: " + e.getErrorCode());
	        System.out.println("SQL State: " + e.getSQLState());
	        e.printStackTrace();
	        return 0;
	    }
	}
	
	
	
	// 2. getUser IMPL
	@Override
	public User getUser(int userId) {

		User user = null;

		try (Connection connection = DBconnection.getConnection();
				PreparedStatement preparedstatement = connection.prepareStatement(GET_USER_QUERY);) {

			preparedstatement.setInt(1, userId);

			ResultSet res = preparedstatement.executeQuery();

			
			 while(res.next()) {
				 
				 user = setUsers(res);
			 }

		} catch (Exception e) {
			e.printStackTrace();
		}
		return user;

	}
	
	
	// 2.1 getUserByEmail
	@Override
	public User getUserByEmail(String email) {

	    User user = null;

	    try (Connection connection = DBconnection.getConnection();
	         PreparedStatement preparedStatement =
	                 connection.prepareStatement(GET_USER_BY_EMAIL)) {

	        preparedStatement.setString(1, email);

	        ResultSet resultSet = preparedStatement.executeQuery();

	        if (resultSet.next()) {
	            user = setUsers(resultSet);
	        }

	    } catch (SQLException e) {
	        e.printStackTrace();
	    }

	    return user;
	}
	
	
	// 3. updateUser IMPL
	// 3. updateUser IMPL
	@Override
	public void updateUser(User user) {

	    try (Connection connection = DBconnection.getConnection();
	         PreparedStatement preparedStatement =
	                 connection.prepareStatement(UPDATE_USER_QUERY)) {

	        preparedStatement.setString(1, user.getName());
	        preparedStatement.setString(2, user.getEmail());
	        preparedStatement.setString(3, user.getPhone());
	        preparedStatement.setString(4, user.getAddress());
	        preparedStatement.setInt(5, user.getUserId());

	        int result = preparedStatement.executeUpdate();

	        if (result > 0) {
	            System.out.println("User profile updated successfully!");
	        } else {
	            System.out.println("User profile update failed!");
	        }

	    } catch (SQLException e) {
	        e.printStackTrace();
	    }
	}
	
	
	
	// 4. deleteUser IMPL
	@Override
	public void deleteUser(int userId) {

		try {
			Connection connection = DBconnection.getConnection();
			PreparedStatement preparedStatement = connection.prepareStatement(DELETE_USER_QUERY);

			preparedStatement.setInt(1, userId);

			preparedStatement.executeUpdate();

		}

		catch (SQLException e) {

			e.printStackTrace();
		}

	}

	
	
	
	
	
	// 5. GetAUser IMPL
	@Override
	public List<User> getUsers() {

		User user;
		
		ArrayList<User> usersList = new ArrayList<User>();
		
		try {
			Connection connection = DBconnection.getConnection();
			Statement statement = connection.createStatement();

			ResultSet res = statement.executeQuery(GET_ALL_USERS_QUERY);


			while (res.next()) {

				
                 user = setUsers(res);

				 usersList.add(user);

			}
			

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return usersList;
	}

	
	
	
	// 6.getUser & getALL user Method to be use this
	public static User setUsers(ResultSet res) throws SQLException {

	    int userId = res.getInt("id");
	    String name = res.getString("name");
	    String password = res.getString("password");
	    String email = res.getString("email");
	    String phone = res.getString("phone");
	    String address = res.getString("address");
	    String role = res.getString("role");

	    User user = new User(userId, name, null, password, email,phone, address, role, null, null);

	    return user;
	}
	
	
	
	
}
