<%@page import="java.util.List"%>
<%@page import="java.time.format.DateTimeFormatter"%>
<%@page import="com.food.model.Order"%>
<%@page import="com.food.model.OrderItem"%>
<%@page import="com.food.model.Menu"%>
<%@page import="com.food.model.Restaurant"%>
<%@page import="com.food.DAOImpl.MenuDAOImpl"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%
if(session.getAttribute("admin")==null){
    response.sendRedirect("adminLogin.jsp");
    return;
}

Order order=(Order)request.getAttribute("order");
Restaurant restaurant=(Restaurant)request.getAttribute("restaurant");
List<OrderItem> orderItems=(List<OrderItem>)request.getAttribute("orderItems");

MenuDAOImpl menuDAO=new MenuDAOImpl();

double subTotal=0;
double deliveryFee=40;
double platformFee=5;

DateTimeFormatter formatter=
DateTimeFormatter.ofPattern("dd-MMM-yyyy");
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Admin Order Details</title>

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:Segoe UI,sans-serif;
}

body{
background:#f4f4f4;
}

.container{
width:90%;
max-width:1100px;
margin:40px auto;
}

.back{
text-decoration:none;
color:#ff6b00;
font-size:18px;
font-weight:bold;
}

.title{
text-align:center;
font-size:34px;
margin:30px 0;
color:#333;
}

.summary{
background:white;
border-radius:15px;
padding:30px;
box-shadow:0 5px 15px rgba(0,0,0,.1);
margin-bottom:35px;
}

.top{
display:flex;
justify-content:space-between;
align-items:center;
margin-bottom:25px;
}

.orderNo{
font-size:28px;
font-weight:bold;
}

.status{
background:#fff4e5;
color:#ff7a00;
padding:10px 18px;
border-radius:30px;
font-weight:bold;
}

.info{
display:grid;
grid-template-columns:repeat(2,1fr);
gap:18px;
font-size:18px;
}

.info p{
color:#555;
}

.sectionTitle{
font-size:26px;
margin-bottom:25px;
color:#333;
}

.card{
display:flex;
align-items:center;
background:white;
padding:18px;
border-radius:15px;
margin-bottom:20px;
box-shadow:0 3px 12px rgba(0,0,0,.08);
}

.card img{
width:120px;
height:120px;
border-radius:12px;
object-fit:cover;
margin-right:20px;
}

.details{
flex:1;
}

.details h2{
margin-bottom:10px;
color:#333;
font-size:24px;
}

.price{
font-size:18px;
color:#666;
line-height:1.8;
}

.itemTotal{
font-size:22px;
font-weight:bold;
color:#ff6b00;
}

.totals{
background:white;
padding:25px;
border-radius:15px;
margin-top:30px;
box-shadow:0 5px 15px rgba(0,0,0,.1);
}

.totalRow{
display:flex;
justify-content:space-between;
font-size:20px;
padding:12px 0;
border-bottom:1px solid #eee;
}

.totalRow:last-child{
border-bottom:none;
font-size:28px;
font-weight:bold;
color:#ff6b00;
}

.buttons{
display:flex;
justify-content:center;
gap:20px;
margin-top:40px;
}

.btn{
display:inline-block;
padding:15px 35px;
background:#ff7a00;
color:white;
text-decoration:none;
border-radius:10px;
font-size:18px;
font-weight:bold;
transition:.3s;
}

.btn:hover{
background:#ff9500;
}

.btn2{
background:#333;
}

.btn2:hover{
background:#111;
}

</style>

</head>

<body>

<div class="container">

<a href="manageOrders" class="back">
← Back to Manage Orders
</a>

<h1 class="title">
ADMIN ORDER DETAILS
</h1>

<div class="summary">

<div class="top">

<div class="orderNo">
Order #<%=order.getOrderID()%>
</div>

<div class="status">
<%=order.getStatus()%>
</div>

</div>

<div class="info">

<p>
<b>User ID :</b>
<%=order.getUserID()%>
</p>

<p>
<b>Restaurant :</b>
<%=restaurant.getRestaurantName()%>
</p>

<p>
<b>Restaurant ID :</b>
<%=restaurant.getRestaurantID()%>
</p>

<p>
<b>Date :</b>
<%=order.getOrderDate().format(formatter)%>
</p>

<p>
<b>Payment :</b>
<%=order.getPaymentMethod()%>
</p>

<p>
<b>Restaurant Rating :</b>
⭐ <%=restaurant.getRating()%>
</p>

</div>

</div>

<h2 class="sectionTitle">
Ordered Items
</h2>

<%
if(orderItems!=null){

for(OrderItem item:orderItems){

Menu menu=menuDAO.getMenu(item.getMenuID());

subTotal+=item.getItemTotal();
%>

<div class="card">

<img src="<%=menu.getImagePath()%>">

<div class="details">

<h2>
<%=menu.getItemName()%>
</h2>

<div class="price">

Price : ₹<%=menu.getPrice()%><br>

Quantity : <%=item.getQuantity()%><br>

Category : <%=menu.getCategory()%>

</div>

</div>

<div class="itemTotal">
₹<%=item.getItemTotal()%>
</div>

</div>

<%
}
}
%>

<div class="totals">

<div class="totalRow">
<span>Subtotal</span>
<span>₹<%=subTotal%></span>
</div>

<div class="totalRow">
<span>Delivery Fee</span>
<span>₹<%=deliveryFee%></span>
</div>

<div class="totalRow">
<span>Platform Fee</span>
<span>₹<%=platformFee%></span>
</div>

<div class="totalRow">
<span>Total Amount</span>
<span>₹<%=order.getTotalAmount()%></span>
</div>

</div>

<div class="buttons">

<a href="manageOrders" class="btn btn2">
Back
</a>

<a href="updateOrderStatus?orderID=<%=order.getOrderID()%>" class="btn">
Update Status
</a>

</div>

</div>

</body>
</html>