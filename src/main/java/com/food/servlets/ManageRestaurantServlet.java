package com.food.servlets;

import java.io.IOException;
import java.util.List;

import com.food.DAOImpl.RestaurantDAOImpl;
import com.food.model.Restaurant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/manageRestaurants")
public class ManageRestaurantServlet extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest request,
	        HttpServletResponse response)
	        throws ServletException, IOException {

	    String keyword = request.getParameter("search");

	    RestaurantDAOImpl dao = new RestaurantDAOImpl();

	    List<Restaurant> restaurants;

	    if (keyword == null || keyword.trim().isEmpty()) {

	        restaurants = dao.getAllRestaurant();

	    } else {

	        restaurants = dao.searchRestaurant(keyword);

	    }

	    request.setAttribute("restaurants", restaurants);

	    request.getRequestDispatcher("restaurants.jsp")
	           .forward(request, response);
	}
}