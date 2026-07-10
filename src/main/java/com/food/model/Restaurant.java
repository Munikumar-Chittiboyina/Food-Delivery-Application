package com.food.model;

public class Restaurant {
	private int RestaurantID;
	private String RestaurantName;
	private String RestaurantAddress;
	private String PhoneNumber;
	private float Rating;
	private String CuisineType;
	private int DeliveryTiming;
	private Boolean IsActive;
	private String Description;
	private String ImagePath;
	
	
	//zero parameterized constructor
		public Restaurant() {
			
		}

	//constructor fields
	public Restaurant(int restaurantID,
			String restaurantName,
			String restaurantAddress,
			String phoneNumber,
			float rating,
			String cuisineType,
			int deliveryTiming,
			Boolean isActive,
			String description,
			 String imagePath) {

		this.RestaurantID = restaurantID;
		this.RestaurantName = restaurantName;
		this.RestaurantAddress = restaurantAddress;
		this.PhoneNumber = phoneNumber;
		this.Rating = rating;
		this.CuisineType = cuisineType;
		this.DeliveryTiming = deliveryTiming;
		this.IsActive = isActive;
		this.Description = description;
		this.ImagePath = imagePath;
	}
	//parameterized constructor
		public Restaurant(String restaurantName, String restaurantAddress, String phoneNumber, float rating,String cuisineType,
				int deliveryTiming, boolean isActive, String description,String imagePath) {
			super();
			this.RestaurantName = restaurantName;
			this.RestaurantAddress = restaurantAddress;
			this.PhoneNumber = phoneNumber;
			this.Rating = rating;
			this.CuisineType = cuisineType;
			this.DeliveryTiming = deliveryTiming;
			this.IsActive = isActive;
			this.Description = description;
			this.ImagePath = imagePath;
		}

	public int getRestaurantID() {
		return RestaurantID;
	}

	public void setRestaurantID(int restaurantID) {
		RestaurantID = restaurantID;
	}

	public String getRestaurantName() {
		return RestaurantName;
	}

	public void setRestaurantName(String restaurantName) {
		RestaurantName = restaurantName;
	}

	public String getRestaurantAddress() {
		return RestaurantAddress;
	}

	public void setRestaurantAddress(String restaurantAddress) {
		RestaurantAddress = restaurantAddress;
	}

	public String getPhoneNumber() {
		return PhoneNumber;
	}

	public void setPhoneNumber(String phoneNumber) {
		PhoneNumber = phoneNumber;
	}

	public float getRating() {
		return Rating;
	}
	public String  getCuisineType() {
		return CuisineType;
	}

	public void setRating(float rating) {
		Rating = rating;
	}
	public void setCuisineType(String  cuisineType) {
		CuisineType = cuisineType;
	}
	

	public int getDeliveryTiming() {
		return DeliveryTiming;
	}

	public void setDeliveryTiming(int deliveryTiming) {
		DeliveryTiming = deliveryTiming;
	}

	public Boolean getIsActive() {
		return IsActive;
	}

	public void setActive(Boolean isActive) {
		this.IsActive = isActive;
	}

	public String getDescription() {
		return Description;
	}

	public void setDescription(String description) {
		Description = description;
	}
	public String getImagePath() {
		return ImagePath;
	}
	
	public void setImagePath(String imagePath) {
		ImagePath = imagePath;
	}
	
	
	//to string
	@Override
	public String toString() {
		return "Restaurant [RestaurantID=" + RestaurantID + ", RestaurantName=" + RestaurantName
				+ ", RestaurantAddress=" + RestaurantAddress + ", PhoneNumber=" + PhoneNumber + ", Rating=" + Rating
				+ ", CuisineType=" + CuisineType + ", DeliveryTiming=" + DeliveryTiming + ", IsActive=" + IsActive
				+ ", Description=" + Description + ", ImagePath=" + ImagePath + "]";
	}

	
	
	}

	

	
	


