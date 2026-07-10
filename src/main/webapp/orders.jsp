<%@page import="java.util.List"%>
<%@page import="com.food.model.Order"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%
if(session.getAttribute("admin")==null){
    response.sendRedirect("adminLogin.jsp");
    return;
}

List<Order> orderList =
(List<Order>)request.getAttribute("orderList");
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Order Management</title>

<style>

body{
    font-family:Arial;
    background:#f5f5f5;
    margin:30px;
}

h2{
    margin-bottom:20px;
}

table{
    width:100%;
    border-collapse:collapse;
    background:white;
}

th,td{
    border:1px solid #ddd;
    padding:12px;
    text-align:center;
}

th{
    background:#ff6b00;
    color:white;
}

.view{
    color:green;
    text-decoration:none;
    font-weight:bold;
}

.edit{
    color:blue;
    text-decoration:none;
    font-weight:bold;
}

.delete{
    color:red;
    text-decoration:none;
    font-weight:bold;
}

</style>

</head>

<body>

<h2>Order Management</h2>

<table>

<tr>

<th>Order ID</th>
<th>User ID</th>
<th>Restaurant ID</th>
<th>Total Amount</th>
<th>Status</th>
<th>Payment</th>
<th>Order Date</th>
<th>Action</th>

</tr>

<%

if(orderList!=null){

for(Order order : orderList){

%>

<tr>

<td><%=order.getOrderID()%></td>

<td><%=order.getUserID()%></td>

<td><%=order.getRestaurantID()%></td>

<td>₹<%=order.getTotalAmount()%></td>

<td><%=order.getStatus()%></td>

<td><%=order.getPaymentMethod()%></td>

<td><%=order.getOrderDate()%></td>

<td>

<a class="view"
href="orderDetails?orderID=<%=order.getOrderID()%>">

View

</a>

|

<a class="edit"
href="updateOrderStatus?orderID=<%=order.getOrderID()%>">

Update

</a>

|

<a class="delete"
href="deleteOrder?orderID=<%=order.getOrderID()%>"
onclick="return confirm('Delete this order?')">
    Delete
</a>

</td>

</tr>

<%

}

}

%>

</table>

</body>
</html>