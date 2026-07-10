package com.food.servlets;

import java.io.IOException;

import com.food.DAOImpl.AdminDAOImpl;
import com.food.model.Admin;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/updateAdminProfile")
public class UpdateAdminProfileServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int adminId = Integer.parseInt(request.getParameter("adminId"));
        String username = request.getParameter("username");

        Admin admin = new Admin();
        admin.setAdminId(adminId);
        admin.setUsername(username);

        AdminDAOImpl dao = new AdminDAOImpl();
        dao.updateAdmin(admin);

        // Update the session
        HttpSession session = request.getSession(false);
        if (session != null) {
            Admin sessionAdmin = (Admin) session.getAttribute("admin");
            if (sessionAdmin != null) {
                sessionAdmin.setUsername(username);
                session.setAttribute("admin", sessionAdmin);
            }
        }

        response.sendRedirect("adminProfile");
    }
}