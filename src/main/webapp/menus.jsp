<%@page import="java.util.List"%>
<%@page import="com.food.model.Menu"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%
if(session.getAttribute("admin")==null){
    response.sendRedirect("adminLogin.jsp");
    return;
}

List<Menu> menuList=(List<Menu>)request.getAttribute("menuList");
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Manage Menu</title>

<style>

body{

    font-family:Arial;
    background:#f5f5f5;
    margin:30px;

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

.add{

    background:green;
    color:white;
    padding:10px 20px;
    text-decoration:none;
    border-radius:5px;

}

.edit{

    color:blue;
    text-decoration:none;

}

.delete{

    color:red;
    text-decoration:none;

}

</style>

</head>

<body>

<h2>Menu Management</h2>

<br>

<a class="add" href="addMenu.jsp">

+ Add Menu

</a>

<br><br>

<table>

<tr>

<th>ID</th>

<th>Restaurant ID</th>

<th>Item Name</th>

<th>Price</th>

<th>Available</th>

<th>Action</th>

</tr>

<%

if(menuList!=null){

for(Menu m:menuList){

%>

<tr>

<td><%=m.getMenuID()%></td>

<td><%=m.getRestaurantID()%></td>

<td><%=m.getItemName()%></td>

<td>₹<%=m.getPrice()%></td>

<td><%=m.getIsAvailable()%></td>

<td>

<a class="edit"
href="editMenu?menuID=<%=m.getMenuID()%>">

Edit

</a>

|

<a class="delete"
href="deleteMenu?menuID=<%=m.getMenuID()%>"
onclick="return confirm('Delete this menu item?')">

Delete

</a>

</td>

</tr>

<%

}

}

%>

</table>

</body>
</html>