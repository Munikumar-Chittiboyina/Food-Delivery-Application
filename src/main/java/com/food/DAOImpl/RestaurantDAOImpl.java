package com.food.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

import java.util.ArrayList;
import java.util.List;

import com.food.DAO.RestaurantDAO;
import com.food.model.Restaurant;

import com.food.utility.DBConnection;

public class RestaurantDAOImpl implements RestaurantDAO{
			private static final String INSERT_QUERY =
			"INSERT INTO restaurant(RestaurantName,RestaurantAddress,PhoneNumber,Rating,CuisineType,DeliveryTiming,IsActive,Description,ImagePath) VALUES(?,?,?,?,?,?,?,?,?)";

			private static final String SELECT_QUERY =
			"SELECT * FROM restaurant WHERE RestaurantID=?";

			private static final String UPDATE_QUERY =
			"UPDATE restaurant SET RestaurantName=?, RestaurantAddress=?, PhoneNumber=?, Rating=?,CuisineType=?, DeliveryTiming=?, IsActive=?, Description=?, ImagePath=? WHERE RestaurantID=?";

			private static final String DELETE_QUERY =
			"DELETE FROM restaurant WHERE RestaurantID=?";

			private static final String SELECT_ALL_QUERY =
			"SELECT * FROM restaurant";
			
			private static Restaurant restaurant = null;

			@Override
			public void addRestaurant(Restaurant Restaurant) {
				Connection connection = DBConnection.getConnection();
				
				 try {

				        PreparedStatement pstmt = connection.prepareStatement(INSERT_QUERY);

				        pstmt.setString(1, Restaurant.getRestaurantName());
				        pstmt.setString(2, Restaurant.getRestaurantAddress());
				        pstmt.setString(3, Restaurant.getPhoneNumber());
				        pstmt.setFloat(4, Restaurant.getRating());
				        pstmt.setString(5, Restaurant.getCuisineType());
				        pstmt.setInt(6, Restaurant.getDeliveryTiming());
				        pstmt.setBoolean(7, Restaurant.getIsActive());
				        pstmt.setString(8, Restaurant.getDescription());
				        pstmt.setString(9, Restaurant.getImagePath());

				        int i = pstmt.executeUpdate();

				        System.out.println(i + " row inserted");

				    } 
				    catch (SQLException e) {
				        e.printStackTrace();
				    }
				}
			@Override
			public Restaurant getRestaurant(int RestaurantID) {

			    Restaurant restaurant = null;

			    Connection connection = DBConnection.getConnection();

			    try {
			        PreparedStatement pstmt = connection.prepareStatement(SELECT_QUERY);

			        pstmt.setInt(1, RestaurantID);

			        ResultSet res = pstmt.executeQuery();

			        while (res.next()) {

			            int ID = res.getInt("RestaurantID");
			            String RestaurantName = res.getString("RestaurantName");
			            String RestaurantAddress = res.getString("RestaurantAddress");
			            String PhoneNumber = res.getString("PhoneNumber");
			            float Rating = res.getFloat("Rating");
			            String CuisineType = res.getString("CuisineType");
			            int DeliveryTiming = res.getInt("DeliveryTiming");
			            boolean IsActive = res.getBoolean("IsActive");
			            String Description = res.getString("Description");
			            String ImagePath = res.getString("ImagePath");

			            restaurant = new Restaurant(
			            		ID,
			            		RestaurantName,
			            		RestaurantAddress,
			            		PhoneNumber,
			            		Rating,
			            		CuisineType,
			            		DeliveryTiming,
			            		IsActive,
			            		Description,
			            		ImagePath
			            	);
			        }

			    } catch (SQLException e) {

			        e.printStackTrace();
			    }

			    return restaurant;
			}


			@Override
			public void updateRestaurant(Restaurant restaurant) {

				
				
				Connection connection = DBConnection.getConnection();

				try {

					PreparedStatement pstmt = connection.prepareStatement(UPDATE_QUERY);

					pstmt.setString(1, restaurant.getRestaurantName());
					pstmt.setString(2, restaurant.getRestaurantAddress());
					pstmt.setString(3, restaurant.getPhoneNumber());
					pstmt.setFloat(4, restaurant.getRating());
					pstmt.setString(5, restaurant.getCuisineType());
					pstmt.setInt(6, restaurant.getDeliveryTiming());
					pstmt.setBoolean(7, restaurant.getIsActive());
					pstmt.setString(8, restaurant.getDescription());
					pstmt.setString(9, restaurant.getImagePath());

					pstmt.setInt(10, restaurant.getRestaurantID());

					int i = pstmt.executeUpdate();

					System.out.println(i + " row updated");

				}
				catch (SQLException e) {
					e.printStackTrace();
				}
			}
			
