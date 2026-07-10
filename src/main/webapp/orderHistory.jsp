
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.food.model.Order"%>

<%
List<Order> orderList = (List<Order>) request.getAttribute("orderList");
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>My Orders | Foodie</title>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:'Poppins',sans-serif;
}

body{
background:#f5f5f5;
}

/* NAVBAR */

.navbar{

display:flex;
justify-content:space-between;
align-items:center;

padding:20px 8%;

background:white;

box-shadow:0 3px 12px rgba(0,0,0,.08);

}

.logo{

font-size:32px;
font-weight:700;

color:#ff6b00;

}

.nav-links{

display:flex;
gap:30px;

}

.nav-links a{

text-decoration:none;

color:#333;

font-weight:500;

transition:.3s;

}

.nav-links a:hover{

color:#ff6b00;

}

/* CONTAINER */

.container{

width:90%;

max-width:1200px;

margin:40px auto;

}

.heading{

font-size:36px;

color:#333;

margin-bottom:30px;

text-align:center;

}

/* TABLE */

.table-card{

background:white;

border-radius:15px;

overflow:hidden;

box-shadow:0 5px 15px rgba(0,0,0,.08);

}

table{

width:100%;

border-collapse:collapse;

}

th{

background:#ff6b00;

color:white;

padding:18px;

font-size:16px;

}

td{

padding:18px;

text-align:center;

border-bottom:1px solid #eee;

color:#555;

}

tr:hover{

background:#fff3eb;

}

/* BUTTONS */

.detailsBtn{

display:inline-block;

padding:10px 18px;

background:#ff6b00;

color:white;

text-decoration:none;

border-radius:8px;

font-size:14px;

font-weight:600;

transition:.3s;

}

.detailsBtn:hover{

background:#e65c00;

}

.homeBtn{

display:inline-block;

margin-top:35px;

padding:14px 28px;

background:#ff6b00;

color:white;

text-decoration:none;

border-radius:8px;

font-weight:600;

transition:.3s;

}

.homeBtn:hover{

background:#e65c00;

}

/* EMPTY */

.empty{

background:white;

padding:60px;

border-radius:15px;

box-shadow:0 5px 15px rgba(0,0,0,.08);

text-align:center;

}

.empty h2{

color:#555;

margin-bottom:10px;

}

.empty p{

color:#777;

}

.center{

text-align:center;

}

/* FOOTER */

.footer{

margin-top:60px;

background:#1c1c1c;

color:white;

text-align:center;

padding:25px;

}

@media(max-width:900px){

.table-card{

overflow-x:auto;

}

table{

min-width:900px;

}

.navbar{

flex-direction:column;

gap:15px;

}

}

</style>

</head>

<body>

<nav class="navbar">

<div class="logo">

Foodie

</div>

<div class="nav-links">

<a href="callRestaurantServlet">Home</a>

<a href="cart.jsp">Cart</a>

<a href="profile">Profile</a>

<a href="orderHistory">My Orders</a>

</div>

</nav>

<div class="container">

<h1 class="heading">

My Orders History

</h1>

<%

if(orderList!=null && !orderList.isEmpty()){

%>

<div class="table-card">

<table>

<tr>

<th>Order ID</th>

<th>Order Date</th>

<th>Total Amount</th>

<th>Status</th>

<th>Payment</th>

<th>Action</th>

</tr>

<%

for(Order order:orderList){

%>

<tr>

<td>

#<%=order.getOrderID()%>

</td>

<td>

<%=order.getOrderDate()%>

</td>

<td>

₹ <%=order.getTotalAmount()%>

</td>

<td>

<%=order.getStatus()%>

</td>

<td>

<%=order.getPaymentMethod()%>

</td>

<td>

<a href="orderDetails?orderID=<%=order.getOrderID()%>"
class="detailsBtn">

View Details

</a>

<a href="trackOrder?orderID=<%=order.getOrderID()%>"
class="detailsBtn"
style="margin-left:10px;background:#28a745;">
Track Order
</a>

</td>

</tr>

<%

}

%>

</table>

</div>

<%

}
else{

%>

<div class="empty">

<h2>No Orders Yet</h2>

<br>

<p>

Looks like you haven't placed any orders.

</p>

</div>

<%

}

%>

<div class="center">

<a href="callRestaurantServlet" class="homeBtn">

Browse Restaurants

</a>

</div>

</div>

<footer class="footer">

© 2026 Foodie. All Rights Reserved.

</footer>

</body>
</html>