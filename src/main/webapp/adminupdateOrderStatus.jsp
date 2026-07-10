<%@page import="com.food.model.Order"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%
if(session.getAttribute("admin")==null){
    response.sendRedirect("adminLogin.jsp");
    return;
}

Order order = (Order)request.getAttribute("order");
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Update Order Status</title>

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:Arial,sans-serif;
}

body{
background:#f4f4f4;
}

.container{
width:450px;
margin:60px auto;
background:white;
padding:30px;
border-radius:10px;
box-shadow:0 0 10px rgba(0,0,0,.2);
}

h2{
text-align:center;
margin-bottom:25px;
color:#ff6b00;
}

label{
display:block;
margin-top:15px;
margin-bottom:8px;
font-weight:bold;
}

input,
select{
width:100%;
padding:10px;
font-size:16px;
}

.buttons{
display:flex;
justify-content:space-between;
margin-top:30px;
}

.btn{
padding:12px 25px;
border:none;
border-radius:5px;
cursor:pointer;
font-size:16px;
text-decoration:none;
text-align:center;
}

.save{
background:#28a745;
color:white;
}

.save:hover{
background:#218838;
}

.cancel{
background:#dc3545;
color:white;
}

.cancel:hover{
background:#c82333;
}

</style>

</head>

<body>

<div class="container">

<h2>Update Order Status</h2>

<form action="updateOrderStatus" method="post">

<input type="hidden"
name="orderID"
value="<%=order.getOrderID()%>">

<label>Order ID</label>

<input
type="text"
value="<%=order.getOrderID()%>"
readonly>

<label>User ID</label>

<input
type="text"
value="<%=order.getUserID()%>"
readonly>

<label>Current Status</label>

<select name="status">

<option value="Confirmed"
<%=order.getStatus().equals("Confirmed")?"selected":""%>>
Confirmed
</option>

<option value="Preparing"
<%=order.getStatus().equals("Preparing")?"selected":""%>>
Preparing
</option>

<option value="Out for Delivery"
<%=order.getStatus().equals("Out for Delivery")?"selected":""%>>
Out for Delivery
</option>

<option value="Delivered"
<%=order.getStatus().equals("Delivered")?"selected":""%>>
Delivered
</option>

<option value="Cancelled"
<%=order.getStatus().equals("Cancelled")?"selected":""%>>
Cancelled
</option>

</select>

<div class="buttons">

<button class="btn save" type="submit">
Save
</button>

<a href="manageOrders" class="btn cancel">
Cancel
</a>

</div>

</form>

</div>

</body>
</html>