			@Override
			public void deleteRestaurant(int RestaurantID) {
				
				Connection connection = DBConnection.getConnection(); 
				try {
					PreparedStatement pstmt = connection.prepareStatement(DELETE_QUERY);
					
					pstmt.setInt(1,RestaurantID);
					
					
					int i = pstmt.executeUpdate();

					System.out.println(i + " row deleted");
					
					
					
				} catch (SQLException e) {
					// TODO Auto-generated catch block
					e.printStackTrace();
				
				}
			}

			@Override
			public List<Restaurant> getAllRestaurant() {

				List<Restaurant> list = new ArrayList<Restaurant>();
				
				Connection connection = DBConnection.getConnection(); 
				
				try {
					Statement stmt = connection.createStatement();
					ResultSet res = stmt.executeQuery(SELECT_ALL_QUERY);
					while(res.next())
					{

			            int ID = res.getInt("RestaurantID");
			            String RestaurantName = res.getString("RestaurantName");
			            String RestaurantAddress = res.getString("RestaurantAddress");
			            String PhoneNumber = res.getString("PhoneNumber");
			            float Rating = res.getFloat("Rating");
			            String CuisineType = res.getString("CuisineType");
			            int DeliveryTiming = res.getInt("DeliveryTiming");
			            boolean IsActive = res.getBoolean("IsActive");
			            String Description = res.getString("Description");
			            String ImagePath = res.getString("ImagePath");
			            
			            restaurant = new Restaurant(
			            		ID,
			            		RestaurantName,
			            		RestaurantAddress,
			            		PhoneNumber,
			            		Rating,
			            		CuisineType,
			            		DeliveryTiming,
			            		IsActive,
			            		Description,
			            		ImagePath
			            	);
			            
			            list.add(restaurant);
					}
				} catch (SQLException e) {
					e.printStackTrace();
				}
				
				
				
				return list;
				
				
			}
			
			
			@Override
			public List<Restaurant> searchRestaurant(String keyword) {

			    List<Restaurant> list = new ArrayList<>();

			    String SEARCH_QUERY =
			    	    "SELECT * FROM restaurant " +
			    	    "WHERE RestaurantName LIKE ? " +
			    	    "OR CuisineType LIKE ? " +
			    	    "OR RestaurantAddress LIKE ?";

			    Connection connection = DBConnection.getConnection();

			    try {

			        PreparedStatement pstmt = connection.prepareStatement(SEARCH_QUERY);

			        pstmt.setString(1, "%" + keyword + "%");
			        pstmt.setString(2, "%" + keyword + "%");
			        pstmt.setString(3, "%" + keyword + "%");

			        ResultSet res = pstmt.executeQuery();

			        while(res.next()) {

			            Restaurant restaurant = new Restaurant(

			                    res.getInt("RestaurantID"),
			                    res.getString("RestaurantName"),
			                    res.getString("RestaurantAddress"),
			                    res.getString("PhoneNumber"),
			                    res.getFloat("Rating"),
			                    res.getString("CuisineType"),
			                    res.getInt("DeliveryTiming"),
			                    res.getBoolean("IsActive"),
			                    res.getString("Description"),
			                    res.getString("ImagePath")

			            );

			            list.add(restaurant);
			        }

			    }
			    catch(Exception e) {
			        e.printStackTrace();
			    }

			    return list;
			}
			
			public List<Restaurant> searchByCuisine(String cuisine) {

			    List<Restaurant> list = new ArrayList<>();

			    String sql = "SELECT * FROM restaurant WHERE CuisineType LIKE ?";

			    Connection con = DBConnection.getConnection();

			    try {
			        PreparedStatement ps = con.prepareStatement(sql);

			        ps.setString(1, "%" + cuisine + "%");

			        ResultSet rs = ps.executeQuery();

			        while(rs.next()) {

			            Restaurant r = new Restaurant(
			                rs.getInt("RestaurantID"),
			                rs.getString("RestaurantName"),
			                rs.getString("RestaurantAddress"),
			                rs.getString("PhoneNumber"),
			                rs.getFloat("Rating"),
			                rs.getString("CuisineType"),
			                rs.getInt("DeliveryTiming"),
			                rs.getBoolean("IsActive"),
			                rs.getString("Description"),
			                rs.getString("ImagePath")
			            );

			            list.add(r);
			        }

			    } catch(Exception e) {
			        e.printStackTrace();
			    }

			    return list;
			}
			
			
			
			
}
