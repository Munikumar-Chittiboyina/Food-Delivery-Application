<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.food.model.Order"%>

<%
Order order = (Order) request.getAttribute("order");

String status = order.getStatus();

boolean confirmed = true;
boolean preparing = false;
boolean outForDelivery = false;
boolean delivered = false;

if(status.equalsIgnoreCase("Preparing")){
    preparing = true;
}
else if(status.equalsIgnoreCase("Out for Delivery")){
    preparing = true;
    outForDelivery = true;
}
else if(status.equalsIgnoreCase("Delivered")){
    preparing = true;
    outForDelivery = true;
    delivered = true;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Track Order</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Segoe UI,sans-serif;
}

body{
    background:#f5f5f5;
}

.container{

    width:700px;
    margin:50px auto;
    background:white;
    border-radius:15px;
    padding:40px;
    box-shadow:0 5px 20px rgba(0,0,0,.1);

}

h1{

    text-align:center;
    color:#ff5200;
    margin-bottom:40px;

}

.timeline{

    position:relative;
    margin-left:50px;

}

.timeline::before{

    content:"";
    position:absolute;
    left:20px;
    top:0;
    width:4px;
    height:100%;
    background:#ddd;

}

.step{

    display:flex;
    align-items:center;
    margin-bottom:40px;
    position:relative;

}

.circle{

    width:40px;
    height:40px;
    border-radius:50%;
    background:#ccc;
    color:white;
    text-align:center;
    line-height:40px;
    font-weight:bold;
    z-index:2;

}

.active{

    background:#22c55e;

}

.text{

    margin-left:20px;

}

.text h3{

    color:#333;

}

.text p{

    color:#777;

}

.current{

    margin-top:30px;
    text-align:center;
    font-size:22px;

}

.current span{

    color:#ff5200;
    font-weight:bold;

}

.button{

    display:block;
    margin-top:40px;
    text-align:center;
    text-decoration:none;
    background:#ff5200;
    color:white;
    padding:15px;
    border-radius:10px;
    font-weight:bold;

}

.button:hover{

    background:#e64a00;

}

</style>

</head>

<body>

<div class="container">

<h1>Track Your Order</h1>

<div class="timeline">

<div class="step">

<div class="circle active">✓</div>

<div class="text">

<h3>Order Confirmed</h3>

<p>Your order has been received.</p>

</div>

</div>

<div class="step">

<div class="circle <%= preparing ? "active" : "" %>">

<%= preparing ? "✓" : "2" %>

</div>

<div class="text">

<h3>Preparing Food</h3>

<p>Restaurant is preparing your meal.</p>

</div>

</div>

<div class="step">

<div class="circle <%= outForDelivery ? "active" : "" %>">

<%= outForDelivery ? "✓" : "3" %>

</div>

<div class="text">

<h3>Out for Delivery</h3>

<p>Your order is on the way.</p>

</div>

</div>

<div class="step">

<div class="circle <%= delivered ? "active" : "" %>">

<%= delivered ? "✓" : "4" %>

</div>

<div class="text">

<h3>Delivered</h3>

<p>Enjoy your delicious food.</p>

</div>

</div>

</div>

<div class="current">

Current Status :

<span>

<%=status%>

</span>

</div>

<a href="orderHistory" class="button">

Back to My Orders

</a>

</div>

</body>

</html>