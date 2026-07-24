<%@page import="java.util.ArrayList"%>
<%@page import="dao.BookDAO"%>
<%@page import="model.Book"%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%

BookDAO dao = new BookDAO();

ArrayList<Book> list = dao.getAllBooks();

%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>View Books</title>

<link rel="stylesheet" href="css/style.css">

</head>

<body>

<div class="container">

<h1>Library Books</h1>

<table>

<tr>

<th>ID</th>
<th>Title</th>
<th>Author</th>
<th>Publisher</th>
<th>Price</th>
<th>Edit</th>
<th>Delete</th>

</tr>

<%

for(Book b:list)
{

%>

<tr>

<td><%=b.getId()%></td>

<td><%=b.getTitle()%></td>

<td><%=b.getAuthor()%></td>

<td><%=b.getPublisher()%></td>

<td><%=b.getPrice()%></td>

<td>

<a href="editBook.jsp?id=<%=b.getId()%>">

Edit

</a>

</td>

<td>

<a href="deleteBook.jsp?id=<%=b.getId()%>">

Delete

</a>

</td>

</tr>

<%

}

%>

</table>

<br>

<a href="index.jsp">

<input type="button" value="Home">

</a>

</div>

</body>
</html>