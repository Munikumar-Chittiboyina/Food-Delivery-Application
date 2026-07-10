package com.food.servlets;

import java.io.IOException;

import com.food.DAOImpl.UserDAOImpl;
import com.food.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/updateProfile")
public class UpdateProfileServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        User user = (User) session.getAttribute("user");

        String userName = request.getParameter("userName");
        String email = request.getParameter("email");
        String address = request.getParameter("address");

        user.setUserName(userName);
        user.setEmail(email);
        user.setAddress(address);

        UserDAOImpl dao = new UserDAOImpl();

        dao.updateUser(user);

     // Get updated user from database
	     User updatedUser = dao.getUser(user.getUserID());
	
	     // Update session
	     session.setAttribute("user", updatedUser);
	
	     response.sendRedirect("profile");
    }
}