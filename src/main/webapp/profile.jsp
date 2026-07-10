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

<title>My Profile | Foodie</title>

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
color:#333;
}

a{
text-decoration:none;
}

/* Navbar */

.navbar{
display:flex;
justify-content:space-between;
align-items:center;
padding:18px 8%;
background:#fff;
box-shadow:0 2px 12px rgba(0,0,0,.08);
position:sticky;
top:0;
z-index:1000;
}

.logo{
font-size:32px;
font-weight:700;
color:#ff5200;
}

.nav-links{
display:flex;
gap:35px;
}

.nav-links a{
color:#333;
font-weight:500;
transition:.3s;
}

.nav-links a:hover{
color:#ff5200;
}

/* Container */

.container{
width:90%;
max-width:1200px;
margin:35px auto;
}

/* Profile Card */

.profile-card{

background:#fff;
border-radius:20px;
padding:40px;
box-shadow:0 5px 20px rgba(0,0,0,.08);

display:flex;
justify-content:space-between;
align-items:center;
flex-wrap:wrap;

}

.profile-left{

display:flex;
align-items:center;
gap:25px;

}

.avatar{

width:120px;
height:120px;
border-radius:50%;
background:#ff5200;

display:flex;
align-items:center;
justify-content:center;

font-size:48px;
font-weight:bold;

color:#fff;

}

.user-details h1{

font-size:34px;
margin-bottom:10px;

}

.user-details p{

margin:8px 0;
color:#666;

}

.edit-btn{

background:#ff5200;
color:#fff;

padding:14px 28px;

border-radius:10px;

font-weight:600;

transition:.3s;

}

.edit-btn:hover{

background:#e64900;

}

/* Cards */

.section{

margin-top:30px;

background:#fff;

border-radius:20px;

padding:30px;

box-shadow:0 5px 20px rgba(0,0,0,.08);

}

.section h2{

margin-bottom:20px;

color:#222;

}

.account-menu{
display:flex;
flex-direction:column;
gap:15px;
}

.menu-item{
display:flex;
justify-content:space-between;
align-items:center;
padding:18px 20px;
background:#fafafa;
border-radius:12px;
color:#333;
font-size:17px;
transition:.3s;
border:1px solid #eee;
}

.menu-item div{
display:flex;
align-items:center;
gap:15px;
}

.menu-item:hover{
background:#fff3eb;
color:#ff5200;
transform:translateX(5px);
}

.logout-item{
color:#ff5200;
font-weight:600;
}


.section-header{

display:flex;
justify-content:space-between;
align-items:center;
margin-bottom:25px;

}

.view-all-btn{

background:#ff5200;
color:#fff;
padding:10px 20px;
border-radius:8px;
font-weight:600;
transition:.3s;

}

.view-all-btn:hover{

background:#e64900;

}

.order-card{

display:flex;
justify-content:space-between;
align-items:center;

padding:18px;

border:1px solid #eee;
border-radius:12px;

margin-bottom:15px;

transition:.3s;

}

.order-card:hover{

box-shadow:0 6px 18px rgba(0,0,0,.08);

}

.order-left{

display:flex;
align-items:center;
gap:18px;

}

.order-icon{

width:55px;
height:55px;

border-radius:50%;

background:#fff3eb;

display:flex;
justify-content:center;
align-items:center;

font-size:24px;

}

.order-left h3{

margin-bottom:6px;

}

.order-left p{

color:#777;

font-size:14px;

}

.status{

padding:8px 18px;

border-radius:20px;

font-size:14px;
font-weight:600;

}

.delivered{

background:#e8f8ee;
color:#17a34a;

}

.cancelled{

background:#ffeaea;
color:#d93025;

}
/* ================= ADDRESS ================= */

.address-card{

display:flex;
align-items:center;

gap:20px;

padding:20px;

border:1px solid #eee;

border-radius:15px;

transition:.3s;

}

.address-card:hover{

box-shadow:0 8px 20px rgba(0,0,0,.08);

}

.address-icon{

width:60px;
height:60px;

border-radius:50%;

background:#fff3eb;

display:flex;
justify-content:center;
align-items:center;

color:#ff5200;

font-size:24px;

}

.address-details h3{

margin-bottom:6px;

}


/* ================= SUMMARY ================= */

.summary-grid{

display:grid;

grid-template-columns:repeat(auto-fit,minmax(220px,1fr));

gap:20px;

}

.summary-box{

background:#fafafa;

border-radius:18px;

padding:30px;

text-align:center;

transition:.3s;

border:1px solid #eee;

}

.summary-box:hover{

transform:translateY(-6px);

box-shadow:0 10px 25px rgba(255,82,0,.15);

}

.summary-box i{

font-size:35px;

color:#ff5200;

margin-bottom:15px;

}

.summary-box h3{

font-size:34px;

margin-bottom:8px;

}

.summary-box p{

color:#777;

}


/* ================= FOOTER ================= */

.footer{

margin-top:40px;

background:#1c1c1c;

color:#fff;

text-align:center;

padding:25px;

}


/* ================= MOBILE ================= */

@media(max-width:768px){

.profile-card{

flex-direction:column;

text-align:center;

gap:25px;

}

.profile-left{

flex-direction:column;

}

.navbar{

flex-direction:column;

gap:15px;

}

.nav-links{

flex-wrap:wrap;

justify-content:center;

}

.section-header{

flex-direction:column;

gap:15px;

}

.order-card{

flex-direction:column;

align-items:flex-start;

gap:15px;

}

.summary-grid{

grid-template-columns:1fr;

}



@media(max-width:768px){

.info-row{

flex-direction:column;

align-items:flex-start;

gap:8px;

}

}

}
</style>

