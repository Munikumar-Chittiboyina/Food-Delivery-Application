<%@ page language="java" contentType="text/html;charset=UTF-8"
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

<title>Reports</title>

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:Arial,sans-serif;
}

body{
background:#f4f4f4;
padding:40px;
}

h1{
text-align:center;
color:#ff6b00;
margin-bottom:40px;
}

.cards{
display:grid;
grid-template-columns:repeat(auto-fit,minmax(250px,1fr));
gap:25px;
}

.card{

background:white;
padding:30px;
border-radius:10px;
box-shadow:0 0 10px rgba(0,0,0,.15);
text-align:center;

}

.card h2{

color:#666;
margin-bottom:15px;

}

.card h1{

color:#ff6b00;
margin:0;

}

</style>

</head>

<body>

<h1>Reports & Analytics</h1>

<div class="cards">

<div class="card">

<h2>Total Users</h2>

<h1>${userCount}</h1>

</div>

<div class="card">

<h2>Total Restaurants</h2>

<h1>${restaurantCount}</h1>

</div>

<div class="card">

<h2>Total Orders</h2>

<h1>${orderCount}</h1>

</div>

<div class="card">

<h2>Total Revenue</h2>

<h1>₹${revenue}</h1>

</div>

</div>

</body>
</html>