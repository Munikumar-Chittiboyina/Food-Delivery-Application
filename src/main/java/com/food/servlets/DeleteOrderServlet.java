package com.food.servlets;

import java.io.IOException;

import com.food.DAOImpl.OrderDAOImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/deleteOrder")
public class DeleteOrderServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        // Get Order ID
        int orderID = Integer.parseInt(request.getParameter("orderID"));

        // Delete Order
        OrderDAOImpl dao = new OrderDAOImpl();
        dao.deleteOrder(orderID);

        // Redirect back to Orders page
        response.sendRedirect("manageOrders");
    }
}