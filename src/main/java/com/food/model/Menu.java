package com.food.model;

public class Menu {
	
	private int MenuID;
	private int RestaurantID;
	private String ItemName;
	private String Description;
	private int Price;
	private float Rating;
	private boolean IsAvailable;
	private String Category;
	private String ImagePath;
	
	//Zero parameterized constructor
	public Menu() {
		
	}
	
	//constructors
		
	public Menu(int menuID, int restaurantID, String itemName, String description, int price,float rating, boolean isAvailable,
			String category, String imagePath) {
		super();
		this.MenuID = menuID;
		this.RestaurantID = restaurantID;
		this.ItemName = itemName;
		this.Description = description;
		this.Price = price;
		this.Rating = rating;
		this.IsAvailable = isAvailable;
		this.Category = category;
		this.ImagePath = imagePath;
	}

	//costructor fields

	public Menu(int restaurantID, String itemName, String description, float rating,int price, boolean isAvailable,
			String category, String imagePath) {
		super();
		
		this.RestaurantID = restaurantID;
		this.ItemName = itemName;
		this.Description = description;
		this.Price = price;
		this.Rating = rating;
		this.IsAvailable = isAvailable;
		this.Category = category;
		this.ImagePath = imagePath;
	}

	public int getMenuID() {
		return MenuID;
	}

	public void setMenuID(int menuID) {
		MenuID = menuID;
	}

	public int getRestaurantID() {
		return RestaurantID;
	}

	public void setRestaurantID(int restaurantID) {
		RestaurantID = restaurantID;
	}

	public String getItemName() {
		return ItemName;
	}

	public void setItemName(String itemName) {
		ItemName = itemName;
	}

	public String getDescription() {
		return Description;
	}

	public void setDescription(String description) {
		Description = description;
	}

	public int getPrice() {
		return Price;
	}

	public void setPrice(int price) {
		Price = price;
	}

	public boolean getIsAvailable() {
		return IsAvailable;
	}
	public float getRating() {
		return Rating;
	}
	public void setRating(float rating) {
		Rating = rating;
	}

	public void setIsAvailable(boolean isAvailable) {
		IsAvailable = isAvailable;
	}

	public String getCategory() {
		return Category;
	}

	public void setCategory(String category) {
		Category = category;
	}

	public String getImagePath() {
		return ImagePath;
	}

	public void setImagePath(String imagePath) {
		ImagePath = imagePath;
	}

	@Override
	public String toString() {
		return "Menu [MenuID=" + MenuID + ", RestaurantID=" + RestaurantID + ", ItemName=" + ItemName + ", Description="
				+ Description + ", Price=" + Price + ",Rating= " + Rating + ",IsAvailable=" + IsAvailable + ", Category=" + Category
				+ ", ImagePath=" + ImagePath + "]";
	}

	
	
	
	
	
	

}