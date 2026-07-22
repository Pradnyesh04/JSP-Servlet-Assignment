<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.ArrayList"%>

<%
String product = request.getParameter("product");

ArrayList<String> cart = (ArrayList<String>)session.getAttribute("cart");

if(cart != null && product != null)
{
    cart.remove(product);
}

session.setAttribute("cart", cart);

response.sendRedirect("cart.jsp");
%>