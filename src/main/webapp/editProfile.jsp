<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ page import="com.food.model.User"%>

<%
User user = (User)request.getAttribute("user");
%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Edit Profile | Foodie</title>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:'Poppins',sans-serif;
}

body{
background:#f7f7f7;
}

/* Navbar */

.navbar{

display:flex;
justify-content:space-between;
align-items:center;

padding:18px 8%;

background:white;

box-shadow:0 3px 15px rgba(0,0,0,.08);

}

.logo{

font-size:32px;
font-weight:700;
color:#ff5200;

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

color:#ff5200;

}

/* Form Card */

.container{

width:90%;
max-width:700px;

margin:50px auto;

}

.card{

background:white;

padding:40px;

border-radius:20px;

box-shadow:0 5px 25px rgba(0,0,0,.08);

}

.card h2{

text-align:center;

color:#ff5200;

margin-bottom:35px;

font-size:32px;

}

.form-group{

margin-bottom:25px;

}

.form-group label{

display:block;

margin-bottom:8px;

font-weight:600;

color:#444;

}

.form-group input{

width:100%;

padding:14px;

border:1px solid #ddd;

border-radius:10px;

font-size:16px;

outline:none;

transition:.3s;

}

.form-group input:focus{

border-color:#ff5200;

box-shadow:0 0 8px rgba(255,82,0,.2);

}

.button-group{

display:flex;

gap:20px;

margin-top:35px;

}

.button-group input{

flex:1;

padding:15px;

border:none;

border-radius:10px;

font-size:17px;

font-weight:600;

cursor:pointer;

}

.update{

background:#ff5200;

color:white;

}

.update:hover{

background:#e64a00;

}

.cancel{

background:#ddd;

color:#333;

text-decoration:none;

display:flex;

justify-content:center;

align-items:center;

border-radius:10px;

font-weight:600;

}

.cancel:hover{

background:#c9c9c9;

}

.footer{

margin-top:60px;

background:#1c1c1c;

color:white;

text-align:center;

padding:25px;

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

<a href="orderHistory">My Orders</a>

<a href="profile">Profile</a>

</div>

</nav>

<div class="container">

<div class="card">

<h2>Edit Profile</h2>

<form action="updateProfile" method="post">

<input type="hidden"
name="userID"
value="<%=user.getUserID()%>">

<div class="form-group">

<label>Full Name</label>

<input
type="text"
name="userName"
value="<%=user.getUserName()%>"
required>

</div>

<div class="form-group">

<label>Email</label>

<input
type="email"
name="email"
value="<%=user.getEmail()%>"
required>

</div>

<div class="form-group">

<label>Address</label>

<input
type="text"
name="address"
value="<%=user.getAddress()%>"
required>

</div>

<div class="button-group">

<input
type="submit"
class="update"
value="Update Profile">

<a href="profile" class="cancel">

Cancel

</a>

</div>

</form>

</div>

</div>

<footer class="footer">

© 2026 Foodie. All Rights Reserved.

</footer>

</body>
</html>