package com.food.servlets;

import java.io.IOException;

import com.food.DAOImpl.MenuDAOImpl;
import com.food.model.Menu;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/updateMenu")
public class UpdateMenuServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        Menu menu = new Menu();

        menu.setMenuID(Integer.parseInt(request.getParameter("menuID")));
        menu.setRestaurantID(Integer.parseInt(request.getParameter("restaurantID")));
        menu.setItemName(request.getParameter("itemName"));
        menu.setDescription(request.getParameter("description"));
        menu.setPrice(Integer.parseInt(request.getParameter("price")));
        menu.setRating(Float.parseFloat(request.getParameter("rating")));
        menu.setIsAvailable(true);
        menu.setCategory(request.getParameter("category"));
        menu.setImagePath(request.getParameter("imagePath"));

        MenuDAOImpl dao = new MenuDAOImpl();

        dao.updateMenu(menu);

        response.sendRedirect("manageMenu");
    }
}