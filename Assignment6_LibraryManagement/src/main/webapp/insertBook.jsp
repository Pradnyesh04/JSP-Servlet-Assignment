<%@page import="dao.BookDAO"%>
<%@page import="model.Book"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%

String title=request.getParameter("title");
String author=request.getParameter("author");
String publisher=request.getParameter("publisher");
double price=Double.parseDouble(request.getParameter("price"));

Book book=new Book();

book.setTitle(title);
book.setAuthor(author);
book.setPublisher(publisher);
book.setPrice(price);

BookDAO dao=new BookDAO();

int status=dao.addBook(book);

if(status>0)
{
    response.sendRedirect("viewBooks.jsp");
}
else
{
    out.println("<h2>Book Not Added!</h2>");
}

%>