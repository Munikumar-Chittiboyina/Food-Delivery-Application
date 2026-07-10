<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Offers & Coupons | Foodie</title>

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

.navbar{

display:flex;
justify-content:space-between;
align-items:center;

padding:18px 8%;

background:#fff;

box-shadow:0 3px 10px rgba(0,0,0,.08);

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

.container{

width:90%;
max-width:1100px;

margin:40px auto;

}

.page-title{

font-size:36px;
margin-bottom:8px;
color:#222;

}

.page-subtitle{

color:#666;
margin-bottom:35px;

}

.offer-grid{

display:grid;

grid-template-columns:repeat(auto-fit,minmax(300px,1fr));

gap:25px;

}

.offer-card{

background:#fff;

border-radius:18px;

padding:30px;

box-shadow:0 5px 18px rgba(0,0,0,.08);

transition:.3s;

border-left:6px solid #ff5200;

}

.offer-card:hover{

transform:translateY(-8px);

box-shadow:0 12px 28px rgba(255,82,0,.18);

}

.offer-icon{

font-size:45px;

margin-bottom:15px;

}

.offer-card h2{

margin-bottom:12px;

color:#222;

}

.offer-card p{

color:#666;

line-height:28px;

margin-bottom:20px;

}

.coupon{

background:#fff3eb;

border:2px dashed #ff5200;

padding:14px;

border-radius:10px;

text-align:center;

font-size:22px;

font-weight:700;

letter-spacing:2px;

color:#ff5200;

margin-bottom:20px;

}

.btn{

display:inline-block;

background:#ff5200;

color:#fff;

padding:12px 22px;

text-decoration:none;

border-radius:10px;

font-weight:600;

transition:.3s;

}

.btn:hover{

background:#e64a00;

}

.footer{

margin-top:60px;

background:#1c1c1c;

color:#fff;

padding:20px;

text-align:center;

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

.page-title{

font-size:28px;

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

<h1 class="page-title">
🎁 Offers & Coupons
</h1>

<p class="page-subtitle">
Save more on every order with exclusive Foodie coupons.
</p>

<div class="offer-grid">

<!-- Offer 1 -->

<div class="offer-card">

<div class="offer-icon">
🎉
</div>

<h2>Welcome Offer</h2>

<p>

Get <b>50% OFF</b> on your first order.

Maximum discount <b>₹100</b>.

</p>

<div class="coupon">

WELCOME50

</div>

<a href="callRestaurantServlet" class="btn">
Order Now
</a>

</div>

<!-- Offer 2 -->

<div class="offer-card">

<div class="offer-icon">
🍕
</div>

<h2>Flat ₹75 OFF</h2>

<p>

Get an instant discount of <b>₹75</b>

on orders above <b>₹299</b>.

</p>

<div class="coupon">

FOODIE75

</div>

<a href="callRestaurantServlet" class="btn">
Order Now
</a>

</div>

<!-- Offer 3 -->

<div class="offer-card">

<div class="offer-icon">
🚚
</div>

<h2>Free Delivery</h2>

<p>

Enjoy <b>FREE DELIVERY</b>

on orders above <b>₹199</b>.

</p>

<div class="coupon">

FREEDEL

</div>

<a href="callRestaurantServlet" class="btn">
Order Now
</a>

</div>

</div>

</div>

<footer class="footer">

© 2026 Foodie. All Rights Reserved.

</footer>

</body>
</html>