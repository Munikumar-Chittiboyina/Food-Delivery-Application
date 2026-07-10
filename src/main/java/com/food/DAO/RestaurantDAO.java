package com.food.DAO;

import java.util.List;

import com.food.model.Restaurant;

public interface RestaurantDAO {
	void addRestaurant(Restaurant Restaurant);
	Restaurant getRestaurant(int RestaurantID);
	void updateRestaurant(Restaurant Restaurant);
	void deleteRestaurant(int RestaurantID);
	List<Restaurant> getAllRestaurant();

	List<Restaurant> searchRestaurant(String keyword);

}
