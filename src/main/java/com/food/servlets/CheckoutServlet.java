
package com.food.servlets;

import java.io.IOException;
import java.sql.Timestamp;

import com.food.DAOImpl.OrderDAOImpl;
import com.food.DAOImpl.OrderItemDAOImpl;
import com.food.DAOImpl.RestaurantDAOImpl;
import com.food.model.Cart;
import com.food.model.CartItem;
import com.food.model.Order;
import com.food.model.OrderItem;
import com.food.model.Restaurant;
import com.food.model.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


@WebServlet("/CheckoutServlet")
public class CheckoutServlet extends HttpServlet{
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		HttpSession session = req.getSession();
		User user = (User)session.getAttribute("user");
		int restaurantID = (int)session.getAttribute("restaurantID");
		double finalAmount = (Double)session.getAttribute("finalAmount");
		Cart cart = (Cart)session.getAttribute("cart");
		
		
		String paymentMode = req.getParameter("paymentMode");
		
		
		if(user == null)
		{
			RequestDispatcher rd = 	req.getRequestDispatcher("login.html");
			rd.forward(req, resp);
			
		}
		
		if(user != null && cart != null && !cart.getItems().isEmpty())
		{
			Order order = new Order();
			
			order.setUserID(user.getUserID());
			order.setRestaurantID(restaurantID);
			Timestamp ts = new Timestamp(System.currentTimeMillis()); //Convert it to LocalDateTime
			order.setOrderDate(ts.toLocalDateTime());
			
			order.setPaymentMethod(paymentMode);
			order.setStatus("Confirmed");
			order.setTotalAmount(finalAmount);
			
			RestaurantDAOImpl restaurantDAO = new RestaurantDAOImpl();
			Restaurant restaurant = restaurantDAO.getRestaurant(restaurantID);

			session.setAttribute("deliveryTime", restaurant.getDeliveryTiming());
			
			
			OrderDAOImpl orderDAOImpl = new OrderDAOImpl();
			int OrderID = orderDAOImpl.addOrder(order);
			
			
			
			OrderItemDAOImpl orderItemDAOImpl = new OrderItemDAOImpl();

			for(CartItem items : cart.getItems().values())
			{
			    OrderItem orderItem = new OrderItem();

			    orderItem.setOrderID(OrderID);
			    orderItem.setMenuID(items.getMenuId());
			    orderItem.setQuantity(items.getQuantity());
			    orderItem.setItemTotal(items.getTotalPrice());

			    orderItemDAOImpl.addOrderItem(orderItem);
			}
		
			session.setAttribute("OrderID", OrderID);
			session.setAttribute("finalAmount", finalAmount);
			session.setAttribute("paymentMethod", paymentMode);
			
			
			session.removeAttribute("cart");
			
			
			
			resp.sendRedirect("orderConfirmation.jsp");
		
		}
		else
		{
			resp.sendRedirect("cart.jsp");
		}
		
	}

}