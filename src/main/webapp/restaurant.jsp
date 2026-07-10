<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
    <%@
    page import ="java.util.List, com.food.model.Restaurant"
    
    %>
    
    <%@ page import="com.food.model.User" %>

<%
User user = (User)session.getAttribute("user");
%>
    
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Foodie - Food Delivery</title>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Poppins',sans-serif;
}

body{
    background:#f8f8f8;
}

/* NAVBAR */

.navbar{
    background:#fff;
    padding:18px 8%;
    display:flex;
    justify-content:space-between;
    align-items:center;
    box-shadow:0 2px 15px rgba(0,0,0,0.08);
    position:sticky;
    top:0;
    z-index:1000;
}

.logo{
    font-size:30px;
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
    transition:0.3s;
}

.nav-links a:hover{
    color:#ff5200;
}

.nav-buttons{
    display:flex;
    align-items:center;
    gap:15px;
}

.nav-buttons a{
    text-decoration:none;
    display:block;
}

.btn{
    padding:10px 22px;
    border:none;
    border-radius:8px;
    cursor:pointer;
    font-weight:600;
    outline:none;
}

.btn:focus{
    outline:none;
}


.login{
    background:transparent;
    border:1px solid #ff5200;
    color:#ff5200;
}

.signup{
    background:#ff5200;
    color:white;
}



/* HERO */

.hero{
    height:450px;
    background:linear-gradient(rgba(0,0,0,.55),rgba(0,0,0,.55)),
    url("https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=1600");
    background-size:cover;
    background-position:center;
    display:flex;
    flex-direction:column;
    justify-content:center;
    align-items:center;
    text-align:center;
    color:white;
}

.hero h1{
    font-size:55px;
    margin-bottom:15px;
}

.hero p{
    font-size:18px;
    margin-bottom:30px;
}

.search-box{
    width:60%;
    max-width:700px;
    background:white;
    border-radius:15px;
    padding:10px;
    display:flex;
}

.search-box input{
    flex:1;
    border:none;
    outline:none;
    padding:15px;
    font-size:16px;
}

.search-box button{
    border:none;
    background:#ff5200;
    color:white;
    padding:15px 30px;
    border-radius:10px;
    cursor:pointer;
}

/* CATEGORIES */

.categories{
    padding:50px 8%;
}

.section-title{
    font-size:28px;
    margin-bottom:25px;
    color:#222;
}

.category-container{
    display:flex;
    gap:20px;
    flex-wrap:wrap;
}

.category{
    background:white;
    padding:15px 25px;
    border-radius:50px;
    box-shadow:0 4px 15px rgba(0,0,0,.08);
    cursor:pointer;
    transition:.3s;
}

.category:hover{
    background:#ff5200;
    color:white;
    transform:translateY(-3px);
}

/* RESTAURANTS */

.restaurants{
    padding:20px 8% 80px;
}

.restaurant-grid{
    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(280px,1fr));
    gap:30px;
}

.card{
    background:white;
    border-radius:20px;
    overflow:hidden;
    box-shadow:0 5px 20px rgba(0,0,0,.08);
    transition:.3s;
}

.card:hover{
    transform:translateY(-8px);
}

.card-image{
    position:relative;
}

.card-image img{
    width:100%;
    height:220px;
    object-fit:cover;
}

.offer{
    position:absolute;
    bottom:15px;
    left:15px;
    background:#ff5200;
    color:white;
    padding:6px 12px;
    border-radius:8px;
    font-size:13px;
    font-weight:600;
}

.rating{
    position:absolute;
    top:15px;
    right:15px;
    background:white;
    padding:5px 10px;
    border-radius:8px;
    font-size:14px;
    font-weight:600;
}

.card-content{
    padding:18px;
}

.card-content h3{
    margin-bottom:8px;
    color:#222;
}

.cuisine{
    color:#777;
    font-size:14px;
}

.details{
    margin-top:12px;
    display:flex;
    justify-content:space-between;
    color:#555;
    font-size:14px;
}

/* FOOTER */

.footer{
    background:#1c1c1c;
    color:white;
    text-align:center;
    padding:30px;
}

.footer p{
    opacity:.8;
}

/* RESPONSIVE */

@media(max-width:768px){

    .navbar{
        flex-direction:column;
        gap:15px;
    }

    .hero h1{
        font-size:36px;
    }

    .search-box{
        width:90%;
    }

    .search-box button{
        padding:15px;
    }
    
    .restaurant-grid a{
    text-decoration:none;
    color:inherit;
}
}

</style>
</head>

<body>

<nav class="navbar">

    <div class="logo">Foodie</div>

    <div class="nav-links">

        <a href="callRestaurantServlet">Home</a>
      	<a href="searchRestaurant">Restaurants</a>
        <a href="cart.jsp">Cart</a>
        <a href="orderHistory">My Orders</a>

    </div>

  <div class="nav-buttons">

<% if(user == null){ %>

    <a href="login.html">
        <button class="btn login">Login</button>
    </a>

    <a href="register.html">
        <button class="btn signup">Sign Up</button>
    </a>
    
     

<% } else { %>

    <a href="profile">
        <button class="btn signup">Profile</button>
    </a>

<% } %>

 <a href="adminLogin.jsp">
        <button class="btn login">Admin</button>
    </a>

</div>

</nav>

<section class="hero">

    <h1>Order Food Anytime</h1>

    <p>Discover the best restaurants and cuisines near you</p>

    <form action="searchRestaurant" method="get" class="search-box">

    <input
        type="text"
        name="search"
        placeholder="Search restaurants, cuisines, dishes..."
        required>

    <button type="submit">
        Search
    </button>

</form>

</section>

<section class="categories">

    <h2 class="section-title">Popular Categories</h2>

    <div class="category-container">
        <div class="category">🍕 Pizza</div>
        <div class="category">🍔 Burgers</div>
        <div class="category">🍗 Chicken</div>
        <div class="category">🍜 Chinese</div>
        <div class="category">🥗 Healthy</div>
        <div class="category">☕ Cafe</div>
        <div class="category">🍰 Desserts</div>
    </div>

</section>

<section class="restaurants">

    <h2 class="section-title">Top Restaurants Near You</h2>

    <div class="restaurant-grid">
    
    <%
    List<Restaurant> allRestaurants = (List<Restaurant>)request.getAttribute("allRestaurants");
    
    for(Restaurant restaurant : allRestaurants)
	{
    	%>
	<a href="Menu?RestaurantID=<%=restaurant.getRestaurantID()%>
			&RestaurantName=<%=restaurant.getRestaurantName()%>
			&CuisineType=<%=restaurant.getCuisineType()%>
			&Rating=<%=restaurant.getRating()%>
			&Address=<%=restaurant.getRestaurantAddress()%>
			&DeliveryTiming=<%=restaurant.getDeliveryTiming()%>">    	
		 <div class="card">
         <div class="card-image">
             <img src="<%=restaurant.getImagePath() %>">
             <span class="offer">50% OFF upto ₹500</span>
             <span class="rating">⭐<%= restaurant.getRating() %></span>
         </div>
         <div class="card-content">
             <h3><%= restaurant.getRestaurantName() %></h3>
             <p class="cuisine">Italian • Pizza • Fast Food</p>
             <div class="details">
             <span>📍<%= restaurant.getRestaurantAddress() %></span>
                 <span><%= restaurant.getDeliveryTiming() %> mins</span>
             </div>
         </div>
     </div>
    	
    	
    	</a>

  <%
	}
    
    %>

       

    </div>

</section>

<footer class="footer">
    <p>© 2026 Foodie. All Rights Reserved.</p>
</footer>

</body>
</html>