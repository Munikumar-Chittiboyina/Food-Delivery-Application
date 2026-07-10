package com.food.servlets;

import java.io.IOException;

import com.food.DAOImpl.AdminDAOImpl;
import com.food.model.Admin;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/adminForgotPassword")
public class AdminForgotPasswordServlet extends HttpServlet{

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException,IOException{

        String username=request.getParameter("username");

        AdminDAOImpl dao=new AdminDAOImpl();

        Admin admin=dao.getAdminByUsername(username);

        if(admin!=null){

            request.setAttribute("admin",admin);

            request.getRequestDispatcher("adminResetPassword.jsp")
            .forward(request,response);

        }
        else{

            request.setAttribute("error","Invalid Username");

            request.getRequestDispatcher("adminForgotPassword.jsp")
            .forward(request,response);

        }

    }

}