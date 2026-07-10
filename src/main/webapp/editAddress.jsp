<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="com.food.model.Address"%>

<%
Address address=(Address)request.getAttribute("address");
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Edit Address</title>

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

background:#ff8400;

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

<h1>Edit Address</h1>

<form action="editAddress" method="post">

<input type="hidden"
name="addressID"
value="<%=address.getAddressID()%>">

<input
type="text"
name="fullName"
placeholder="Enter Full Name"
value="<%=address.getFullName()%>">

<input
type="text"
name="mobile"
placeholder="Enter Mobile Number"
value="<%=address.getMobile()%>">

<input
type="text"
name="houseNo"
placeholder="Enter House No / Flat No"
value="<%=address.getHouseNo()%>">

<input
type="text"
name="area"
placeholder="Enter Area"
value="<%=address.getArea()%>">

<input
type="text"
name="landmark"
placeholder="Enter Landmark"
value="<%=address.getLandmark()%>">

<input
type="text"
name="city"
placeholder="Enter City"
value="<%=address.getCity()%>">

<input
type="text"
name="state"
placeholder="Enter State"
value="<%=address.getState()%>">

<input
type="text"
name="pincode"
placeholder="Enter Pincode"
value="<%=address.getPincode()%>">

<label>Address Type</label>

<select name="addressType">

    <option value="Home"
    <%="Home".equals(address.getAddressType()) ? "selected" : "" %>>
        🏠 Home
    </option>

    <option value="Work"
    <%="Work".equals(address.getAddressType()) ? "selected" : "" %>>
        🏢 Work
    </option>

    <option value="Other"
    <%="Other".equals(address.getAddressType()) ? "selected" : "" %>>
        📍 Other
    </option>

</select>

<br><br>

<button type="submit">

Update Address

</button>

</form>

<a href="savedAddress" class="back">

← Back

</a>

</div>

</body>

</html>