package com.food.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.food.DAO.MenuDAO;
import com.food.model.Menu;
import com.food.utility.DBConnection;

public class MenuDAOImpl implements MenuDAO{
	
	private final String INSERT_QUERY = " INSERT INTO menu(RestaurantID,ItemName,Description,Price,Rating,IsAvailable,Category,ImagePath)Values(?,?,?,?,?,?,?,?)";
	private static final String SELECT_QUERY = "SELECT * FROM menu where MenuID = ?";
	
	private static final String UPDATE_QUERY =
			"UPDATE menu SET RestaurantID=?, ItemName=?, Description=?, Price=?, Rating=?,IsAvailable=?, Category=?, ImagePath=? WHERE MenuID=?";
	
	private static final String DELETE_QUERY = "DELETE FROM Menu where MenuID =?";
	
//	private static final String SELECT_ALL_QUERY =" SELECT * FROM menu";
	
	private static final String SELECT_ALL_QUERY =
	        "SELECT * FROM menu WHERE RestaurantID = ?";
	
	private static final String SELECT_ALL_MENU =
			"SELECT * FROM menu";
	
	
	@Override
	public void addMenu(Menu menu) {
		
		
		Connection con = DBConnection .getConnection();
		
		try
		{
			PreparedStatement pstmt = con.prepareStatement(INSERT_QUERY);
			
			pstmt.setInt(1, menu.getRestaurantID());
			pstmt.setString(2, menu.getItemName());
			pstmt.setString(3, menu.getDescription());
			pstmt.setInt(4, menu.getPrice());
			pstmt.setFloat(5, menu.getRating());
			pstmt.setBoolean(6, menu.getIsAvailable());
			pstmt.setString(7, menu.getCategory());
			pstmt.setString(8, menu.getImagePath());
			
			int i = pstmt.executeUpdate();
			System.out.println(i+"row inserted");
		}
		catch(SQLException e)
		{
			e.printStackTrace();
		}
	}
	
	@Override
	public Menu getMenu(int menuID) {
		Menu menu = null;
		
		Connection connection = DBConnection.getConnection();
		try {
			PreparedStatement pstmt = connection.prepareStatement(SELECT_QUERY);
			
			pstmt.setInt(1, menuID);
			
			ResultSet res = pstmt.executeQuery();
			
			while(res.next())
			{
				int ID = res.getInt("MenuID");
				int RestaurantID = res.getInt("RestaurantID");
				String ItemName = res.getString("ItemName");
				String Description = res.getString("Description");
				int  Price= res.getInt("Price");
				float Rating = res.getFloat("Rating");
				boolean  IsAvailable= res.getBoolean("IsAvailable");
				String  Category= res.getString("Category");
				String  ImagePath= res.getString("ImagePath");
				
				
				 menu = new Menu(ID,RestaurantID,ItemName,Description,Price,Rating,IsAvailable,Category,ImagePath);
				
			}
			
			
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return menu;
	}

	@Override
	public void updateMenu(Menu menu) {


		Connection con = DBConnection .getConnection();
		
		try
		{
			PreparedStatement pstmt = con.prepareStatement(UPDATE_QUERY);
			
			pstmt.setInt(1, menu.getRestaurantID());
			pstmt.setString(2, menu.getItemName());
			pstmt.setString(3, menu.getDescription());
			pstmt.setInt(4, menu.getPrice());
			pstmt.setFloat(5, menu.getRating());
			pstmt.setBoolean(6, menu.getIsAvailable());
			pstmt.setString(7, menu.getCategory());
			pstmt.setString(8, menu.getImagePath());
			
			pstmt.setInt(9, menu.getMenuID()); 
			
			int i = pstmt.executeUpdate();
			System.out.println(i+"row inserted");
		}
		catch(SQLException e)
		{
			e.printStackTrace();
		}
	}
	

	@Override
	public void deleteMenu(int menuID) {
		Connection connection = DBConnection.getConnection(); 
		try {
			PreparedStatement pstmt = connection.prepareStatement(DELETE_QUERY);
			
			pstmt.setInt(1,menuID);
			
			pstmt.executeUpdate();
			
			
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
	}

	@Override
	public List<Menu> getAllMenu(int restaurantID) {

	    List<Menu> list = new ArrayList<>();

	    Connection connection = DBConnection.getConnection();

	    try {

	        PreparedStatement pstmt =
	                connection.prepareStatement(SELECT_ALL_QUERY);

	        pstmt.setInt(1, restaurantID);

	        ResultSet res = pstmt.executeQuery();

	        while(res.next()) {

	            int MenuID = res.getInt("MenuID");
	            int RestaurantID = res.getInt("RestaurantID");
	            String ItemName = res.getString("ItemName");
	            String Description = res.getString("Description");
	            int Price = res.getInt("Price");
	            float Rating = res.getFloat("Rating");
	            boolean IsAvailable = res.getBoolean("IsAvailable");
	            String Category = res.getString("Category");
	            String ImagePath = res.getString("ImagePath");

	            Menu menu = new Menu(
	                    MenuID,
	                    RestaurantID,
	                    ItemName,
	                    Description,
	                    Price,
	                    Rating,
	                    IsAvailable,
	                    Category,
	                    ImagePath);

	            list.add(menu);
	        }

	    } catch (SQLException e) {
	        e.printStackTrace();
	    }

	    return list;
	}
	
	@Override
	public List<Menu> getAllMenu() {

	    List<Menu> list = new ArrayList<>();

	    Connection connection = DBConnection.getConnection();

	    try {

	        Statement stmt = connection.createStatement();

	        ResultSet res = stmt.executeQuery(SELECT_ALL_MENU);

	        while (res.next()) {

	            Menu menu = new Menu(
	                    res.getInt("MenuID"),
	                    res.getInt("RestaurantID"),
	                    res.getString("ItemName"),
	                    res.getString("Description"),
	                    res.getInt("Price"),
	                    res.getFloat("Rating"),
	                    res.getBoolean("IsAvailable"),
	                    res.getString("Category"),
	                    res.getString("ImagePath")
	            );

	            list.add(menu);
	        }

	    } catch (SQLException e) {
	        e.printStackTrace();
	    }

	    return list;
	}
	
	

}