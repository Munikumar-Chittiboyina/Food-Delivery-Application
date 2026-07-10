package com.food.DAOImpl;


import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import com.food.DAO.OrderDAO;
import com.food.model.Order;
import com.food.utility.DBConnection;

public class OrderDAOImpl implements OrderDAO{

	
	
	
		private final String INSERT_QUERY = " INSERT INTO orders(UserID,OrderDate,TotalAmount,Status,PaymentMethod,RestaurantID)Values(?,?,?,?,?,?)";
		private static final String SELECT_QUERY = "SELECT * FROM orders where OrderID = ?";
		
		private static final String UPDATE_QUERY =
				"UPDATE orders SET UserID=?, OrderDate=?, TotalAmount=?, Status=?, PaymentMethod=?, RestaurantID=? WHERE OrderID=?";
		
		private static final String DELETE_QUERY = "DELETE FROM Orders where OrderID =?";
		
		private static final String SELECT_ALL_QUERY =" SELECT * FROM orders";

		private static final String SELECT_BY_USER_QUERY =
		        "SELECT * FROM orders WHERE UserID=? ORDER BY OrderDate DESC";
		
		private static final String UPDATE_STATUS_QUERY =
		        "UPDATE orders SET Status=? WHERE OrderID=?";
		
		private static final String SELECT_BY_RESTAURANT_QUERY =
			    "SELECT * FROM orders WHERE RestaurantID=? ORDER BY OrderDate DESC";
		
		private static Order orders = null;
		
		@Override
		public int  addOrder(Order orders) {

			 int OrderID = 0;
			 String sql = "INSERT INTO orders(UserID,OrderDate,TotalAmount,Status,PaymentMethod,RestaurantID) VALUES (?,?,?,?,?,?)";

		    Connection con = DBConnection.getConnection();

		    try {
		        PreparedStatement pstmt = con.prepareStatement(INSERT_QUERY,Statement.RETURN_GENERATED_KEYS);

		       
		        
		        pstmt.setInt(1, orders.getUserID());

		        // LocalDateTime -> Timestamp
		        pstmt.setTimestamp(2, Timestamp.valueOf(orders.getOrderDate()));

		        // BigDecimal
		        pstmt.setDouble(3, orders.getTotalAmount());

		        pstmt.setString(4, orders.getStatus());
		        
		        pstmt.setString(5, orders.getPaymentMethod());
		        
		        pstmt.setInt(6, orders.getRestaurantID());

		        int i = pstmt.executeUpdate();
		        System.out.println(i + " row inserted");

		        ResultSet rs = pstmt.getGeneratedKeys();

		        if (rs.next()) {
		            OrderID = rs.getInt(1);
		        }
		        
		        
		        
		    } catch (SQLException e) {
		        e.printStackTrace();
		    }
		    return OrderID;
		}

		@Override
		public Order getOrder(int OrderID) {
			Order orders = null;
			
			Connection connection = DBConnection.getConnection();
			try {
				PreparedStatement pstmt = connection.prepareStatement(SELECT_QUERY);
				
				pstmt.setInt(1, OrderID);
				
				ResultSet res = pstmt.executeQuery();
				
				while(res.next())
				{
					int orderID = res.getInt("OrderID");
					int UserID = res.getInt("UserID");
					Timestamp OrderDate = res.getTimestamp("OrderDate");
					Double TotalAmount = res.getDouble("TotalAmount");
					String  Status= res.getString("Status");
					String  PaymentMethod= res.getString("PaymentMethod");
					int  RestaurantID= res.getInt("RestaurantID");
					
					 orders = new Order(orderID,UserID, res.getTimestamp("OrderDate").toLocalDateTime(),TotalAmount,Status,PaymentMethod,RestaurantID);
					
				}
				
				
				
			} catch (SQLException e) {
				e.printStackTrace();
			}
			return orders;
		}

		@Override
		public void updateOrder(Order orders) {

			
			 Connection con = DBConnection.getConnection();

			    try {
			        PreparedStatement pstmt = con.prepareStatement(UPDATE_QUERY);

			       
			        
			        pstmt.setInt(1, orders.getUserID());

			        // LocalDateTime -> Timestamp
			        pstmt.setTimestamp(2, Timestamp.valueOf(orders.getOrderDate()));

			        // BigDecimal
			        pstmt.setDouble(3, orders.getTotalAmount());

			        pstmt.setString(4, orders.getStatus());
			        
			        pstmt.setString(5, orders.getPaymentMethod());
			        
			        pstmt.setInt(6, orders.getRestaurantID());

			        pstmt.setInt(7, orders.getOrderID());
			        
			        int i = pstmt.executeUpdate();
			        System.out.println(i + " row inserted");

			    } catch (SQLException e) {
			        e.printStackTrace();
			    }
			}

