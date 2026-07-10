package com.food.servlets;

import java.io.IOException;

import com.food.DAOImpl.AdminDAOImpl;
import com.food.model.Admin;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/editAdminProfile")
public class EditAdminProfileServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int adminId=Integer.parseInt(request.getParameter("adminId"));

        AdminDAOImpl dao=new AdminDAOImpl();

        Admin admin=dao.getAdmin(adminId);

        request.setAttribute("admin",admin);

        request.getRequestDispatcher("editAdminProfile.jsp")
               .forward(request,response);
    }
}