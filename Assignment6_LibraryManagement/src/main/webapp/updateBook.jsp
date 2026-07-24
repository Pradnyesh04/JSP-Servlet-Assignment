<%@page import="dao.BookDAO"%>
<%@page import="model.Book"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
Book b = new Book();

b.setId(Integer.parseInt(request.getParameter("id")));
b.setTitle(request.getParameter("title"));
b.setAuthor(request.getParameter("author"));
b.setPublisher(request.getParameter("publisher"));
b.setPrice(Double.parseDouble(request.getParameter("price")));

BookDAO dao = new BookDAO();

dao.updateBook(b);

response.sendRedirect("viewBooks.jsp");
%>