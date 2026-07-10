<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Forgot Password</title>

<style>

body{
font-family:Arial;
background:#f5f5f5;
display:flex;
justify-content:center;
align-items:center;
height:100vh;
}

.box{
width:350px;
background:white;
padding:30px;
border-radius:10px;
box-shadow:0 0 10px gray;
}

input{
width:100%;
padding:10px;
margin:15px 0;
}

button{
width:100%;
padding:12px;
background:#ff6b00;
color:white;
border:none;
cursor:pointer;
}

</style>

</head>

<body>

<div class="box">

<h2>Forgot Password</h2>

<form action="adminForgotPassword" method="post">

Username

<input
type="text"
name="username"
required>

<button>
Verify
</button>

</form>

</div>

</body>
</html>