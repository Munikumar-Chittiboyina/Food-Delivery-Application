<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
if(session.getAttribute("admin")==null){
    response.sendRedirect("adminLogin.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Restaurant</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial,sans-serif;
}

body{
    background:#f5f5f5;
}

.container{
    width:500px;
    margin:40px auto;
    background:#fff;
    padding:30px;
    border-radius:10px;
    box-shadow:0 0 10px rgba(0,0,0,.2);
}

h2{
    text-align:center;
    color:#ff6b00;
    margin-bottom:20px;
}

label{
    font-weight:bold;
}

input{
    width:100%;
    padding:10px;
    margin:8px 0 15px;
    border:1px solid #ccc;
    border-radius:5px;
}

button{
    width:100%;
    padding:12px;
    background:#ff6b00;
    color:white;
    border:none;
    border-radius:5px;
    cursor:pointer;
    font-size:16px;
}

button:hover{
    background:#e65c00;
}

</style>

</head>

<body>

<div class="container">

<h2>Add Restaurant</h2>

<form action="addRestaurant" method="post">

<label>Restaurant Name</label>
<input type="text" name="restaurantName" placeholder="Enter Restaurant Name" required>

<label>Restaurant Address</label>
<input type="text" name="restaurantAddress" placeholder="Enter Address" required>

<label>Phone Number</label>
<input type="text" name="phoneNumber" placeholder="Enter Phone Number" required>

<label>Rating</label>
<input type="number" step="0.1" min="0" max="5" name="rating" placeholder="Example: 4.5" required>

<label>Cuisine Type</label>
<input type="text" name="cuisineType" placeholder="Indian, Chinese, Italian..." required>

<label>Delivery Time (Minutes)</label>
<input type="number" name="deliveryTiming" placeholder="30" required>

<label>Description</label>
<input type="text" name="description" placeholder="Restaurant Description" required>

<label>Image Path</label>
<input type="text" name="imagePath" placeholder="images/restaurant.jpg" required>

<button type="submit">Add Restaurant</button>

</form>

</div>

</body>
</html>