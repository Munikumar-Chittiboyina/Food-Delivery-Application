package com.food.servlets;

import java.io.IOException;

import com.food.DAOImpl.AddressDAOImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/deleteAddress")
public class DeleteAddressServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        int addressID =
                Integer.parseInt(req.getParameter("addressID"));

        AddressDAOImpl dao = new AddressDAOImpl();

        dao.deleteAddress(addressID);

        resp.sendRedirect("savedAddress");
    }

}
