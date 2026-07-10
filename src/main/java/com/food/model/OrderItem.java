package com.food.model;

public class OrderItem {

    private int OrderItemID;
    private int OrderID;
    private int MenuID;
    private int Quantity;
    private Double ItemTotal;

    // New Fields (for Order Details page)
    private String ItemName;
    private int Price;
    private String ImagePath;

    // Zero Parameterized Constructor
    public OrderItem() {

    }

    // Constructor without OrderItemID
    public OrderItem(int orderID, int menuID, int quantity, Double itemTotal) {
        super();
        this.OrderID = orderID;
        this.MenuID = menuID;
        this.Quantity = quantity;
        this.ItemTotal = itemTotal;
    }

    // Constructor with OrderItemID
    public OrderItem(int orderItemID, int orderID, int menuID, int quantity, Double itemTotal) {
        super();
        this.OrderItemID = orderItemID;
        this.OrderID = orderID;
        this.MenuID = menuID;
        this.Quantity = quantity;
        this.ItemTotal = itemTotal;
    }

    public int getOrderItemID() {
        return OrderItemID;
    }

    public void setOrderItemID(int orderItemID) {
        OrderItemID = orderItemID;
    }

    public int getOrderID() {
        return OrderID;
    }

    public void setOrderID(int orderID) {
        OrderID = orderID;
    }

    public int getMenuID() {
        return MenuID;
    }

    public void setMenuID(int menuID) {
        MenuID = menuID;
    }

    public int getQuantity() {
        return Quantity;
    }

    public void setQuantity(int quantity) {
        Quantity = quantity;
    }

    public Double getItemTotal() {
        return ItemTotal;
    }

    public void setItemTotal(Double itemTotal) {
        ItemTotal = itemTotal;
    }

    // New Getters and Setters

    public String getItemName() {
        return ItemName;
    }

    public void setItemName(String itemName) {
        ItemName = itemName;
    }

    public int getPrice() {
        return Price;
    }

    public void setPrice(int price) {
        Price = price;
    }

    public String getImagePath() {
        return ImagePath;
    }

    public void setImagePath(String imagePath) {
        ImagePath = imagePath;
    }

    @Override
    public String toString() {
        return "OrderItem [OrderItemID=" + OrderItemID
                + ", OrderID=" + OrderID
                + ", MenuID=" + MenuID
                + ", Quantity=" + Quantity
                + ", ItemTotal=" + ItemTotal
                + ", ItemName=" + ItemName
                + ", Price=" + Price
                + ", ImagePath=" + ImagePath + "]";
    }

}