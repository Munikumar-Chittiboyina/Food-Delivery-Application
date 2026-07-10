<%@page import="java.util.List"%>
<%@page import="com.food.model.User"%>

<%
if(session.getAttribute("admin")==null){
    response.sendRedirect("adminLogin.jsp");
    return;
}

List<User> userList =
(List<User>)request.getAttribute("userList");
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>User Management</title>

<style>

body{
    font-family:Arial;
    background:#f5f5f5;
    margin:30px;
}

h2{
    margin-bottom:20px;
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

.delete{
    color:red;
    text-decoration:none;
}

</style>

</head>

<body>

<h2>User Management</h2>

<table>

<tr>

<th>ID</th>
<th>Name</th>
<th>Email</th>
<th>Address</th>
<th>Role</th>
<th>Created</th>
<th>Action</th>

</tr>

<%
for(User user : userList){
%>

<tr>

<td><%=user.getUserID()%></td>

<td><%=user.getUserName()%></td>

<td><%=user.getEmail()%></td>

<td><%=user.getAddress()%></td>

<td><%=user.getRole()%></td>

<td><%=user.getCreateDate()%></td>

<td>

<a class="delete"
href="deleteUser?UserID=<%=user.getUserID()%>"
onclick="return confirm('Delete this user?')">

Delete

</a>

</td>

</tr>

<%
}
%>

</table>

</body>
</html>