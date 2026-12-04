<%-- 
    Document   : profile
    Created on : Dec 2, 2026, 6:24:39 PM
    Author     : izzat
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<jsp:useBean id="profile" class="com.profile.model.ProfileBean" scope="request" />
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Profile Details</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<div class="container">
    <div class="navbar">
        <span class="brand">Profile Management System</span>
        <div>
            <a href="index.jsp">Add Profile</a>
            <a href="ProfileServlet">View All Profiles</a>
        </div>
    </div>

    <div class="alert-success">
        <%= request.getAttribute("message") != null ? request.getAttribute("message") : "Profile saved successfully!" %>
    </div>

    <h2>Submitted Student Profile</h2>
    <table>
        <tr><th style="width: 220px;">Student ID</th><td><jsp:getProperty name="profile" property="studentID" /></td></tr>
        <tr><th>Full Name</th><td><jsp:getProperty name="profile" property="studentname" /></td></tr>
        <tr><th>Programme</th><td><jsp:getProperty name="profile" property="programme" /></td></tr>
        <tr><th>Email</th><td><jsp:getProperty name="profile" property="email" /></td></tr>
        <tr><th>Hobbies</th><td><jsp:getProperty name="profile" property="hobbies" /></td></tr>
        <tr><th>Introduction</th><td><jsp:getProperty name="profile" property="introduction" /></td></tr>
    </table>

    <a href="ProfileServlet" class="btn">View All Profiles</a>
    <a href="index.jsp" class="btn btn-secondary">Add Another Profile</a>
</div>
</body>
</html>