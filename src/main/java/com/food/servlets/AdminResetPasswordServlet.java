package com.food.servlets;

import java.io.IOException;

import com.food.DAOImpl.AdminDAOImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/adminResetPassword")
public class AdminResetPasswordServlet extends HttpServlet{

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException,IOException{

        int adminId=Integer.parseInt(request.getParameter("adminId"));

        String password=request.getParameter("password");

        String confirm=request.getParameter("confirmPassword");

        if(password.equals(confirm)){

            AdminDAOImpl dao=new AdminDAOImpl();

            dao.changePassword(adminId,password);

            response.sendRedirect("adminLogin.jsp");

        }
        else{

            response.getWriter().println("Password Mismatch");

        }

    }

}