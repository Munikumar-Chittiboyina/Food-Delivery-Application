<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>About Foodie</title>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css">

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

/* Navbar */

.navbar{

display:flex;
justify-content:space-between;
align-items:center;

padding:18px 8%;

background:#fff;

box-shadow:0 3px 12px rgba(0,0,0,.08);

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

}

.nav-links a:hover{

color:#ff5200;

}

/* Container */

.container{

width:90%;
max-width:1000px;

margin:40px auto;

}

/* Hero */

.hero{

background:linear-gradient(135deg,#ff5200,#ff7a00);

color:#fff;

padding:50px;

border-radius:20px;

text-align:center;

margin-bottom:30px;

}

.hero h1{

font-size:42px;

margin-bottom:15px;

}

.hero p{

font-size:18px;

line-height:30px;

}

/* Cards */

.card{

background:#fff;

padding:30px;

border-radius:18px;

box-shadow:0 5px 20px rgba(0,0,0,.08);

margin-bottom:25px;

}

.card h2{

margin-bottom:15px;

color:#ff5200;

}

.card p{

line-height:30px;

color:#555;

}

.features{

display:grid;

grid-template-columns:repeat(auto-fit,minmax(220px,1fr));

gap:20px;

margin-top:20px;

}

.feature{

background:#fafafa;

padding:25px;

border-radius:15px;

text-align:center;

transition:.3s;

}

.feature:hover{

transform:translateY(-6px);

box-shadow:0 10px 20px rgba(255,82,0,.15);

}

.feature i{

font-size:42px;

color:#ff5200;

margin-bottom:15px;

}

.feature h3{

margin-bottom:10px;

}

.footer{

margin-top:50px;

background:#1c1c1c;

color:#fff;

text-align:center;

padding:20px;

}

@media(max-width:768px){

.navbar{

flex-direction:column;

gap:15px;

}

.nav-links{

flex-wrap:wrap;

justify-content:center;

}

.hero{

padding:35px;

}

.hero h1{

font-size:32px;

}

}

</style>

</head>

<body>

<nav class="navbar">

<div class="logo">Foodie</div>

<div class="nav-links">

<a href="callRestaurantServlet">Home</a>

<a href="orderHistory">Orders</a>

<a href="profile">Profile</a>

</div>

</nav>

<div class="container">

<div class="hero">

<h1>🍴 About Foodie</h1>

<p>

Foodie is a modern online food ordering application that connects
customers with their favorite restaurants. Browse menus, place orders,
manage your profile, and enjoy delicious food with a fast and simple
experience.

</p>

</div>

<div class="card">

<h2>🚀 Our Mission</h2>

<p>

Our mission is to make food ordering simple, fast, and enjoyable.
Foodie provides a smooth user experience with restaurant browsing,
easy ordering, secure checkout, and order tracking.

</p>

</div>

<div class="card">

<h2>✨ Features</h2>

<div class="features">

<div class="feature">

<i class="fa-solid fa-store"></i>

<h3>Restaurants</h3>

<p>Browse multiple restaurants and menus.</p>

</div>

<div class="feature">

<i class="fa-solid fa-cart-shopping"></i>

<h3>Easy Ordering</h3>

<p>Add items to cart and checkout quickly.</p>

</div>

<div class="feature">

<i class="fa-solid fa-location-dot"></i>

<h3>Saved Address</h3>

<p>Save delivery locations for faster ordering.</p>

</div>

<div class="feature">

<i class="fa-solid fa-truck-fast"></i>

<h3>Fast Delivery</h3>

<p>Quick and reliable food delivery.</p>

</div>

</div>

</div>

<div class="card">

<h2>👨‍💻 Developer</h2>

<p>

<strong>Name:</strong> Munikumar<br><br>

<strong>Project:</strong> Foodie - Online Food Delivery Application<br><br>

<strong>Technology:</strong> Java, JSP, Servlets, JDBC, MySQL, HTML, CSS, JavaScript

</p>

</div>

</div>

<footer class="footer">

© 2026 Foodie. All Rights Reserved.

</footer>

</body>

</html>