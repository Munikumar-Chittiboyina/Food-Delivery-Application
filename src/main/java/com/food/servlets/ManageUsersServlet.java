package com.food.servlets;

import java.io.IOException;
import java.util.List;

import com.food.DAOImpl.UserDAOImpl;
import com.food.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/manageUsers")
public class ManageUsersServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        UserDAOImpl dao = new UserDAOImpl();

        List<User> userList = dao.getAllUsers();

        request.setAttribute("userList", userList);

        request.getRequestDispatcher("users.jsp")
               .forward(request, response);
    }
}