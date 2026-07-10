package com.food.DAO;

import java.util.List;

import com.food.model.OrderItem;



public interface OrderItemDAO {

	void addOrderItem(OrderItem orderitem);
	OrderItem getOrderItem(int OrderItemID);
	void updateOrderItem(OrderItem orderitem);
	void deleteOrderItem(int OrderItemID);
	List<OrderItem> getAllOrderItems();
	List<OrderItem> getOrderItemsByOrderID(int orderID);
}
