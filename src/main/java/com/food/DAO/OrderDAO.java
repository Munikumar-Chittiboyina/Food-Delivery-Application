package com.food.DAO;

import java.util.List;

import com.food.model.Order;

public interface OrderDAO {

    int addOrder(Order order);

    Order getOrder(int orderID);

    void updateOrder(Order order);

    void deleteOrder(int orderID);

    List<Order> getAllOrder();

    List<Order> getOrdersByUserID(int userID);

    void updateOrderStatus(int orderID, String status);

    List<Order> getOrdersByRestaurantID(int restaurantID);
}