</head>

<body>

<!-- ================= NAVBAR ================= -->

<nav class="navbar">

    <div class="logo">Foodie</div>

    <div class="nav-links">
        <a href="callRestaurantServlet">Home</a>
        <a href="cart.jsp">Cart</a>
        <a href="orderHistory">My Orders</a>
    </div>

</nav>


<div class="container">

    <!-- ================= PROFILE CARD ================= -->

    <div class="profile-card">

        <div class="profile-left">

            <div class="avatar">
                <%= user.getUserName().substring(0,1).toUpperCase() %>
            </div>

            <div class="user-details">

                <h1><%= user.getUserName() %></h1>

                <p>
                    <i class="fa-solid fa-envelope"></i>
                    <%= user.getEmail() %>
                </p>

                <p>
                    <i class="fa-solid fa-location-dot"></i>
                    <%= user.getAddress() %>
                </p>

            </div>

        </div>

        <a href="editProfile" class="edit-btn">
            <i class="fa-solid fa-pen"></i>
            Edit Profile
        </a>

    </div>
    
    
    


    <!-- ================= ACCOUNT ================= -->

    <div class="section">

        <h2>
            <i class="fa-solid fa-user"></i>
            Account
        </h2>

        <div class="account-menu">

            <a href="profile" class="menu-item">
                <div>
                    <i class="fa-solid fa-user"></i>
                    Personal Information
                </div>
                <i class="fa-solid fa-angle-right"></i>
            </a>

            <a href="orderHistory" class="menu-item">
                <div>
                    <i class="fa-solid fa-bag-shopping"></i>
                    My Orders
                </div>
                <i class="fa-solid fa-angle-right"></i>
            </a>

            <a href="savedAddress" class="menu-item">
                <div>
                    <i class="fa-solid fa-location-dot"></i>
                    Saved Addresses
                </div>
                <i class="fa-solid fa-angle-right"></i>
            </a>

            <a href="offers.jsp" class="menu-item">
                <div>
                    <i class="fa-solid fa-gift"></i>
                    Offers & Coupons
                </div>
                <i class="fa-solid fa-angle-right"></i>
            </a>

            <a href="help.jsp" class="menu-item">
                <div>
                    <i class="fa-solid fa-circle-question"></i>
                    Help & Support
                </div>
                <i class="fa-solid fa-angle-right"></i>
            </a>

            <a href="about.jsp" class="menu-item">
                <div>
                    <i class="fa-solid fa-circle-info"></i>
                    About Foodie
                </div>
                <i class="fa-solid fa-angle-right"></i>
            </a>

            <a href="LogoutServlet" class="menu-item logout-item">
                <div>
                    <i class="fa-solid fa-right-from-bracket"></i>
                    Logout
                </div>
                <i class="fa-solid fa-angle-right"></i>
            </a>

        </div>
        
        </div>
       
        
       
<!-- ================= RECENT ORDERS ================= -->

<div class="section">

    <div class="section-header">
        <h2>
            <i class="fa-solid fa-bag-shopping"></i>
            Recent Orders
        </h2>

        <a href="orderHistory" class="view-all-btn">
            View All Orders
        </a>
    </div>

    <div class="order-card">

        <div class="order-left">
            <div class="order-icon">
                🍗
            </div>

            <div>
                <h3>Chicken Biryani</h3>
                <p>Today • 12:30 PM</p>
            </div>
        </div>

        <span class="status delivered">
            Delivered
        </span>

    </div>


    <div class="order-card">

        <div class="order-left">
            <div class="order-icon">
                🍕
            </div>

            <div>
                <h3>Veg Pizza</h3>
                <p>Yesterday • 8:45 PM</p>
            </div>
        </div>

        <span class="status delivered">
            Delivered
        </span>

    </div>


    <div class="order-card">

        <div class="order-left">
            <div class="order-icon">
                🍔
            </div>

            <div>
                <h3>Burger Combo</h3>
                <p>2 Days Ago</p>
            </div>
        </div>

        <span class="status cancelled">
            Cancelled
        </span>

    </div>

</div>

<!-- ================= SAVED ADDRESSES ================= -->

<div class="section">

    <div class="section-header">

        <h2>
            <i class="fa-solid fa-location-dot"></i>
            Saved Addresses
        </h2>

        <a href="savedAddress" class="view-all-btn">
            Manage
        </a>

    </div>

    <div class="address-card">

        <div class="address-icon">
            <i class="fa-solid fa-house"></i>
        </div>

        <div class="address-details">
            <h3>Home</h3>
            <p><%= user.getAddress() %></p>
        </div>

    </div>

</div>



<!-- ================= ACCOUNT SUMMARY ================= -->

<div class="section">

    <h2>
        <i class="fa-solid fa-chart-column"></i>
        Account Summary
    </h2>

    <div class="summary-grid">

        <div class="summary-box">

            <i class="fa-solid fa-bag-shopping"></i>

            <h3>18</h3>

            <p>Total Orders</p>

        </div>

        <div class="summary-box">

            <i class="fa-solid fa-calendar-days"></i>

            <h3>2026</h3>

            <p>Member Since</p>

        </div>

        <div class="summary-box">

            <i class="fa-solid fa-location-dot"></i>

            <h3>1</h3>

            <p>Saved Address</p>

        </div>

    </div>

</div>

</div>


<footer class="footer">

    © 2026 Foodie. All Rights Reserved.

</footer>

</body>
</html>
    
