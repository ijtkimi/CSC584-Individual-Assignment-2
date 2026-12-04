<%@page import="java.util.List"%>
<%@page import="com.profile.model.ProfileBean"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>All Student Profiles</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<div class="container">
    <div class="navbar">
        <span class="brand">Profile Management System</span>
        <div>
            <a href="index.jsp">Add Profile</a>
            <a href="ProfileServlet" class="active">View All Profiles</a>
        </div>
    </div>

    <h2>All Student Profiles</h2>

    <% if (request.getAttribute("statusMessage") != null) { %>
        <div class="alert-success"><%= request.getAttribute("statusMessage") %></div>
    <% } %>

    <!-- Option A: Search Profile -->
    <form action="ProfileServlet" method="GET" class="search-box">
        <input type="text" name="keyword" placeholder="Search by Student ID or Name..."
               value="<%= request.getAttribute("keyword") != null ? request.getAttribute("keyword") : "" %>">
        <button type="submit" class="btn">Search</button>
        <a href="ProfileServlet" class="btn btn-secondary">Reset</a>
    </form>

    <table>
        <thead>
            <tr>
                <th>Student ID</th>
                <th>Name</th>
                <th>Programme</th>
                <th>Email</th>
                <th>Hobbies</th>
                <th>Introduction</th>
                <th style="text-align: center;">Actions</th>
            </tr>
        </thead>
        <tbody>
        <%
            List<ProfileBean> list = (List<ProfileBean>) request.getAttribute("profileList");
            if (list != null && !list.isEmpty()) {
                for (ProfileBean p : list) {
        %>
            <tr>
                <td class="col-id"><%= p.getStudentID() %></td>
                <td><%= p.getStudentname() %></td>
                <td><%= p.getProgramme() %></td>
                <td class="col-email"><%= p.getEmail() %></td>
                <td><%= p.getHobbies() %></td>
                <td><%= p.getIntroduction() %></td>
                <td>
                    <div class="actions">
                        <a href="ProfileServlet?action=edit&studentID=<%= p.getStudentID() %>"
                           class="btn btn-icon btn-edit" title="Edit Profile">
                            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"></path>
                                <path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"></path>
                            </svg>
                        </a>
                        <a href="ProfileServlet?action=delete&studentID=<%= p.getStudentID() %>"
                           class="btn btn-icon btn-danger" title="Delete Profile"
                           onclick="return confirm('Are you sure you want to delete <%= p.getStudentID() %>?');">
                            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <polyline points="3 6 5 6 21 6"></polyline>
                                <path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"></path>
                                <line x1="10" y1="11" x2="10" y2="17"></line>
                                <line x1="14" y1="11" x2="14" y2="17"></line>
                            </svg>
                        </a>
                    </div>
                </td>
            </tr>
        <%
                }
            } else {
        %>
            <tr><td colspan="7" style="text-align:center;">No student profiles found.</td></tr>
        <% } %>
        </tbody>
    </table>
</div>
</body>
</html>