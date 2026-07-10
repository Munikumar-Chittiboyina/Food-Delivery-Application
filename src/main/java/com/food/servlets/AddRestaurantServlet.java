package com.food.servlets;

import java.io.IOException;

import com.food.DAOImpl.RestaurantDAOImpl;
import com.food.model.Restaurant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/addRestaurant")
public class AddRestaurantServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

    	String restaurantName = request.getParameter("restaurantName");
    	String restaurantAddress = request.getParameter("restaurantAddress");
    	String phoneNumber = request.getParameter("phoneNumber");
    	float rating = Float.parseFloat(request.getParameter("rating"));
    	String cuisineType = request.getParameter("cuisineType");
    	int deliveryTiming = Integer.parseInt(request.getParameter("deliveryTiming"));
    	String description = request.getParameter("description");
    	String imagePath = request.getParameter("imagePath");

    	Restaurant restaurant = new Restaurant();

    	restaurant.setRestaurantName(restaurantName);
    	restaurant.setRestaurantAddress(restaurantAddress);
    	restaurant.setPhoneNumber(phoneNumber);
    	restaurant.setRating(rating);
    	restaurant.setCuisineType(cuisineType);
    	restaurant.setDeliveryTiming(deliveryTiming);
    	restaurant.setActive(true);
    	restaurant.setDescription(description);
    	restaurant.setImagePath(imagePath);

        RestaurantDAOImpl dao = new RestaurantDAOImpl();
        dao.addRestaurant(restaurant);

        response.sendRedirect("manageRestaurants");
    }
}