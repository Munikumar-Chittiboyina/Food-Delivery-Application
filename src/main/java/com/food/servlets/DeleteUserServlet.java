package com.food.servlets;

import java.io.IOException;

import com.food.DAOImpl.UserDAOImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/deleteUser")
public class DeleteUserServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int userID =
                Integer.parseInt(request.getParameter("UserID"));

        UserDAOImpl dao = new UserDAOImpl();

        dao.deleteUser(userID);

        response.sendRedirect("manageUsers");
    }
}