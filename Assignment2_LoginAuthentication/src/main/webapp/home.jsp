<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
String user = (String)session.getAttribute("username");

if(user == null)
{
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Home</title>

<link rel="stylesheet" href="css/style.css">

</head>
<body>

<div class="container">

<h1>Welcome <%= user %></h1>

<br>

<h3>Login Successful</h3>

<br>

<a href="logout.jsp">

<input type="button" value="Logout">

</a>

</div>

</body>
</html>