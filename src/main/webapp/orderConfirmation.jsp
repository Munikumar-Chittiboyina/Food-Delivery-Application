<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.food.DAOImpl.RestaurantDAOImpl"%>
<%@ page import="com.food.model.Restaurant"%>

<%
Integer restaurantId = (Integer)session.getAttribute("restaurantID");

RestaurantDAOImpl dao = new RestaurantDAOImpl();
Restaurant restaurant = dao.getRestaurant(restaurantId);
%>



<%
Integer orderID = (Integer)session.getAttribute("OrderID");
Double finalAmount = (Double)session.getAttribute("finalAmount");
String paymentMethod = (String)session.getAttribute("paymentMethod");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Foodie | Order Confirmation</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Segoe UI',sans-serif;
}

body{
    background:#f5f5f5;
}

/* Navbar */

.navbar{
    background:#fff;
    padding:18px 8%;
    display:flex;
    justify-content:space-between;
    align-items:center;
    box-shadow:0 2px 15px rgba(0,0,0,.08);
}

.logo{
    font-size:32px;
    font-weight:bold;
    color:#ff5200;
}

.nav-links a{
    text-decoration:none;
    color:#333;
    margin-left:25px;
    font-weight:600;
}

.nav-links a:hover{
    color:#ff5200;
}

/* Main */

.container{
    width:90%;
    max-width:700px;
    margin:50px auto;
}

/* Success */

.success-box{
    background:#fff;
    border-radius:20px;
    padding:40px;
    text-align:center;
    box-shadow:0 5px 20px rgba(0,0,0,.08);
}

.tick{
    width:90px;
    height:90px;
    background:#22c55e;
    color:white;
    border-radius:50%;
    margin:auto;
    font-size:55px;
    line-height:90px;
}

.success-box h1{
    color:#ff5200;
    margin-top:20px;
}

.success-box p{
    color:#666;
    margin-top:10px;
    font-size:17px;
}

/* Details */

.details{
    margin-top:35px;
    border:1px solid #eee;
    border-radius:15px;
    overflow:hidden;
}

.row{
    display:flex;
    justify-content:space-between;
    padding:18px 25px;
    border-bottom:1px solid #eee;
}

.row:last-child{
    border-bottom:none;
}

.label{
    color:#777;
    font-weight:600;
}

.value{
    font-weight:bold;
    color:#222;
}

.status{
    color:#22c55e;
}

.delivery{
    margin-top:25px;
    background:#fff7ec;
    border-left:5px solid #ff5200;
    padding:18px;
    border-radius:10px;
    color:#444;
}

/* Buttons */

.buttons{
    display:flex;
    gap:15px;
    margin-top:35px;
}

.btn{
    flex:1;
    text-decoration:none;
    text-align:center;
    padding:14px;
    border-radius:10px;
    font-weight:bold;
    transition:.3s;
}

.orange{
    background:#ff5200;
    color:white;
}

.orange:hover{
    background:#e64a00;
}

.white{
    border:2px solid #ff5200;
    color:#ff5200;
    background:white;
}

.white:hover{
    background:#fff3ec;
}

.full-btn{
    display:block;
    margin-top:15px;
    text-decoration:none;
    text-align:center;
    background:#ff5200;
    color:white;
    padding:15px;
    border-radius:10px;
    font-weight:bold;
}

.full-btn:hover{
    background:#e64a00;
}

/* Footer */

.footer{
    text-align:center;
    margin-top:35px;
    color:#666;
    font-size:18px;
}

.footer h3{
    color:#ff5200;
    margin-bottom:10px;
}

@media(max-width:768px){

.buttons{
    flex-direction:column;
}

.navbar{
    flex-direction:column;
    gap:15px;
}

.row{
    font-size:15px;
}

}

</style>

</head>

<body>

<div class="navbar">

    <div class="logo">Foodie</div>

    <div class="nav-links">
        <a href="callRestaurantServlet">Home</a>
        <a href="orderHistory">My Orders</a>
    </div>

</div>

<div class="container">

<div class="success-box">

<div class="tick">
✓
</div>

<h1>Order Placed Successfully!</h1>

<p>
Your delicious food is being prepared by the restaurant.
</p>

<div class="details">

<div class="row">
<div class="label">Order ID</div>
<div class="value"><%=orderID%></div>
</div>

<div class="row">
<div class="label">Payment Method</div>
<div class="value"><%=paymentMethod%></div>
</div>

<div class="row">
<div class="label">Total Amount</div>
<div class="value">
₹<%=String.format("%.2f",finalAmount)%>
</div>
</div>

<div class="row">
<div class="label">Order Status</div>
<div class="value status">
Confirmed
</div>
</div>

<%
Integer deliveryTime = (Integer)session.getAttribute("deliveryTime");
%>

<div class="row">
    <div class="label">Estimated Delivery</div>
    <div class="value">
        <%=deliveryTime%> Minutes
    </div>
</div>

</div>

<div class="delivery">

🚚 Your order has been sent to the restaurant.<br><br>

Our delivery partner will pick up your food shortly and deliver it to your address.

</div>

<div class="buttons">

<a href="trackOrder?orderID=<%=orderID%>" class="btn orange">
Track Order
</a>

<a href="orderHistory" class="btn white">
View My Orders
</a>

</div>

<a href="callRestaurantServlet" class="full-btn">
Browse Restaurants
</a>

<div class="footer">

<h3>❤️ Thank You for Choosing Foodie ❤️</h3>

<p>
We appreciate your order.<br>
Enjoy your meal and have a wonderful day!
</p>

</div>

</div>

</div>

</body>
</html>