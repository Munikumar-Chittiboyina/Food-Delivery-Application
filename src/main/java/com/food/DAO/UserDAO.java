package com.food.DAO;

import java.util.List;

import com.food.model.User;

public interface UserDAO {
	
	int addUser(User user);
	 User getUser(int UserID);
	void updateUser(User user);
	void deleteUser(int UserID);
	List<User> getAllUsers();
	User getUserByEmail(String email);
}
