package com.food.servlets;


import java.io.IOException;

import com.food.DAOImpl.AdminDashboardDAOImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/adminDashboard")
public class AdminDashboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        AdminDashboardDAOImpl dao = new AdminDashboardDAOImpl();

        request.setAttribute("userCount", dao.getUserCount());
        request.setAttribute("restaurantCount", dao.getRestaurantCount());
        request.setAttribute("orderCount", dao.getOrderCount());
        request.setAttribute("revenue", dao.getRevenue());

        request.getRequestDispatcher("dashboard.jsp")
               .forward(request, response);
    }
}