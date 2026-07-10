package com.food.servlets;

import java.io.IOException;

import com.food.DAOImpl.OrderDAOImpl;
import com.food.model.Order;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/updateOrderStatus")
public class UpdateOrderStatusServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int orderID =
                Integer.parseInt(request.getParameter("orderID"));

        OrderDAOImpl dao = new OrderDAOImpl();

        Order order = dao.getOrder(orderID);

        request.setAttribute("order", order);

        request.getRequestDispatcher("adminupdateOrderStatus.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {
//
//        System.out.println("orderID = " + request.getParameter("orderID"));
//        System.out.println("status = " + request.getParameter("status"));

        int orderID = Integer.parseInt(request.getParameter("orderID"));
        String status = request.getParameter("status");

        OrderDAOImpl dao = new OrderDAOImpl();
        dao.updateOrderStatus(orderID, status);

//        System.out.println("Status updated successfully.");

        response.sendRedirect("manageOrders");
    }
    }
