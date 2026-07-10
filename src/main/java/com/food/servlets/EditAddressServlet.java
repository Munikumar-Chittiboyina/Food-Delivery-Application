package com.food.servlets;

import java.io.IOException;

import com.food.DAOImpl.AddressDAOImpl;
import com.food.model.Address;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/editAddress")
public class EditAddressServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        int addressID =
                Integer.parseInt(req.getParameter("addressID"));

        AddressDAOImpl dao = new AddressDAOImpl();

        Address address = dao.getAddress(addressID);

        req.setAttribute("address", address);

        req.getRequestDispatcher("editAddress.jsp")
                .forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        Address address = new Address();

        address.setAddressID(
                Integer.parseInt(req.getParameter("addressID")));

        address.setFullName(req.getParameter("fullName"));
        address.setMobile(req.getParameter("mobile"));
        address.setHouseNo(req.getParameter("houseNo"));
        address.setArea(req.getParameter("area"));
        address.setLandmark( req.getParameter("landmark"));
        address.setCity(req.getParameter("city"));
        
        address.setState(req.getParameter("state"));
        address.setPincode(req.getParameter("pincode"));
        address.setAddressType(req.getParameter("addressType"));

        AddressDAOImpl dao = new AddressDAOImpl();

        dao.updateAddress(address);

        resp.sendRedirect("savedAddress");
    }
}