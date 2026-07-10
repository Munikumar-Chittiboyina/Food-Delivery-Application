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

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Poppins',sans-serif;
}

body{
    background:#f4f4f4;
}

.container{
    width:550px;
    margin:40px auto;
    background:#fff;
    padding:35px;
    border-radius:12px;
    box-shadow:0 5px 20px rgba(0,0,0,.15);
}

h2{
    text-align:center;
    color:#ff6b00;
    margin-bottom:25px;
}

.section-title{
    font-size:20px;
    color:#333;
    margin:25px 0 15px;
    border-bottom:2px solid #ff6b00;
    padding-bottom:8px;
}

table{
    width:100%;
}

td{
    padding:12px;
}

td:first-child{
    font-weight:bold;
    width:140px;
}

input{
    width:100%;
    padding:12px;
    border:1px solid #ccc;
    border-radius:6px;
    margin-top:8px;
    margin-bottom:18px;
    font-size:15px;
}

input:focus{
    outline:none;
    border-color:#ff6b00;
}

.btn{
    width:100%;
    padding:13px;
    background:#ff6b00;
    color:white;
    border:none;
    border-radius:6px;
    font-size:16px;
    cursor:pointer;
    margin-top:10px;
}

.btn:hover{
    background:#e65c00;
}

.logout{
    background:#d32f2f;
}

.logout:hover{
    background:#b71c1c;
}

</style>

</head>

<body>

<div class="container">

<h2>Admin Profile</h2>

<table>

<tr>
<td>ID</td>
<td><%=admin.getAdminId()%></td>
</tr>

<tr>
<td>Username</td>
<td><%=admin.getUsername()%></td>
</tr>

</table>

<div class="section-title">
Edit Profile
</div>

<form action="updateAdminProfile" method="post">

<input
type="hidden"
name="adminId"
value="<%=admin.getAdminId()%>">

<label>Username</label>

<input
type="text"
name="username"
value="<%=admin.getUsername()%>"
required>

<button class="btn">
Update Profile
</button>

</form>


<div class="section-title">
Change Password
</div>

<form action="changePassword" method="post">

<input
type="hidden"
name="adminId"
value="<%=admin.getAdminId()%>">

<label>Current Password</label>

<input
type="password"
name="oldPassword"
required>

<label>New Password</label>

<input
type="password"
name="newPassword"
required>

<label>Confirm Password</label>

<input
type="password"
name="confirmPassword"
required>

<button class="btn">
Change Password
</button>

</form>

<form action="adminLogout">

<button class="btn logout">
Logout
</button>

</form>

</div>

</body>
</html>