<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Login</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial,sans-serif;
}

body{
    background:#f5f5f5;
    display:flex;
    justify-content:center;
    align-items:center;
    height:100vh;
}

.login-box{

    width:350px;
    background:white;
    padding:30px;
    border-radius:10px;
    box-shadow:0 0 15px rgba(0,0,0,.2);

}

.login-box h2{

    text-align:center;
    margin-bottom:20px;
    color:#ff6b00;

}

.input-group{

    margin-bottom:15px;

}

.input-group label{

    display:block;
    margin-bottom:5px;

}

.input-group input{

    width:100%;
    padding:10px;
    border:1px solid #ccc;
    border-radius:5px;

}

button{

    width:100%;
    padding:10px;
    background:#ff6b00;
    color:white;
    border:none;
    border-radius:5px;
    font-size:16px;
    cursor:pointer;

}

button:hover{

    background:#e65c00;

}

.error{

    color:red;
    text-align:center;
    margin-bottom:15px;

}

</style>

</head>
<body>

<div class="login-box">

    <h2>Admin Login</h2>

    <% String error=(String)request.getAttribute("error");
       if(error!=null){
    %>

    <div class="error"><%=error%></div>

    <% } %>

    <form action="<%=request.getContextPath()%>/adminLogin" method="post">

        <div class="input-group">
            <label>Username</label>
            <input type="text" name="username" required>
        </div>

        <div class="input-group">
            <label>Password</label>
            <input type="password" name="password" required>
        </div>

        <button type="submit">Login</button>


			<br><br>
		
		<div style="text-align:center;">
		    <a href="adminForgotPassword.jsp">
		        Forgot Password?
		    </a>
</div>
    </form>

</div>

</body>
</html>