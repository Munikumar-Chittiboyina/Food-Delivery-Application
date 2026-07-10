package com.food.utility;

import java.util.List;
import java.util.Scanner;

import com.food.DAOImpl.MenuDAOImpl;
import com.food.DAOImpl.OrderItemDAOImpl;
import com.food.DAOImpl.RestaurantDAOImpl;
import com.food.model.OrderItem;
import com.food.model.Restaurant;

public class Launch {

	public static void main(String[] args) {
		Scanner scan = new Scanner(System.in);

		
//    	System.out.println("Enter the UserName: ");
//		String UserName = scan.next();
//		System.out.println("Enter the Password: ");
//		String Password = scan.next();
//		System.out.println("Enter the Email: ");
//		String Email = scan.next();
//		System.out.println("Enter the Address: ");
//		String Address = scan.next();
//		System.out.println("Enter the Role: ");
//		String Role = scan.next();
//		
//		User u = new User(UserName, Password,Email,Address,Role);
//		
//		UserDAOImpl userDAO = new UserDAOImpl();
//		userDAO.addUser(u);
//		System.out.println(u);
//		
//		User u = userDAO.getUser(4);
//		System.out.println(u);
		
//		User u = userDAO.getUser(1);
//		u.setAddress("WhiteField");
//		u.setEmail("muni@gmail.com");
//		userDAO.updateUser(u);
//		System.out.println("user Updated");
		
		
//		userDAO.deleteUser(3);
//		System.out.println("User deleted");
		
		
//		List<User> allUser = userDAO.getAllUsers();
//		for(User user : allUser)
//		{
//			System.out.println(user);
//			
//		}
		
		
		//insert restaurant
//		Scanner scan = new Scanner (System.in);
//		System.out.println("Enter the RestaurantName: ");
//		String RestaurantName = scan.nextLine();
//
//		System.out.println("Enter the RestaurantAddress: ");
//		String RestaurantAddress = scan.nextLine();
//
//		System.out.println("Enter the PhoneNumber: ");
//		String PhoneNumber = scan.nextLine();
////
//		System.out.println("Enter the Rating: ");
//		float Rating = scan.nextFloat();
////
//		System.out.println("Enter the DeliveryTiming: ");
//		int DeliveryTiming = scan.nextInt();
////
//		System.out.println("Enter the IsActive (true/false): ");
//		Boolean IsActive = scan.nextBoolean();
////
//		scan.nextLine(); //buffer c
//		System.out.println("Enter the Description: ");
//		String Description = scan.nextLine();
//		
//		
//		//restaurant object creation
//		Restaurant r=new Restaurant(RestaurantName,RestaurantAddress,PhoneNumber,Rating,DeliveryTiming,IsActive,Description);
////		//UserDAOImpl class object is created
//		RestaurantDAOImpl restaurantDAO=new RestaurantDAOImpl();
//		//addUser
//		restaurantDAO.addRestaurant(r);
//		
		
		//GET RESTAURANT
		
		RestaurantDAOImpl restaurantDAO = new RestaurantDAOImpl();
		
//		Restaurant r=restaurantDAO.getRestaurant(6);
//		System.out.println(r);
////		
		
		
		//update restaurant
	
	Restaurant r = restaurantDAO.getRestaurant(2);
		r.setRestaurantName("Meghana's Restaurant");
			restaurantDAO.updateRestaurant(r);
			System.out.println("Restaurant Updated");
//		
			
		
		
		//delete restaurant
//		
//		restaurantDAO.deleteRestaurant(13);
//		System.out.println("Restaurant deleted");
////		
		
		
//		List<Restaurant> allRestaurant = restaurantDAO.getAllRestaurant();
//		for(Restaurant restaurant : allRestaurant)
//		{
//			System.out.println(restaurant);
//			
//		}
		
		
		
		//menu
		
//		System.out.println("Enter the RestaurantID: ");
//		int RestaurantID = scan.nextInt();
//		
//		scan.nextLine();
//		
//		System.out.println("Enter the ItemName: ");
//		String ItemName = scan.nextLine();
//		
//		System.out.println("Enter the Description: ");
//		String Description = scan.nextLine();
//		
//		System.out.println("Enter the Price: ");
//		int Price = scan.nextInt();
//		
//		System.out.println("Enter the IsAvailable: ");
//		boolean IsAvailable = scan.nextBoolean();
//		
//		scan.nextLine();
//		
//		System.out.println("Enter the Category: ");
//		String Category = scan.nextLine();
//		
//		System.out.println("Enter the ImagePath: ");
//		String ImagePath = scan.nextLine();
//		
//		Menu m = new Menu(RestaurantID, ItemName,Description,Price,IsAvailable,Category,ImagePath);
//	
//		MenuDAOImpl menuDAO = new MenuDAOImpl();
//		menuDAO.addMenu(m);
//		System.out.println(m);
		
		
		
		
		MenuDAOImpl menuDAO = new MenuDAOImpl();
		
//		Menu r = menuDAO.getMenu(1);
//		System.out.println(r);
		
		
//		
//		Menu r = menuDAO.getMenu(1);
//		r.setItemName("ChickenBiryani");
//			menuDAO.updateMenu(r);
//			System.out.println("Menu Updated");
		
		
		
//		menuDAO.deleteMenu(2);
//		System.out.println("Menu deleted");
		
		
		
//		List<Menu> allMenu = menuDAO.getAllMenu();
//		for(Menu menu : allMenu)
//		{
//			System.out.println(menu);
//			
//		}
		
		
		
		
//		Order insert table
		
//
//        System.out.println("Enter the UserID: ");
//        int userID = scan.nextInt();
//
//        System.out.println("Enter the Total Amount: ");
//        BigDecimal totalAmount = scan.nextBigDecimal();
//
//        scan.nextLine();
//
//        System.out.println("Enter the Status: ");
//        String status = scan.nextLine();
//
//        System.out.println("Enter the Payment Method: ");
//        String paymentMethod = scan.nextLine();
//
//        System.out.println("Enter the RestaurantID: ");
//        int restaurantID = scan.nextInt();
//
//        LocalDateTime orderDate = LocalDateTime.now();
//
//        Order order = new Order(
//                userID,
//                orderDate,
//                totalAmount,
//                status,
//                paymentMethod,
//                restaurantID
//        );
//
//        OrderDAOImpl OrderDAO = new OrderDAOImpl();
//        OrderDAO.addOrder(order);
//
//        System.out.println(order);
		
		
		
		
//		OrderDAOImpl OrderDAO = new OrderDAOImpl();
		
//		Order o = OrderDAO.getOrder(1);
//		System.out.println(o);

        
		
		
//		Order o = OrderDAO.getOrder(1);
//		o.setRestaurantID(32);
//		OrderDAO.updateOrder(o);
//			System.out.println("Order Updated");
		
		
//		OrderDAO.deleteOrder(4);
//		System.out.println("Order deleted");
		
//		
//		List<Order> allOrder = OrderDAO.getAllOrder();
//		for(Order orders : allOrder)
//		{
//			System.out.println(orders);
//			
//		}
//		
		
		
		
		
		//orderItem
		
//		System.out.println("Enter the OrderID: ");
//      int OrderID = scan.nextInt();
//
//      System.out.println("Enter the MenuID: ");
//      int MenuID = scan.nextInt();
//
//      
//      System.out.println("Enter the Quantity: ");
//      int Quantity = scan.nextInt();
//
//      System.out.println("Enter the ItemTotal: ");
//      BigDecimal ItemTotal = scan.nextBigDecimal();
//
//     
//
//      OrderItem orderitems = new OrderItem(
//    		  OrderID ,
//              MenuID,
//              Quantity ,
//              ItemTotal
//      );
//
//      OrderItemDAOImpl OrderItemDAO = new OrderItemDAOImpl();
//      OrderItemDAO.addOrderItem(orderitems);
//
//      System.out.println(orderitems);
	
		
		
		OrderItemDAOImpl OrderItemDAO = new OrderItemDAOImpl();
		
//		OrderItem oi = OrderItemDAO.getOrderItem(1);
//		System.out.println(oi);
		
		
//		OrderItem o = OrderItemDAO.getOrderItem(1);
//		o.setQuantity(32);
//		OrderItemDAO.updateOrderItem(o);
//			System.out.println("OrderItem Updated");
		
		
		
//		
//		OrderItemDAO.deleteOrderItem(4);
//		System.out.println("OrderItemID deleted");
		
		
		
		List<OrderItem> allOrderItemID = OrderItemDAO.getAllOrderItems();
		for(OrderItem orderitems : allOrderItemID)
		{
			System.out.println(orderitems);
			
		}
}
	
	}


