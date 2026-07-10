package com.food.servlets;

import java.io.IOException;
import java.util.List;

import com.food.DAOImpl.AddressDAOImpl;
import com.food.model.Address;
import com.food.model.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/savedAddress")
public class SavedAddressServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();

        User user = (User) session.getAttribute("user");

        if (user == null) {

            resp.sendRedirect("login.html");
            return;
        }

        AddressDAOImpl dao = new AddressDAOImpl();

        List<Address> addressList =
                dao.getAddressesByUserID(user.getUserID());

        req.setAttribute("addressList", addressList);

        RequestDispatcher rd =
                req.getRequestDispatcher("savedAddress.jsp");

        rd.forward(req, resp);
    }
}