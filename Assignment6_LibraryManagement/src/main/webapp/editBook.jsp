<%@page import="dao.BookDAO"%>
<%@page import="model.Book"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
int id = Integer.parseInt(request.getParameter("id"));

BookDAO dao = new BookDAO();
Book b = dao.getBookById(id);
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Book</title>
<link rel="stylesheet" href="css/style.css">
</head>

<body>

<div class="container">

<h1>Edit Book</h1>

<form action="updateBook.jsp" method="post">

<input type="hidden" name="id" value="<%=b.getId()%>">

<label>Book Title</label>
<input type="text" name="title" value="<%=b.getTitle()%>" required>

<label>Author</label>
<input type="text" name="author" value="<%=b.getAuthor()%>" required>

<label>Publisher</label>
<input type="text" name="publisher" value="<%=b.getPublisher()%>" required>

<label>Price</label>
<input type="number" step="0.01" name="price" value="<%=b.getPrice()%>" required>

<br><br>

<input type="submit" value="Update Book">

</form>

</div>

</body>
</html>