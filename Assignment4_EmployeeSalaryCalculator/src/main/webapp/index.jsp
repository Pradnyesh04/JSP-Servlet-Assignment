<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee Salary Calculator</title>

<link rel="stylesheet" href="css/style.css">

</head>

<body>

<div class="container">

<h1>Employee Salary Calculator</h1>

<form action="salary.jsp" method="post">

<label>Employee ID</label>
<input type="text" name="empid" required>

<label>Employee Name</label>
<input type="text" name="empname" required>

<label>Basic Salary</label>
<input type="number" name="basic" required>

<br><br>

<input type="submit" value="Calculate Salary">
<input type="reset" value="Clear">

</form>

</div>

</body>
</html>