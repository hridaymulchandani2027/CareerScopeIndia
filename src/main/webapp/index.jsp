<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>CareerScope India</title>
<link rel="stylesheet" href="style.css">
</head>
<body>
<div class="container">
    <h1>CareerScope India</h1>
    <p>Find Jobs &amp; Internships in India instantly</p>

    <form action="search.jsp" method="get" class="search-form">
        <input type="text" name="keyword" placeholder="Enter job title or skill..." required>
        <button type="submit">Search</button>
    </form>

    <p><a href="about_us.jsp" class="back-btn">About Us</a></p>
</div>
</body>
</html>
