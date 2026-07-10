package com.food.servlets;

import java.io.IOException;
import java.util.List;

import com.food.DAOImpl.OrderDAOImpl;
import com.food.model.Order;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/restaurantOrders")
public class RestaurantOrdersServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        Integer restaurantID =
                (Integer) session.getAttribute("restaurantID");

        if (restaurantID == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        OrderDAOImpl dao = new OrderDAOImpl();

        List<Order> orders =
                dao.getOrdersByRestaurantID(restaurantID);

        request.setAttribute("orders", orders);

        request.getRequestDispatcher("restaurantOrders.jsp")
               .forward(request, response);
    }
}