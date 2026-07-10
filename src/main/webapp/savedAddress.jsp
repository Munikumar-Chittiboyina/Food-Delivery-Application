<%@page import="java.util.List"%>
<%@page import="com.food.model.Address"%>
<%@page contentType="text/html;charset=UTF-8" language="java"%>

<%
List<Address> addressList =
(List<Address>)request.getAttribute("addressList");
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Saved Addresses</title>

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

.navbar{

display:flex;
justify-content:space-between;
align-items:center;

padding:20px 8%;

background:white;

box-shadow:0 3px 12px rgba(0,0,0,.08);

}

.logo{

font-size:32px;
font-weight:bold;
color:#ff6b00;

}

.navbar a{

text-decoration:none;
color:#333;
margin-left:25px;
font-weight:bold;

}

.container{

width:90%;
max-width:1100px;

margin:40px auto;

}

.header{

display:flex;
justify-content:space-between;
align-items:center;

margin-bottom:30px;

}

.header h1{

color:#333;

}

.addBtn{

background:#ff6b00;
color:white;

padding:12px 24px;

text-decoration:none;

border-radius:8px;

font-weight:bold;

}

.addBtn:hover{

background:#ff8400;

}

.grid{

display:grid;

grid-template-columns:repeat(auto-fill,minmax(350px,1fr));

gap:25px;

}

.card{

background:white;

padding:25px;

border-radius:15px;

box-shadow:0 5px 15px rgba(0,0,0,.08);

transition:.3s;

}

.card:hover{

transform:translateY(-5px);

}

.icon{

font-size:40px;

margin-bottom:15px;

}

.name{

font-size:22px;

font-weight:bold;

margin-bottom:10px;

}

.mobile{

color:#555;

margin-bottom:12px;

}

.address{

line-height:28px;

color:#666;

margin-bottom:20px;

}

.buttons{

display:flex;

gap:12px;

}

.btn{

flex:1;

text-align:center;

padding:10px;

text-decoration:none;

border-radius:8px;

font-weight:bold;

}

.edit{

background:#2196f3;

color:white;

}

.delete{

background:#f44336;

color:white;

}

.empty{

text-align:center;

padding:60px;

background:white;

border-radius:15px;

font-size:22px;

}

</style>

</head>

<body>

<div class="navbar">

<div class="logo">
Foodie
</div>

<div>

<a href="callRestaurantServlet">
Home
</a>

<a href="profile">
Profile
</a>

</div>

</div>

<div class="container">

<div class="header">

<h1>
Saved Addresses
</h1>

<a href="addAddress.jsp" class="addBtn">
+ Add New Address
</a>

</div>

<%

if(addressList!=null && !addressList.isEmpty()){

%>

<div class="grid">

<%

for(Address address : addressList){

%>

<div class="card">

<div class="icon">

<%
if("Home".equals(address.getAddressType())){
%>

🏠

<%
}
else if("Work".equals(address.getAddressType())){
%>

🏢

<%
}
else{
%>

📍

<%
}
%>

</div>

<div class="name">
<%=address.getFullName()%>
</div>

<div class="mobile">
📞 <%=address.getMobile()%>
</div>

<div style="color:#ff6b00;font-weight:bold;margin-bottom:8px;">

<%=address.getAddressType()%>

</div>

<div class="address">

<%=address.getHouseNo()%><br>

<%=address.getArea()%><br>
<%=address.getLandmark()%><br>
<%=address.getCity()%>,
<%=address.getState()%>


<%=address.getPincode()%>

</div>

<div class="buttons">

<a href="editAddress?addressID=<%=address.getAddressID()%>"
class="btn edit">

Edit

</a>

<a href="deleteAddress?addressID=<%=address.getAddressID()%>"
class="btn delete"
onclick="return confirm('Delete this address?')">

Delete

</a>

</div>

</div>

<%

}

%>

</div>

<%

}
else{

%>

<div class="empty">

<h2>No Saved Address</h2>

<br>

<p>

Click <b>Add New Address</b> to save your first address.

</p>

</div>

<%

}

%>

</div>

</body>

</html>