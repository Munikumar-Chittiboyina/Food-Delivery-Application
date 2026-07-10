<%@page import="java.util.List"%>
<%@page import="com.food.model.Restaurant"%>

<%
if(session.getAttribute("admin")==null){
    response.sendRedirect("adminLogin.jsp");
    return;
}

List<Restaurant> restaurants =
(List<Restaurant>)request.getAttribute("restaurants");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manage Restaurants</title>

<style>

body{
    font-family:Arial;
    background:#f5f5f5;
    margin:30px;
}

h2{
    color:#ff6b00;
}

table{

    width:100%;
    border-collapse:collapse;
    background:white;

}

th,td{

    border:1px solid #ddd;
    padding:12px;
    text-align:center;

}

th{

    background:#ff6b00;
    color:white;

}

a{

    text-decoration:none;

}

.add{

    background:green;
    color:white;
    padding:10px 20px;
    border-radius:5px;

}

.edit{

    color:blue;

}

.delete{

    color:red;

}
input{

padding:10px;
width:250px;

}

button{

padding:10px 20px;
background:#ff6b00;
color:white;
border:none;
cursor:pointer;

}

</style>

</head>

<body>

<h2>Restaurant Management</h2>

<br>

<a href="addRestaurant.jsp" class="add">+ Add Restaurant</a>

<br><br>

<table>

<tr>

<th>ID</th>
<th>Name</th>
<th>CuisineType</th>
<th>Rating</th>
<th>Action</th>

</tr>

<%

if(restaurants!=null){

for(Restaurant r:restaurants){

%>

<tr>

<td><%=r.getRestaurantID()%></td>

<td><%=r.getRestaurantName()%></td>

<td><%=r.getCuisineType()%></td>

<td><%=r.getRating()%></td>

<td>

<a class="edit"
href="editRestaurant?RestaurantID=<%=r.getRestaurantID()%>">
    Edit
</a>

|

<a class="delete"
href="deleteRestaurant?RestaurantID=<%=r.getRestaurantID()%>"
onclick="return confirm('Are you sure you want to delete this restaurant?');">
    Delete
</a>

</td>

</tr>

<%

}

}

%>

<form action="manageRestaurants" method="get">

    <input type="text"
           name="search"
           placeholder="Search Restaurant..."
           value="<%= request.getParameter("search")==null ? "" : request.getParameter("search") %>">

    <button type="submit">Search</button>

    <a href="manageRestaurants">Clear</a>

</form>

<br>
</table>

</body>
</html>