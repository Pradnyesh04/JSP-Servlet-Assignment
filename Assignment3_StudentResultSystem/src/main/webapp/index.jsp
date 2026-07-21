<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Online Student Result System</title>

<link rel="stylesheet" href="css/style.css">

</head>

<body>

<div class="container">

<h1>Student Result System</h1>

<form action="result.jsp" method="post">

<label>Student Name</label>
<input type="text" name="name" required>

<label>PRN Number</label>
<input type="text" name="prn" required>

<label>Java Marks</label>
<input type="number" name="java" min="0" max="100" required>

<label>DSA Marks</label>
<input type="number" name="dsa" min="0" max="100" required>

<label>Cloud Computing Marks</label>
<input type="number" name="cloud" min="0" max="100" required>

<label>IoT Marks</label>
<input type="number" name="iot" min="0" max="100" required>

<label>Statistics Marks</label>
<input type="number" name="stats" min="0" max="100" required>

<br><br>

<input type="submit" value="Calculate Result">

<input type="reset" value="Clear">

</form>

</div>

</body>
</html>