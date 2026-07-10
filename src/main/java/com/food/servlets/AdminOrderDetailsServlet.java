package com.food.servlets;

import java.io.IOException;
import java.util.List;

import com.food.DAOImpl.OrderDAOImpl;
import com.food.DAOImpl.OrderItemDAOImpl;
import com.food.DAOImpl.RestaurantDAOImpl;
import com.food.model.Order;
import com.food.model.OrderItem;
import com.food.model.Restaurant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/adminOrderDetails")
public class AdminOrderDetailsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int orderID =
                Integer.parseInt(request.getParameter("orderID"));

        OrderDAOImpl orderDAO = new OrderDAOImpl();
        Order order = orderDAO.getOrder(orderID);

        RestaurantDAOImpl restaurantDAO =
                new RestaurantDAOImpl();

        Restaurant restaurant =
                restaurantDAO.getRestaurant(order.getRestaurantID());

        OrderItemDAOImpl orderItemDAO =
                new OrderItemDAOImpl();

        List<OrderItem> orderItems =
                orderItemDAO.getOrderItemsByOrderID(orderID);

        request.setAttribute("order", order);
        request.setAttribute("restaurant", restaurant);
        request.setAttribute("orderItems", orderItems);

        request.getRequestDispatcher("adminOrderDetails.jsp")
               .forward(request, response);
    }
}