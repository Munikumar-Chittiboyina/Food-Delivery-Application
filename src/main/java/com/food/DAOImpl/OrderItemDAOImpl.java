package com.food.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;


import java.util.ArrayList;
import java.util.List;

import com.food.DAO.OrderItemDAO;
import com.food.model.OrderItem;
import com.food.utility.DBConnection;

public class OrderItemDAOImpl implements OrderItemDAO {

    private static final String INSERT_QUERY =
            "INSERT INTO orderitem(OrderID, MenuID, Quantity, ItemTotal) VALUES(?,?,?,?)";

    private static final String SELECT_QUERY =
            "SELECT * FROM orderitem WHERE OrderItemID=?";

    private static final String UPDATE_QUERY =
            "UPDATE orderitem SET OrderID=?, MenuID=?, Quantity=?, ItemTotal=? WHERE OrderItemID=?";

    private static final String DELETE_QUERY =
            "DELETE FROM orderitem WHERE OrderItemID=?";

    private static final String SELECT_ALL_QUERY =
            "SELECT * FROM orderitem";

    private static final String SELECT_BY_ORDER_QUERY =
            "SELECT * FROM orderitem WHERE OrderID=?";

    @Override
    public void addOrderItem(OrderItem orderItem) {

        Connection con = DBConnection.getConnection();

        try {

            PreparedStatement pstmt =
                    con.prepareStatement(INSERT_QUERY);

            pstmt.setInt(1, orderItem.getOrderID());
            pstmt.setInt(2, orderItem.getMenuID());
            pstmt.setInt(3, orderItem.getQuantity());
            pstmt.setDouble(4, orderItem.getItemTotal());

            int i = pstmt.executeUpdate();

            System.out.println(i + " row inserted");

        }
        catch (SQLException e) {
            e.printStackTrace();
        }

    }

    @Override
    public OrderItem getOrderItem(int orderItemID) {

        OrderItem orderItem = null;

        Connection connection = DBConnection.getConnection();

        try {

            PreparedStatement pstmt =
                    connection.prepareStatement(SELECT_QUERY);

            pstmt.setInt(1, orderItemID);

            ResultSet res = pstmt.executeQuery();

            if (res.next()) {

                orderItem = new OrderItem(
                        res.getInt("OrderItemID"),
                        res.getInt("OrderID"),
                        res.getInt("MenuID"),
                        res.getInt("Quantity"),
                        res.getDouble("ItemTotal"));

            }

        }
        catch (SQLException e) {
            e.printStackTrace();
        }

        return orderItem;
    }

    @Override
    public void updateOrderItem(OrderItem orderItem) {

        Connection con = DBConnection.getConnection();

        try {

            PreparedStatement pstmt =
                    con.prepareStatement(UPDATE_QUERY);

            pstmt.setInt(1, orderItem.getOrderID());
            pstmt.setInt(2, orderItem.getMenuID());
            pstmt.setInt(3, orderItem.getQuantity());
            pstmt.setDouble(4, orderItem.getItemTotal());
            pstmt.setInt(5, orderItem.getOrderItemID());

            int i = pstmt.executeUpdate();

            System.out.println(i + " row updated");

        }
        catch (SQLException e) {
            e.printStackTrace();
        }

    }

    @Override
    public void deleteOrderItem(int orderItemID) {

        Connection connection = DBConnection.getConnection();

        try {

            PreparedStatement pstmt =
                    connection.prepareStatement(DELETE_QUERY);

            pstmt.setInt(1, orderItemID);

            int i = pstmt.executeUpdate();

            System.out.println(i + " row deleted");

        }
        catch (SQLException e) {
            e.printStackTrace();
        }

    }

    @Override
    public List<OrderItem> getAllOrderItems() {

        List<OrderItem> list = new ArrayList<>();

        Connection connection = DBConnection.getConnection();

        try {

            Statement stmt = connection.createStatement();

            ResultSet res = stmt.executeQuery(SELECT_ALL_QUERY);

            // FIXED
            while (res.next()) {

                OrderItem orderItem = new OrderItem(
                        res.getInt("OrderItemID"),
                        res.getInt("OrderID"),
                        res.getInt("MenuID"),
                        res.getInt("Quantity"),
                        res.getDouble("ItemTotal"));

                list.add(orderItem);
            }

        }
        catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }

    @Override
    public List<OrderItem> getOrderItemsByOrderID(int orderID) {

        List<OrderItem> list = new ArrayList<>();

        Connection connection = DBConnection.getConnection();

        try {

            PreparedStatement pstmt =
                    connection.prepareStatement(SELECT_BY_ORDER_QUERY);

            pstmt.setInt(1, orderID);

            ResultSet res = pstmt.executeQuery();

            // FIXED
            while (res.next()) {

                OrderItem orderItem = new OrderItem(
                        res.getInt("OrderItemID"),
                        res.getInt("OrderID"),
                        res.getInt("MenuID"),
                        res.getInt("Quantity"),
                        res.getDouble("ItemTotal"));

                list.add(orderItem);
            }

        }
        catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }

}