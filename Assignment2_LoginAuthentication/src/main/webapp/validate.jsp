<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
String username = request.getParameter("username");
String password = request.getParameter("password");

if(username != null && password != null &&
   username.equals("admin") &&
   password.equals("admin123"))
{
    session.setAttribute("username", username);

    response.sendRedirect("home.jsp");
}
else
{
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login Failed</title>

<link rel="stylesheet" href="css/style.css">

</head>
<body>

<div class="container">

<h2 style="color:red;">Invalid Username or Password</h2>

<br>

<a href="login.jsp">Try Again</a>

</div>

</body>
</html>

<%
}
%>