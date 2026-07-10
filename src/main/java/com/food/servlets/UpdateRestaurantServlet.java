package com.food.servlets;


import java.io.IOException;

import com.food.DAOImpl.RestaurantDAOImpl;
import com.food.model.Restaurant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/updateRestaurant")
public class UpdateRestaurantServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        Restaurant restaurant = new Restaurant();

        restaurant.setRestaurantID(
                Integer.parseInt(request.getParameter("RestaurantID")));

        restaurant.setRestaurantName(request.getParameter("restaurantName"));
        restaurant.setRestaurantAddress(request.getParameter("restaurantAddress"));
        restaurant.setPhoneNumber(request.getParameter("phoneNumber"));
        restaurant.setRating(Float.parseFloat(request.getParameter("rating")));
        restaurant.setCuisineType(request.getParameter("cuisineType"));
        restaurant.setDeliveryTiming(Integer.parseInt(request.getParameter("deliveryTiming")));
        restaurant.setActive(true);
        restaurant.setDescription(request.getParameter("description"));
        restaurant.setImagePath(request.getParameter("imagePath"));

        RestaurantDAOImpl dao = new RestaurantDAOImpl();
        dao.updateRestaurant(restaurant);

        response.sendRedirect("manageRestaurants");
    }
}