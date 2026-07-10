package com.food.model;

import java.sql.Timestamp;

public class User {
	private int UserID;
	private String UserName;
	private String Password;
	private String Email;
	private String Address;
	private String Role;
	private Timestamp CreateDate;
	private Timestamp LastLoginDate;
	
	public User() {
		
	}
	

	


	public User(int userID, String userName, String password, String email, String address, String role,
			Timestamp createDate, Timestamp lastLoginDate) {
		super();
		this.UserID = userID;
		this.UserName = userName;
		this.Password = password;
		this.Email = email;
		this.Address = address;
		this.Role = role;
		this.CreateDate = createDate;
		this.LastLoginDate = lastLoginDate;
	}





	public User(String userName, String password, String email, String address, String role)
	{
		super();
		this.UserName = userName;
		this.Password = password;
		this.Email = email;
		this.Address = address;
		this.Role = role;
		
	}

	public int getUserID() {
		return UserID;
	}

	public void setUserID(int userID) {
		this.UserID = userID;
	}

	public String getUserName() {
		return UserName;
	}

	public void setUserName(String userName) {
		this.UserName = userName;
	}

	public String getPassword() {
		return Password;
	}

	public void setPassword(String password) {
		this.Password = password;
	}

	public String getEmail() {
		return Email;
	}

	public void setEmail(String email) {
		this.Email = email;
	}

	public String getAddress() {
		return Address;
	}

	public void setAddress(String address) {
		this.Address = address;
	}

	public String getRole() {
		return Role;
	}

	public void setRole(String role) {
		this.Role = role;
	}

	public Timestamp getCreateDate() {
		return CreateDate;
	}

	public void setCreateDate(Timestamp createDate) {
		this.CreateDate = createDate;
	}

	public Timestamp getLastLoginDate() {
		return LastLoginDate;
	}

	public void setLastLoginDate(Timestamp lastLoginDate) {
		this.LastLoginDate = lastLoginDate;
	}

	@Override
	public String toString() {
		return "User [UserID=" + UserID + ", UserName=" + UserName + ", Password=" + Password + ", Email=" + Email
				+ ", Address=" + Address + ", Role=" + Role + ", CreateDate=" + CreateDate + ", LastLoginDate="
				+ LastLoginDate + "]";
	}
	
	

	
}
