<%@page contentType="text/html" pageEncoding="UTF-8"%>
<jsp:useBean id="profile" class="com.profile.model.ProfileBean" scope="request" />
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Student Profile</title>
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

    <h2>Edit Student Profile</h2>

    <form action="ProfileServlet" method="POST">
        <input type="hidden" name="action" value="update">

        <label for="studentID">Student ID (Cannot be changed)</label>
        <input type="text" id="studentID" name="studentID" value="<jsp:getProperty name='profile' property='studentID'/>" readonly>

        <label for="studentname">Full Name</label>
        <input type="text" id="studentname" name="studentname" value="<jsp:getProperty name='profile' property='studentname'/>" required>

        <label for="programme">Programme</label>
        <input type="text" id="programme" name="programme" value="<jsp:getProperty name='profile' property='programme'/>" required>

        <label for="email">Email Address</label>
        <input type="email" id="email" name="email" value="<jsp:getProperty name='profile' property='email'/>" required>

        <label for="hobbies">Hobbies</label>
        <input type="text" id="hobbies" name="hobbies" value="<jsp:getProperty name='profile' property='hobbies'/>">

        <label for="introduction">Self Introduction</label>
        <textarea id="introduction" name="introduction"><jsp:getProperty name="profile" property="introduction"/></textarea>

        <button type="submit" class="btn">Update Profile</button>
        <a href="ProfileServlet" class="btn btn-secondary">Cancel</a>
    </form>
</div>
</body>
</html>