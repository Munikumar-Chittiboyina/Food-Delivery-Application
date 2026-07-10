<%@page import="com.food.model.Admin"%>

<%
Admin admin=(Admin)request.getAttribute("admin");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Profile</title>

<style>

body{
    font-family:Arial;
    background:#f4f4f4;
}

.box{

    width:450px;
    margin:40px auto;
    background:white;
    padding:30px;
    border-radius:10px;
    box-shadow:0 0 10px gray;

}

h2{

    color:#ff6b00;
    text-align:center;

}

table{

    width:100%;
    margin-top:20px;

}

td{

    padding:10px;

}

.btn{

    display:block;
    text-align:center;
    text-decoration:none;
    background:#ff6b00;
    color:white;
    padding:12px;
    margin-top:20px;
    border-radius:5px;

}

</style>

</head>

<body>

<div class="box">

<h2>Admin Profile</h2>

<table>

<tr>
<td><b>ID</b></td>
<td><%=admin.getAdminId()%></td>
</tr>

<tr>
<td><b>Name</b></td>
<td><%=admin.getUsername()%></td>
</tr>

</table>

<a href="editAdminProfile?adminId=<%=admin.getAdminId()%>" class="btn">
Edit Profile
</a>



<a href="adminLogout" class="btn">
Logout
</a>

</div>

</body>
</html>