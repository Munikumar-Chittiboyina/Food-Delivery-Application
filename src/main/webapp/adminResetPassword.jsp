<%@page import="com.food.model.Admin"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%
Admin admin=(Admin)request.getAttribute("admin");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Reset Password</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Poppins',sans-serif;
}

body{
    background:#f4f4f4;
    display:flex;
    justify-content:center;
    align-items:center;
    height:100vh;
}

.container{
    width:420px;
    background:#fff;
    padding:35px;
    border-radius:12px;
    box-shadow:0 5px 20px rgba(0,0,0,.15);
}

h2{
    text-align:center;
    color:#ff6b00;
    margin-bottom:30px;
}

label{
    display:block;
    font-weight:600;
    color:#333;
    margin-bottom:8px;
}

input[type=password]{
    width:100%;
    padding:12px;
    margin-bottom:20px;
    border:1px solid #ccc;
    border-radius:6px;
    font-size:15px;
}

input[type=password]:focus{
    outline:none;
    border-color:#ff6b00;
    box-shadow:0 0 5px rgba(255,107,0,.3);
}

button{
    width:100%;
    padding:13px;
    border:none;
    border-radius:6px;
    background:#ff6b00;
    color:white;
    font-size:16px;
    font-weight:bold;
    cursor:pointer;
    transition:.3s;
}

button:hover{
    background:#e65c00;
}

.back{

    display:block;
    text-align:center;
    margin-top:18px;
    text-decoration:none;
    color:#555;
    font-weight:600;

}

.back:hover{

    color:#ff6b00;

}

</style>

</head>

<body>

<div class="container">

<h2>Reset Password</h2>

<form action="adminResetPassword" method="post">

<input
type="hidden"
name="adminId"
value="<%=admin.getAdminId()%>">

<label>New Password</label>

<input
type="password"
name="password"
placeholder="Enter New Password"
required>

<label>Confirm Password</label>

<input
type="password"
name="confirmPassword"
placeholder="Confirm Password"
required>

<button type="submit">
Reset Password
</button>

</form>

<a href="adminLogin.jsp" class="back">
← Back to Login
</a>

</div>

</body>
</html>