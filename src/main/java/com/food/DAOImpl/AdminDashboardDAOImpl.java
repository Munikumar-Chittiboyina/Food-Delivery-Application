package com.food.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.food.utility.DBConnection;

public class AdminDashboardDAOImpl {

    private Connection con;

    public AdminDashboardDAOImpl() {
        con = DBConnection.getConnection();
    }

    public int getUserCount() {

        try {

            PreparedStatement ps =
                    con.prepareStatement("SELECT COUNT(*) FROM user");

            ResultSet rs = ps.executeQuery();

            if(rs.next())
                return rs.getInt(1);

        } catch(Exception e) {
            e.printStackTrace();
        }

        return 0;
    }

    public int getRestaurantCount() {

        try {

            PreparedStatement ps =
                    con.prepareStatement("SELECT COUNT(*) FROM restaurant");

            ResultSet rs = ps.executeQuery();

            if(rs.next())
                return rs.getInt(1);

        } catch(Exception e) {
            e.printStackTrace();
        }

        return 0;
    }

    public int getOrderCount() {

        try {

            PreparedStatement ps =
                    con.prepareStatement("SELECT COUNT(*) FROM orders");

            ResultSet rs = ps.executeQuery();

            if(rs.next())
                return rs.getInt(1);

        } catch(Exception e) {
            e.printStackTrace();
        }

        return 0;
    }

    public double getRevenue() {

        double revenue = 0;

        String sql = "SELECT SUM(TotalAmount) FROM orders";

        Connection con = DBConnection.getConnection();

        try {

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            if(rs.next()) {

                revenue = rs.getDouble(1);

            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        return revenue;
    }

}