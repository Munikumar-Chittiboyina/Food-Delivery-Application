package com.food.servlets;

import java.io.IOException;

import com.food.model.Admin;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/adminProfile")
public class AdminProfileServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if(session==null || session.getAttribute("admin")==null){
            response.sendRedirect("adminLogin.jsp");
            return;
        }

        Admin admin=(Admin)session.getAttribute("admin");

        request.setAttribute("admin",admin);

        request.getRequestDispatcher("adminProfile.jsp")
               .forward(request,response);
    }
}