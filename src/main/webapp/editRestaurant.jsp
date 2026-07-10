<%@page import="com.food.model.Restaurant"%>

<%
Restaurant restaurant=(Restaurant)request.getAttribute("restaurant");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Restaurant</title>

<style>

body{
    font-family:Arial;
    background:#f5f5f5;
}

.container{
    width:500px;
    margin:40px auto;
    background:white;
    padding:30px;
    border-radius:10px;
}

input{
    width:100%;
    padding:10px;
    margin:8px 0;
}

button{
    width:100%;
    padding:12px;
    background:#ff6b00;
    color:white;
    border:none;
}

</style>

</head>

<body>

<div class="container">

<h2>Edit Restaurant</h2>

<form action="updateRestaurant" method="post">

<input type="hidden"
name="RestaurantID"
value="<%=restaurant.getRestaurantID()%>">

<input type="text"
name="restaurantName"
value="<%=restaurant.getRestaurantName()%>">

<input type="text"
name="restaurantAddress"
value="<%=restaurant.getRestaurantAddress()%>">

<input type="text"
name="phoneNumber"
value="<%=restaurant.getPhoneNumber()%>">

<input type="text"
name="rating"
value="<%=restaurant.getRating()%>">

<input type="text"
name="cuisineType"
value="<%=restaurant.getCuisineType()%>">

<input type="text"
name="deliveryTiming"
value="<%=restaurant.getDeliveryTiming()%>">

<input type="text"
name="description"
value="<%=restaurant.getDescription()%>">

<input type="text"
name="imagePath"
value="<%=restaurant.getImagePath()%>">

<button>Update Restaurant</button>

</form>

</div>

</body>
</html>