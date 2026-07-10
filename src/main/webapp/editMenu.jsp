<%@page import="com.food.model.Menu"%>

<%
Menu menu=(Menu)request.getAttribute("menu");
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Edit Menu</title>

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
    box-shadow:0 0 10px gray;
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

<h2>Edit Menu Item</h2>

<form action="updateMenu" method="post">

<input type="hidden"
name="menuID"
value="<%=menu.getMenuID()%>">

<input type="number"
name="restaurantID"
value="<%=menu.getRestaurantID()%>">

<input type="text"
name="itemName"
value="<%=menu.getItemName()%>">

<input type="text"
name="description"
value="<%=menu.getDescription()%>">

<input type="number"
name="price"
value="<%=menu.getPrice()%>">

<input type="number"
step="0.1"
name="rating"
value="<%=menu.getRating()%>">

<input type="text"
name="category"
value="<%=menu.getCategory()%>">

<input type="text"
name="imagePath"
value="<%=menu.getImagePath()%>">

<button>Update Menu</button>

</form>

</div>

</body>
</html>