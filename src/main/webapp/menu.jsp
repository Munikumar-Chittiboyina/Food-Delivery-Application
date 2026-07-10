<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
    <%@
    page import ="java.util.List, com.food.model.Menu"
    
    %>
	
	<%@ page import="com.food.model.Restaurant" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Restaurant Menu</title>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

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

/* NAVBAR */

.navbar{
    background:#fff;
    padding:18px 8%;
    display:flex;
    justify-content:space-between;
    align-items:center;
    box-shadow:0 2px 10px rgba(0,0,0,0.08);
    position:sticky;
    top:0;
    z-index:1000;
}

.logo{
    font-size:28px;
    font-weight:700;
    color:#ff5200;
}

.back-btn{
    text-decoration:none;
    color:#ff5200;
    font-weight:600;
    border:1px solid #ff5200;
    padding:8px 18px;
    border-radius:8px;
}

/* RESTAURANT HEADER */

.restaurant-banner{
    background:white;
    margin:30px 8%;
    border-radius:20px;
    padding:30px;
    box-shadow:0 5px 20px rgba(0,0,0,0.08);
}

.restaurant-banner h1{
    font-size:35px;
    color:#222;
    margin-bottom:10px;
}

.restaurant-banner p{
    color:#666;
    margin-bottom:10px;
}

.info{
    display:flex;
    gap:25px;
    margin-top:15px;
    font-weight:500;
}

.rating{
    color:green;
}

/* MENU */

.menu-section{
    padding:0 8% 60px;
}

.section-title{
    font-size:30px;
    margin-bottom:25px;
    color:#222;
}

.menu-grid{
    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(320px,1fr));
    gap:25px;
}

.menu-card{
    background:white;
    border-radius:18px;
    overflow:hidden;
    box-shadow:0 4px 15px rgba(0,0,0,0.08);
    transition:0.3s;

    display:flex;
    flex-direction:column;
}

.menu-card:hover{
    transform:translateY(-8px);
}

.menu-card img{
    width:100%;
    height:250px;
    object-fit:cover;
    object-position:center;
    display:block;
}

.menu-content{
    padding:18px;
}

.menu-content{
    padding:18px;
    flex:1;
    display:flex;
    flex-direction:column;
}

.description{
    color:#777;
    font-size:14px;
    line-height:1.6;
    margin-bottom:15px;
}

.price-rating{
    display:flex;
    justify-content:space-between;
    align-items:center;
    margin-top:auto;
    margin-bottom:15px;
}

.price{
    font-size:20px;
    font-weight:700;
    color:#ff5200;
}

.star{
    background:#28a745;
    color:white;
    padding:5px 10px;
    border-radius:8px;
    font-size:14px;
    font-weight:600;
}

.add-btn{
    width:100%;
    border:none;
    background:#ff5200;
    color:white;
    padding:12px;
    border-radius:10px;
    font-size:15px;
    font-weight:600;
    cursor:pointer;
    transition:0.3s;
}

.add-btn:hover{
    background:#e64900;
}

/* FOOTER */

.footer{
    background:#1c1c1c;
    color:white;
    text-align:center;
    padding:25px;
}

.footer p{
    opacity:0.8;
}

/* RESPONSIVE */

@media(max-width:768px){

    .restaurant-banner h1{
        font-size:28px;
    }

    .info{
        flex-direction:column;
        gap:10px;
    }

    .navbar{
        flex-direction:column;
        gap:15px;
    }
}

</style>
</head>
<body>

<!-- NAVBAR -->

<nav class="navbar">
    <div class="logo">Foodie</div>
    <a href="callRestaurantServlet" class="back-btn">← Back to Restaurants</a>
</nav>

<!-- RESTAURANT DETAILS -->
<%
Restaurant restaurant = (Restaurant) request.getAttribute("restaurant");
%>

<div class="restaurant-banner">

   <h1><%= restaurant.getRestaurantName() %></h1>

	<p><%= restaurant.getCuisineType() %></p>
<div class="info">
   <span>⭐ <%= restaurant.getRating() %></span>

<span>⏱ <%= restaurant.getDeliveryTiming() %> mins</span>

<span>📍 <%= restaurant.getRestaurantAddress() %></span>
</div>
</div>

<!-- MENU ITEMS -->

<section class="menu-section">
 <h2 class="section-title">Recommended Dishes</h2>

    <div class="menu-grid">
    
	<%
		List <Menu> allMenu = (List<Menu>)request.getAttribute("allMenu");
	
		for(Menu menu : allMenu)
		{
			%>
			
			<div class="menu-card">
			<img src="<%=menu.getImagePath() %>">
            <div class="menu-content">
                <h3><%= menu.getItemName() %></h3>
                <p class="description">
                    <%= menu.getDescription() %>
                </p>

                <div class="price-rating">
                    <span class="price">₹<%= menu.getPrice() %></span>
                    <span class="star">⭐<%= menu.getRating() %></span>
                </div>
				
				<form action = "cartServlet">
				<input type = "hidden" name = "menuId" value = "<%= menu.getMenuID() %>">
				<input type = "hidden" name = "restaurantId" value = "<%= menu.getRestaurantID() %>">
				<input type = "hidden" name = "quantity" value = "1">
				<input type = "hidden" name = "action" value = "add">
				
				<button class="add-btn">Add to Cart</button>
				
				</form>
                
            </div>
        </div>
			<% 
		}
	
	%>

   

        

       

</section>

<footer class="footer">
    <p>© 2026 Foodie. All Rights Reserved.</p>
</footer>

</body>
</html>