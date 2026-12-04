<%-- 
    Document   : viewProfiles
    Author     : jojjo
--%>


<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="com.profilemanagement.model.ProfileBean"%>

<%!
    private String escapeHTML(String value) {
        if (value == null) {
            return "";
        }

        return value.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#39;");
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Manage Student Profiles</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div class="container">

    <h1>Manage Student Profiles</h1>

    <% if ("true".equals(request.getAttribute("deleted"))) { %>
        <p style="color:green;">
            Profile deleted successfully!
        </p>
    <% } %>

    <!-- SEARCH PROFILE -->
    <h2>Search Profile</h2>

    <form action="ProfileServlet" method="get">

        <label>Enter Student ID:</label>

        <input type="text"
               name="searchStudentID"
               value="<%= escapeHTML((String) request.getAttribute("searchStudentID")) %>"
               placeholder="Enter Student ID">

        <button type="submit">Search</button>

    </form>

    <p>
        <a href="ProfileServlet">View All Profiles</a>
    </p>

    <hr>

    <h2>Student Profile Records</h2>

    <%
        List<ProfileBean> profiles =
            (List<ProfileBean>) request.getAttribute("profiles");
    %>

    <% if (profiles != null && !profiles.isEmpty()) { %>

        <table border="1" cellpadding="10"
               cellspacing="0" width="100%">

            <tr>
                <th>Student ID</th>
                <th>Name</th>
                <th>Programme</th>
                <th>Email</th>
                <th>Hobbies</th>
                <th>Introduction</th>
                <th>Action</th>
            </tr>

            <% for (ProfileBean profile : profiles) { %>

                <tr>

                    <td><%= escapeHTML(profile.getStudentID()) %></td>

                    <td><%= escapeHTML(profile.getName()) %></td>

                    <td><%= escapeHTML(profile.getProgramme()) %></td>

                    <td><%= escapeHTML(profile.getEmail()) %></td>

                    <td><%= escapeHTML(profile.getHobbies()) %></td>

                    <td><%= escapeHTML(profile.getIntroduction()) %></td>

                    <td>
                        <form action="ProfileServlet" method="post"
                              onsubmit="return confirm('Are you sure you want to delete this profile?');">

                            <input type="hidden"
                                   name="action"
                                   value="delete">

                            <input type="hidden"
                                   name="studentID"
                                   value="<%= escapeHTML(profile.getStudentID()) %>">

                            <button type="submit">Delete</button>

                        </form>
                    </td>

                </tr>

            <% } %>

        </table>

    <% } else { %>

        <p>No student profiles found.</p>

    <% } %>

    <br>

    <a href="index.html">Register New Profile</a>

</div>

</body>
</html>


