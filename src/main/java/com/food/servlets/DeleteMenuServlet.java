package com.food.servlets;


import java.io.IOException;

import com.food.DAOImpl.MenuDAOImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/deleteMenu")
public class DeleteMenuServlet extends HttpServlet {

    @Override
   protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int menuID = Integer.parseInt(request.getParameter("menuID"));

        MenuDAOImpl dao = new MenuDAOImpl();

        dao.deleteMenu(menuID);

        response.sendRedirect("manageMenu");
    }
}