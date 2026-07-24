<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Book</title>

<link rel="stylesheet" href="css/style.css">

</head>

<body>

<div class="container">

<h1>Add New Book</h1>

<form action="insertBook.jsp" method="post">

<label>Book Title</label>
<input type="text" name="title" required>

<label>Author</label>
<input type="text" name="author" required>

<label>Publisher</label>
<input type="text" name="publisher" required>

<label>Price</label>
<input type="number" step="0.01" name="price" required>

<br><br>

<input type="submit" value="Save Book">

<input type="reset" value="Clear">

</form>

<br>

<a href="index.jsp">

<input type="button" value="Home">

</a>

</div>

</body>
</html>