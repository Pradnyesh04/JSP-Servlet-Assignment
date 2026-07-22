<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.ArrayList" %>

<%
String product = request.getParameter("product");

ArrayList<String> cart = (ArrayList<String>) session.getAttribute("cart");

if(cart == null)
{
    cart = new ArrayList<String>();
}

if(product != null)
{
    cart.add(product);
}

session.setAttribute("cart", cart);
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Shopping Cart</title>

<link rel="stylesheet" href="css/style.css">

</head>
<body>

<div class="container">

<h1>Your Shopping Cart</h1>

<hr>

<%
if(cart.size()==0)
{
%>

<h3>Cart is Empty</h3>

<%
}
else
{
%>

<table border="1" width="100%">

<tr>
<th>Product</th>
<th>Action</th>
</tr>

<%
for(String item : cart)
{
%>

<tr>

<td><%= item %></td>

<td>

<a href="remove.jsp?product=<%= item %>">

Remove

</a>

</td>

</tr>

<%
}
%>

</table>

<br>

<h3>Total Products : <%= cart.size() %></h3>

<%
}
%>

<br>

<a href="index.jsp">

<input type="button" value="Continue Shopping">

</a>

</div>

</body>
</html>