package com.food.servlets;


import java.io.IOException;
import java.util.List;

import com.food.DAOImpl.OrderDAOImpl;
import com.food.model.Order;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/manageOrders")
public class ManageOrdersServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        OrderDAOImpl dao = new OrderDAOImpl();

        List<Order> orderList = dao.getAllOrder();

        request.setAttribute("orderList", orderList);

        request.getRequestDispatcher("orders.jsp")
               .forward(request, response);
    }
}
