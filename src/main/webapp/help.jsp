<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Help & Support | Foodie</title>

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

/* Card */

.card{

background:#fff;

padding:35px;

border-radius:20px;

box-shadow:0 5px 20px rgba(0,0,0,.08);

margin-bottom:25px;

}

.card h1{

font-size:34px;

margin-bottom:10px;

color:#222;

}

.card p{

color:#666;

line-height:28px;

}

/* FAQ */

.faq{

margin-top:25px;

}

.faq-item{

padding:20px;

border:1px solid #eee;

border-radius:12px;

margin-bottom:15px;

transition:.3s;

}

.faq-item:hover{

background:#fff3eb;

border-color:#ff5200;

}

.faq-item h3{

color:#ff5200;

margin-bottom:10px;

}

.contact{

display:grid;

grid-template-columns:repeat(auto-fit,minmax(250px,1fr));

gap:20px;

margin-top:25px;

}

.contact-box{

background:#fff;

padding:25px;

border-radius:15px;

box-shadow:0 5px 18px rgba(0,0,0,.08);

text-align:center;

transition:.3s;

}

.contact-box:hover{

transform:translateY(-6px);

}

.contact-box i{

font-size:40px;

color:#ff5200;

margin-bottom:15px;

}

.contact-box h3{

margin-bottom:10px;

}

.contact-box p{

color:#666;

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

<div class="card">

<h1>
❓ Help & Support
</h1>

<p>

We're here to help you with your orders and account.
Find answers to common questions below or contact our support team.

</p>

</div>

<div class="card">

<h2 style="margin-bottom:20px;">
Frequently Asked Questions
</h2>

<div class="faq">

<div class="faq-item">

<h3>🍽️ How do I place an order?</h3>

<p>

Browse restaurants, choose your favorite food, add it to your cart,
and complete the checkout.

</p>

</div>

<div class="faq-item">

<h3>❌ How do I cancel my order?</h3>

<p>

Orders can only be cancelled before the restaurant starts preparing them.

</p>

</div>

<div class="faq-item">

<h3>💳 Which payment methods are accepted?</h3>

<p>

Currently Foodie supports Cash on Delivery (COD).

</p>

</div>

<div class="faq-item">

<h3>📍 How can I change my delivery address?</h3>

<p>

Open Profile → Saved Addresses → Manage Address.

</p>

</div>

</div>

</div>

<div class="contact">

<div class="contact-box">

<i class="fa-solid fa-envelope"></i>

<h3>Email Support</h3>

<p>

support@foodie.com

</p>

</div>

<div class="contact-box">

<i class="fa-solid fa-phone"></i>

<h3>Call Us</h3>

<p>

+91 98765 43210

</p>

</div>

<div class="contact-box">

<i class="fa-solid fa-clock"></i>

<h3>Support Hours</h3>

<p>

Monday - Sunday

9:00 AM - 10:00 PM

</p>

</div>

</div>

</div>

<footer class="footer">

© 2026 Foodie. All Rights Reserved.

</footer>

</body>

</html>