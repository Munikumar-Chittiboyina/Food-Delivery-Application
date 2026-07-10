package com.food.model;

import java.math.BigDecimal;
import java.time.LocalDateTime;

public class Order {
	
	
		private int OrderID;
		private int UserID;
		private LocalDateTime OrderDate;
		private Double TotalAmount;
		private String Status;
		private String PaymentMethod;
		private int RestaurantID;
		
		//zero parameterized
		public Order() {
			// TODO Auto-generated constructor stub
		}
		
	
		
	    public Order(int orderID, int userID, LocalDateTime orderDate, Double totalAmount, String status,
				String paymentMethod, int restaurantID) {
			super();
			this.OrderID = orderID;
			this.UserID = userID;
			this.OrderDate = orderDate;
			this.TotalAmount = totalAmount;
			this.Status = status;
			this.PaymentMethod = paymentMethod;
			this.RestaurantID = restaurantID;
		}

		//parameterized 
		public Order(int userID, LocalDateTime orderDate, Double totalAmount, String status, String paymentMethod,
				int restaurantID) {
			super();
			
			this.UserID = userID;
			this.OrderDate = orderDate;
			this.TotalAmount = totalAmount;
			this.Status = status;
			this.PaymentMethod = paymentMethod;
			this.RestaurantID = restaurantID;
		}
		
		//setters and getters
		public int getOrderID() {
			return OrderID;
		}
		public void setOrderID(int orderID) {
			OrderID = orderID;
		}
		public int getUserID() {
			return UserID;
		}
		public void setUserID(int userID) {
			UserID = userID;
		}
		public LocalDateTime getOrderDate() {
			return OrderDate;
		}
		public void setOrderDate(LocalDateTime orderDate) {
			OrderDate = orderDate;
		}
		public Double getTotalAmount() {
			return TotalAmount;
		}
		public void setTotalAmount(Double totalAmount) {
			TotalAmount = totalAmount;
		}
		public String getStatus() {
			return Status;
		}
		public void setStatus(String status) {
			Status = status;
		}
		public String getPaymentMethod() {
			return PaymentMethod;
		}
		public void setPaymentMethod(String paymentMethod) {
			PaymentMethod = paymentMethod;
		}
		public int getRestaurantID() {
			return RestaurantID;
		}
		public void setRestaurantID(int restaurantID) {
			RestaurantID = restaurantID;
		}
		//to string
		@Override
		public String toString() {
			return "Order [OrderID=" + OrderID + ", UserID=" + UserID + ", OrderDate=" + OrderDate + ", TotalAmount="
					+ TotalAmount + ", Status=" + Status + ", PaymentMethod=" + PaymentMethod + ", RestaurantID="
					+ RestaurantID + "]";
		}
		

	}

	


