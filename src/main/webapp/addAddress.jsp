<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Add Address</title>

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:Segoe UI,sans-serif;
}

body{

background:#f5f5f5;

}

.container{

width:500px;

margin:50px auto;

background:white;

padding:35px;

border-radius:15px;

box-shadow:0 5px 15px rgba(0,0,0,.15);

}

h1{

text-align:center;

color:#ff6b00;

margin-bottom:30px;

}

input,select{

width:100%;

padding:12px;

margin-bottom:18px;

border:1px solid #ddd;

border-radius:8px;

font-size:16px;

}

button{

width:100%;

padding:15px;

background:#ff6b00;

color:white;

border:none;

border-radius:8px;

font-size:18px;

cursor:pointer;

}

button:hover{

background:#ff8500;

}

.back{

display:block;

text-align:center;

margin-top:20px;

text-decoration:none;

color:#ff6b00;

}

</style>

</head>

<body>

<div class="container">

<h1>Add New Address</h1>

<form action="addAddress" method="post">

<input type="text" name="fullName"
placeholder="Full Name" required>

<input type="text" name="mobile"
placeholder="Mobile Number" required>

<input type="text" name="houseNo"
placeholder="House No / Flat No" required>

<input type="text" name="area"
placeholder="Area / Street" required>

<input type="text" name="landmark"
placeholder="Landmark" required>



<input type="text" name="city"
placeholder="City" required>

<input type="text" name="state"
placeholder="State" required>

<input type="text" name="pincode"
placeholder="Pincode" required>

<label>Address Type</label>

<select name="addressType" required>

    <option value="">Select Address Type</option>

    <option value="Home">🏠 Home</option>

    <option value="Work">🏢 Work</option>

    <option value="Other">📍 Other</option>

</select>

<br><br>

<button type="submit">

Save Address

</button>

</form>

<a href="savedAddress" class="back">

← Back

</a>

</div>

</body>

</html>