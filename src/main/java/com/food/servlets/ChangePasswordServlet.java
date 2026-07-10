package com.food.servlets;

import java.io.IOException;

import com.food.DAOImpl.AdminDAOImpl;
import com.food.model.Admin;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/changePassword")
public class ChangePasswordServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null) {
            response.sendRedirect("adminLogin.jsp");
            return;
        }

        Admin admin = (Admin) session.getAttribute("admin");

        if (admin == null) {
            response.sendRedirect("adminLogin.jsp");
            return;
        }

        String oldPassword = request.getParameter("oldPassword");
        String newPassword = request.getParameter("newPassword");
        String confirmPassword = request.getParameter("confirmPassword");

        // Check old password
        if (!admin.getPassword().equals(oldPassword)) {
            response.getWriter().println("Current password is incorrect.");
            return;
        }

        // Check new and confirm password
        if (!newPassword.equals(confirmPassword)) {
            response.getWriter().println("New password and confirm password do not match.");
            return;
        }

        AdminDAOImpl dao = new AdminDAOImpl();
        dao.changePassword(admin.getAdminId(), newPassword);

        // Update session
        admin.setPassword(newPassword);
        session.setAttribute("admin", admin);

        response.sendRedirect("adminProfile");
    }
}