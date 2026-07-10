package com.food.servlets;

import java.io.IOException;

import com.food.DAOImpl.AddressDAOImpl;
import com.food.model.Address;
import com.food.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/addAddress")
public class AddAddressServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();

        User user = (User) session.getAttribute("user");

        if (user == null) {
            resp.sendRedirect("login.html");
            return;
        }

        String fullName = req.getParameter("fullName");
        String mobile = req.getParameter("mobile");
        String houseNo = req.getParameter("houseNo");
        String area = req.getParameter("area");
        String landmark = req.getParameter("landmark");
        String city = req.getParameter("city");
        String state = req.getParameter("state");
        String pincode = req.getParameter("pincode");
        String addressType = req.getParameter("addressType");

        Address address = new Address();

        address.setUserID(user.getUserID());
        address.setFullName(fullName);
        address.setMobile(mobile);
        address.setHouseNo(houseNo);
        address.setArea(area);
        address.setLandmark(landmark);
        address.setCity(city);
        address.setState(state);
        address.setPincode(pincode);
        address.setAddressType(addressType);

        AddressDAOImpl dao = new AddressDAOImpl();

        dao.addAddress(address);

        resp.sendRedirect("savedAddress");
    }
}