		@Override
		public void deleteOrder(int OrderID) {
			Connection connection = DBConnection.getConnection(); 
			try {
				PreparedStatement pstmt = connection.prepareStatement(DELETE_QUERY);
				
				pstmt.setInt(1,OrderID);
				
				
				int i = pstmt.executeUpdate();

				System.out.println(i + " row deleted");
				
				
				
			} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			
			}
			
		}

		@Override
		public List<Order> getAllOrder(){
			
			
			List<Order> list = new ArrayList<Order>();
			
			Connection connection = DBConnection.getConnection();
			
			try {
				Statement stmt = connection.createStatement();
				ResultSet res = stmt.executeQuery(SELECT_ALL_QUERY);
				
				while(res.next())
				{
					int orderID = res.getInt("OrderID");
					int UserID = res.getInt("UserID");
					Timestamp OrderDate = res.getTimestamp("OrderDate");
					Double TotalAmount = res.getDouble("TotalAmount");
					String  Status= res.getString("Status");
					String  PaymentMethod= res.getString("PaymentMethod");
					int  RestaurantID= res.getInt("RestaurantID");
					
					 orders = new Order(orderID,UserID, res.getTimestamp("OrderDate").toLocalDateTime(),TotalAmount,Status,PaymentMethod,RestaurantID);
					 list.add(orders);
				}
				
				
				
			} catch (SQLException e) {
				e.printStackTrace();
			}
			
			return list;
		}
		
		@Override
		public List<Order> getOrdersByUserID(int userID) {

		    List<Order> list = new ArrayList<Order>();

		    Connection connection = DBConnection.getConnection();

		    try {

		        PreparedStatement pstmt =
		                connection.prepareStatement(SELECT_BY_USER_QUERY);

		        pstmt.setInt(1, userID);

		        ResultSet res = pstmt.executeQuery();

		        while (res.next()) {

		            int orderID = res.getInt("OrderID");
		            int UserID = res.getInt("UserID");
		            double TotalAmount = res.getDouble("TotalAmount");
		            String Status = res.getString("Status");
		            String PaymentMethod = res.getString("PaymentMethod");
		            int RestaurantID = res.getInt("RestaurantID");

		            Order order = new Order(
		                    orderID,
		                    UserID,
		                    res.getTimestamp("OrderDate").toLocalDateTime(),
		                    TotalAmount,
		                    Status,
		                    PaymentMethod,
		                    RestaurantID);

		            list.add(order);
		        }

		    } catch (SQLException e) {
		        e.printStackTrace();
		    }

		    return list;
		}

		public void updateOrderStatus(int orderID, String status) {

		    Connection connection = DBConnection.getConnection();

		    try {

		        PreparedStatement pstmt =
		                connection.prepareStatement(UPDATE_STATUS_QUERY);

		        pstmt.setString(1, status);
		        pstmt.setInt(2, orderID);

		        int i = pstmt.executeUpdate();

		        System.out.println(i + " row updated");

		    }
		    catch (SQLException e) {
		        e.printStackTrace();
		    }
		}
		
		
		public List<Order> getOrdersByRestaurantID(int restaurantID) {

		    List<Order> list = new ArrayList<>();

		    Connection connection = DBConnection.getConnection();

		    try {

		        PreparedStatement pstmt =
		                connection.prepareStatement(SELECT_BY_RESTAURANT_QUERY);

		        pstmt.setInt(1, restaurantID);

		        ResultSet res = pstmt.executeQuery();

		        while (res.next()) {

		            Order order = new Order(
		                    res.getInt("OrderID"),
		                    res.getInt("UserID"),
		                    res.getTimestamp("OrderDate").toLocalDateTime(),
		                    res.getDouble("TotalAmount"),
		                    res.getString("Status"),
		                    res.getString("PaymentMethod"),
		                    res.getInt("RestaurantID")
		            );

		            list.add(order);
		        }

		    } catch (SQLException e) {
		        e.printStackTrace();
		    }

		    return list;
		}
			
		}

	

