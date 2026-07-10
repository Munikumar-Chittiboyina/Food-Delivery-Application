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
<title>Admin Dashboard</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial,sans-serif;
}

body{
    display:flex;
    background:#f4f4f4;
}

/* Sidebar */

.sidebar{
    width:250px;
    height:100vh;
    background:#222;
    color:white;
    position:fixed;
}

.sidebar h2{
    text-align:center;
    padding:25px 0;
    background:#ff6b00;
}

.sidebar ul{
    list-style:none;
}

.sidebar ul li{
    border-bottom:1px solid #333;
}

.sidebar ul li a{
    display:block;
    color:white;
    text-decoration:none;
    padding:18px;
}

.sidebar ul li a:hover{
    background:#ff6b00;
}

/* Main */

.main{
    margin-left:250px;
    width:100%;
    padding:30px;
}

.header{
    font-size:30px;
    font-weight:bold;
    margin-bottom:30px;
}

.cards{
    display:flex;
    gap:20px;
    flex-wrap:wrap;
}

.card{

    width:220px;
    height:130px;

    background:white;

    border-radius:10px;

    box-shadow:0 0 10px rgba(0,0,0,.15);

    display:flex;
    flex-direction:column;

    justify-content:center;
    align-items:center;

}

.card h3{
    color:#666;
}

.card h1{
    color:#ff6b00;
    margin-top:10px;
}

</style>

</head>

<body>

<div class="sidebar">

    <h2>Foodie Admin</h2>

    <ul>

        <li><a href="dashboard.jsp">Dashboard</a></li>

        <li><a href="manageRestaurants">Restaurants</a></li>

        <li><a href="manageMenu">Menu Management</a></li>

		<li><a href="manageUsers">Users</a></li>

		<li><a href="manageOrders">Orders</a></li>

		<li><a href="reports">Reports</a></li>
		
		<li><a href="adminProfile">Admin Profile</a></li>

		
        <li><a href="adminLogout">Logout</a></li>

    </ul>

</div>

<div class="main">

    <div class="header">
        Welcome Admin
    </div>

    <div class="cards">

        <div class="card">
            <h3>Total Users</h3>
            <h1>${userCount}</h1>
        </div>

        <div class="card">
            <h3>Restaurants</h3>
           <h1>${restaurantCount}</h1>
        </div>

        <div class="card">
            <h3>Orders</h3>
            <h1>${orderCount}</h1>
        </div>

        <div class="card">
            <h3>Revenue</h3>
            <h1>₹${revenue}</h1>
        </div>

    </div>

</div>

</body>
</html>