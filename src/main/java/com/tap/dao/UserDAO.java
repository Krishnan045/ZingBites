package com.tap.dao;

import java.util.List;

import com.tap.module.User;

public interface UserDAO {

	public int addUser(User user);

	public User getUser(int userId);
	
	User getUserByEmail(String email);

	public void updateUser(User user);

	public void deleteUser(int userId);

	public List<User> getUsers();
}
