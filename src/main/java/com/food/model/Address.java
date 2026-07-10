package com.food.model;

public class Address {

    private int addressID;
    private int userID;
    private String fullName;
    private String mobile;
    private String addressType;
    private String houseNo;
    private String area;
    private String landmark;
    private String city;
    private String state;
    private String pincode;

    // Default Constructor
    public Address() {

    }

    // Constructor without AddressID
    public Address(int userID, String fullName, String mobile,
                   String addressType, String houseNo,
                    String area, String landmark,String city,
                   String state, String pincode) {

        this.userID = userID;
        this.fullName = fullName;
        this.mobile = mobile;
        this.addressType = addressType;
        this. houseNo= houseNo;
        this.area = area;
        this.landmark = landmark;
        this.city = city;
        this.state = state;
        this.pincode = pincode;
    }

    // Constructor with AddressID
    public Address(int addressID, int userID, String fullName,
                   String mobile, String addressType,String houseNo,String area,String landmark,
                   String city, String state, String pincode) {

        this.addressID = addressID;
        this.userID = userID;
        this.fullName = fullName;
        this.mobile = mobile;
        this.addressType = addressType;
        this.houseNo= houseNo;
        this.area = area;
        this.landmark = landmark;
        this.city = city;
        this.state = state;
        this.pincode = pincode;
    }

    public int getAddressID() {
        return addressID;
    }

    public void setAddressID(int addressID) {
        this.addressID = addressID;
    }

    public int getUserID() {
        return userID;
    }

    public void setUserID(int userID) {
        this.userID = userID;
    }

    public String getFullName() {
        return fullName;
    }

    public void setFullName(String fullName) {
        this.fullName = fullName;
    }

    public String getMobile() {
        return mobile;
    }

    public void setMobile(String mobile) {
        this.mobile = mobile;
    }

    public String getAddressType() {
        return addressType;
    }

    public void setAddressType(String addressType) {
        this.addressType = addressType;
    }
    public String getHouseNo() {
    	return houseNo;
    }
    
    public void setHouseNo(String houseNo) {
    	this.houseNo = houseNo;
    }
    
    public String getArea() {
    	return area;
    }
    
    public void setArea(String area) {
    	this.area = area;
    }
    public String getLandmark() {
    	return landmark;
    }
    
    public void setLandmark(String landmark) {
    	this.landmark = landmark;
    }
   

    
    public String getCity() {
        return city;
    }

    public void setCity(String city) {
        this.city = city;
    }

    public String getState() {
        return state;
    }

    public void setState(String state) {
        this.state = state;
    }

    public String getPincode() {
        return pincode;
    }

    public void setPincode(String pincode) {
        this.pincode = pincode;
    }

    @Override
    public String toString() {
    	return "Address [addressID=" + addressID +
    	        ", userID=" + userID +
    	        ", fullName=" + fullName +
    	        ", mobile=" + mobile +
    	        ", addressType=" + addressType +
    	        ", houseNo=" + houseNo +
    	        ", area=" + area +
    	        ", landmark=" + landmark +
    	        ", city=" + city +
    	        ", state=" + state +
    	        ", pincode=" + pincode + "]";
    }
}