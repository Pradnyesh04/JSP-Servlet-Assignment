<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%

String name=request.getParameter("name");
String prn=request.getParameter("prn");

int java=Integer.parseInt(request.getParameter("java"));
int dsa=Integer.parseInt(request.getParameter("dsa"));
int cloud=Integer.parseInt(request.getParameter("cloud"));
int iot=Integer.parseInt(request.getParameter("iot"));
int stats=Integer.parseInt(request.getParameter("stats"));

int total=java+dsa+cloud+iot+stats;

double percentage=total/5.0;

String grade;
String result;

if(java<35 || dsa<35 || cloud<35 || iot<35 || stats<35)
{
    grade="F";
    result="FAIL";
}
else if(percentage>=90)
{
    grade="A+";
    result="PASS";
}
else if(percentage>=80)
{
    grade="A";
    result="PASS";
}
else if(percentage>=70)
{
    grade="B";
    result="PASS";
}
else if(percentage>=60)
{
    grade="C";
    result="PASS";
}
else if(percentage>=50)
{
    grade="D";
    result="PASS";
}
else
{
    grade="F";
    result="FAIL";
}

%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Result</title>

<link rel="stylesheet" href="css/style.css">

</head>

<body>

<div class="container">

<h1>Student Result</h1>

<hr>

<h3>Name : <%=name %></h3>

<h3>PRN : <%=prn %></h3>

<h3>Total Marks : <%=total %> / 500</h3>

<h3>Percentage : <%=percentage %>%</h3>

<h3>Grade : <%=grade %></h3>

<h3>Result : <%=result %></h3>

<br>

<a href="index.jsp">

<input type="button" value="Back">

</a>

</div>

</body>

</html>