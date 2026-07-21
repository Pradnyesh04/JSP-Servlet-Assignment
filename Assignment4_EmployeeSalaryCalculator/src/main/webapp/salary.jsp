<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%

String empid=request.getParameter("empid");
String empname=request.getParameter("empname");

double basic=Double.parseDouble(request.getParameter("basic"));

double hra=basic*0.20;
double da=basic*0.10;
double ta=basic*0.05;

double gross=basic+hra+da+ta;

double tax;

if(gross>=100000)
{
    tax=gross*0.20;
}
else if(gross>=50000)
{
    tax=gross*0.10;
}
else
{
    tax=0;
}

double netsalary=gross-tax;

%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Salary Slip</title>

<link rel="stylesheet" href="css/style.css">

</head>

<body>

<div class="container">

<h1>Employee Salary Slip</h1>

<hr>

<h3>Employee ID : <%=empid %></h3>

<h3>Employee Name : <%=empname %></h3>

<h3>Basic Salary : ₹ <%=basic %></h3>

<h3>HRA (20%) : ₹ <%=hra %></h3>

<h3>DA (10%) : ₹ <%=da %></h3>

<h3>TA (5%) : ₹ <%=ta %></h3>

<h3>Gross Salary : ₹ <%=gross %></h3>

<h3>Tax : ₹ <%=tax %></h3>

<h3>Net Salary : ₹ <%=netsalary %></h3>

<br>

<a href="index.jsp">

<input type="button" value="Back">

</a>

</div>

</body>
</html>