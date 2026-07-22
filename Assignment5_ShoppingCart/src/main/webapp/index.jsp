<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Shopping Cart Application</title>

<link rel="stylesheet" href="css/style.css">

</head>
<body>

<div class="container">

<h1>Shopping Cart</h1>

<form action="cart.jsp" method="post">

<label>Select Product</label>

<select name="product">

<option>Laptop</option>
<option>Mouse</option>
<option>Keyboard</option>
<option>Monitor</option>
<option>Headphones</option>
<option>Printer</option>

</select>

<br><br>

<input type="submit" value="Add To Cart">

</form>

</div>

</body>
</html>