<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Registration Form</title>

<link rel="stylesheet" href="css/style.css">

</head>

<body>

<div class="container">

    <h1>Student Registration Form</h1>

    <form action="success.jsp" method="post">

        <label>Full Name</label>
        <input type="text" name="name" required>

        <label>PRN Number</label>
        <input type="text" name="prn" required>

        <label>Email</label>
        <input type="email" name="email" required>

        <label>Mobile Number</label>
        <input type="text" name="mobile" required>

        <label>Gender</label>

        <div class="gender">
            <input type="radio" name="gender" value="Male"> Male

            <input type="radio" name="gender" value="Female"> Female

            <input type="radio" name="gender" value="Other"> Other
        </div>

        <label>Course</label>

        <select name="course">

            <option>BCA</option>

            <option>BSc CS</option>

            <option>MCA</option>

            <option>MSc CS</option>

        </select>

        <label>Address</label>

        <textarea name="address" rows="4"></textarea>

        <label>Password</label>

        <input type="password" name="password" required>

        <br><br>

        <input type="submit" value="Register">

        <input type="reset" value="Clear">

    </form>

</div>

</body>
</html>