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

@WebServlet("/searchRestaurant")
public class SearchRestaurantServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String keyword = request.getParameter("search");
        String cuisine = request.getParameter("cuisine");

        RestaurantDAOImpl dao = new RestaurantDAOImpl();

        List<Restaurant> list;

        if (cuisine != null && !cuisine.isEmpty()) {
            list = dao.searchByCuisine(cuisine);
        }
        else if (keyword == null || keyword.trim().isEmpty()) {
            list = dao.getAllRestaurant();
        } else {
            list = dao.searchRestaurant(keyword);
        }

        request.setAttribute("allRestaurants", list);
        request.getRequestDispatcher("restaurant.jsp").forward(request, response);
    }
}