<%-- 
    Document   : index
    Created on : Dec 2, 2026, 6:23:34 PM
    Author     : izzat
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Register Student Profile</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<div class="container">
    <div class="navbar">
        <span class="brand">Profile Management System</span>
        <div>
            <a href="index.jsp" class="active">Add Profile</a>
            <a href="ProfileServlet">View All Profiles</a>
        </div>
    </div>

    <h2>Create Student Profile</h2>

    <% if (request.getAttribute("errorMessage") != null) { %>
        <div class="alert-error"><%= request.getAttribute("errorMessage") %></div>
    <% } %>

    <form action="ProfileServlet" method="POST">
        <label for="studentID">Student ID</label>
        <input type="text" id="studentID" name="studentID" required placeholder="e.g., 2025124107">

        <label for="studentname">Full Name</label>
        <input type="text" id="studentname" name="studentname" required placeholder="Enter full name">

        <label for="programme">Programme</label>
        <input type="text" id="programme" name="programme" required placeholder="e.g., CS240 - Bachelor of Information Technology">

        <label for="email">Email Address</label>
        <input type="email" id="email" name="email" required placeholder="student@uitm.edu.my">

        <label for="hobbies">Hobbies</label>
        <input type="text" id="hobbies" name="hobbies" placeholder="e.g., Coding, Reading, Badminton">

        <label for="introduction">Self Introduction</label>
        <textarea id="introduction" name="introduction" placeholder="Tell us a little bit about yourself..."></textarea>

        <button type="submit" class="btn">Submit Profile</button>
    </form>
</div>
</body>
</html>