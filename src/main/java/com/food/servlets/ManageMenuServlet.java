package com.food.servlets;

import java.io.IOException;
import java.util.List;

import com.food.DAOImpl.MenuDAOImpl;
import com.food.model.Menu;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/manageMenu")
public class ManageMenuServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        MenuDAOImpl dao = new MenuDAOImpl();

        List<Menu> menuList = dao.getAllMenu();

        request.setAttribute("menuList", menuList);

        request.getRequestDispatcher("menus.jsp")
               .forward(request, response);
    }
}