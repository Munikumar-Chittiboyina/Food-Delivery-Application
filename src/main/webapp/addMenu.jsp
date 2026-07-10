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
<title>Add Menu Item</title>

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

h2{
    text-align:center;
    color:#ff6b00;
}

label{
    font-weight:bold;
}

input{
    width:100%;
    padding:10px;
    margin:8px 0 15px;
}

button{
    width:100%;
    padding:12px;
    background:#ff6b00;
    color:white;
    border:none;
    cursor:pointer;
}

button:hover{
    background:#e65c00;
}

</style>

</head>

<body>

<div class="container">

<h2>Add Menu Item</h2>

<form action="addMenu" method="post">

<label>Restaurant ID</label>
<input type="number" name="restaurantID" required>

<label>Item Name</label>
<input type="text" name="itemName" required>

<label>Description</label>
<input type="text" name="description" required>

<label>Price</label>
<input type="number" name="price" required>

<label>Rating</label>
<input type="number" step="0.1" name="rating" required>

<label>Category</label>
<input type="text" name="category" required>

<label>Image Path</label>
<input type="text" name="imagePath" required>

<button type="submit">
Add Menu Item
</button>

</form>

</div>

</body>
</html>