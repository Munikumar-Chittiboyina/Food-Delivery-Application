package com.food.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import com.food.DAO.UserDAO;
import com.food.model.User;
import com.food.utility.DBConnection;

public class UserDAOImpl implements UserDAO{

	private final String INSERT_QUERY = " INSERT INTO user(UserName,Password,Email,Address,Role,CreateDate,LastLoginDate)Values(?,?,?,?,?,?,?)";
	private static final String SELECT_QUERY = "SELECT * FROM user where UserID = ?";
	
	private static final String UPDATE_QUERY = "UPDATE user SET UserName = ?, Password = ?, Email = ?,Address = ?,Role = ?,LastLoginDate = ? where UserID = ?";
	
	private static final String DELETE_QUERY = "DELETE FROM User where UserID =?";
	
	private static final String SELECT_ALL_QUERY =" SELECT * FROM user";
	
	private static final String LOGIN_QUERY =
	        "SELECT * FROM user WHERE Email = ?";
	
	private static final String User = null;
	@Override
	public int addUser(User user) {

	    

	    Connection con = DBConnection.getConnection();
	    

	    try {
	        PreparedStatement pstmt = con.prepareStatement(INSERT_QUERY);

	        pstmt.setString(1, user.getUserName());
	        pstmt.setString(2, user.getPassword());
	        pstmt.setString(3, user.getEmail());
	        pstmt.setString(4, user.getAddress());
	        pstmt.setString(5, user.getRole());

	        pstmt.setTimestamp(6, new Timestamp(System.currentTimeMillis()));
	        pstmt.setTimestamp(7, new Timestamp(System.currentTimeMillis()));

	        int i = pstmt.executeUpdate();

	        System.out.println(i + " row inserted");

	        return i;

	    } catch(SQLException e) {
	        e.printStackTrace();
	    }

	    return 0;
	}
	

	@Override
	public User getUser(int UserID) {
		User user = null;
		
		Connection connection = DBConnection.getConnection();
		try {
			PreparedStatement pstmt = connection.prepareStatement(SELECT_QUERY);
			
			pstmt.setInt(1, UserID);
			
			ResultSet res = pstmt.executeQuery();
			
			while(res.next())
			{
				int ID = res.getInt("UserID");
				String UserName = res.getString("UserName");
				String Password = res.getString("Password");
				String  Email= res.getString("Email");
				String  Address= res.getString("Address");
				String  Role= res.getString("Role");
				Timestamp CreateDate = res.getTimestamp("CreateDate");
				Timestamp LastLoginDate = res.getTimestamp("LastLoginDate");
				
				 user = new User(UserID,UserName,Password,Email,Address,Role,CreateDate,LastLoginDate);
				
			}
			
			
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return user;
	}

	@Override
	public void updateUser(User User) {
		Connection connection = DBConnection.getConnection(); 
		try {
			PreparedStatement pstmt = connection.prepareStatement(UPDATE_QUERY);
			
			pstmt.setString(1, User.getUserName());
			pstmt.setString(2, User.getPassword());
			pstmt.setString(3, User.getEmail());
			pstmt.setString(4, User.getAddress());
			pstmt.setString(5, User.getRole());
			
			pstmt.setTimestamp(6, new Timestamp(System.currentTimeMillis()));			
			pstmt.setInt(7,User.getUserID());
			pstmt.executeUpdate();
			
			
			
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
	}

	@Override
	public void deleteUser(int UserID) {
		Connection connection = DBConnection.getConnection(); 
		try {
			PreparedStatement pstmt = connection.prepareStatement(DELETE_QUERY);
			
			pstmt.setInt(1,UserID);
			
			pstmt.executeUpdate();
			
			
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		
	}

	@Override
	public List<User> getAllUsers() {
		
		List<User> list = new ArrayList<User>();
		
		Connection connection = DBConnection.getConnection(); 
		
		try {
			Statement stmt = connection.createStatement();
			ResultSet res = stmt.executeQuery(SELECT_ALL_QUERY);
			while(res.next())
			{
				int UserID = res.getInt("UserID");
				String UserName = res.getString("UserName");
				String Password = res.getString("Password");
				String  Email= res.getString("Email");
				String  Address= res.getString("Address");
				String  Role= res.getString("Role");
				Timestamp CreateDate = res.getTimestamp("CreateDate");
				Timestamp LastLoginDate = res.getTimestamp("LastLoginDate");
				
				User user = new User(UserID,UserName,Password,Email,Address,Role,CreateDate,LastLoginDate);
				list.add(user);
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		
		
		return list;
	}
	
	@Override
	public User getUserByEmail(String email) {

	    User user = null;
	    String sql = "SELECT  * FROM user WHERE Email = ?";

	    try {
	        Connection con = DBConnection.getConnection();

	        PreparedStatement pstmt =
	                con.prepareStatement(LOGIN_QUERY);

	        pstmt.setString(1, email);

	        ResultSet rs = pstmt.executeQuery();

	        if(rs.next()) {

	            user = new User(
	                    rs.getInt("UserID"),
	                    rs.getString("UserName"),
	                    rs.getString("Password"),
	                    rs.getString("Email"),
	                    rs.getString("Address"),
	                    rs.getString("Role"),
	                    rs.getTimestamp("CreateDate"),
	                    rs.getTimestamp("LastLoginDate")
	            );
	        }

	    } catch(Exception e) {
	        e.printStackTrace();
	    }

	    return user;
	}
	
	
	
	
	

}
