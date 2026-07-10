package com.food.servlets;

import java.io.IOException;

import com.food.DAOImpl.RestaurantDAOImpl;
import com.food.model.Restaurant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/editRestaurant")
public class EditRestaurantServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int restaurantID =
                Integer.parseInt(request.getParameter("RestaurantID"));

        RestaurantDAOImpl dao = new RestaurantDAOImpl();

        Restaurant restaurant =
                dao.getRestaurant(restaurantID);

        request.setAttribute("restaurant", restaurant);

        request.getRequestDispatcher("editRestaurant.jsp")
               .forward(request, response);
    }
}