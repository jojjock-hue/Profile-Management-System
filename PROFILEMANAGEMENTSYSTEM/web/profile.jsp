<%-- 
    Document   : profile
    Created on : Dec 4, 2026, 3:41:07 PM
    Author     : jojjo
--%>


<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Profile Saved</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

    <div class="container">

        <h1>Profile Saved Successfully!</h1>

        <p>Your personal information has been saved
           into the database.</p>

        <div class="profile-details">

            <p><strong>Student ID:</strong>
                <%= request.getAttribute("profile") != null
                ? ((com.profilemanagement.model.ProfileBean)
                request.getAttribute("profile")).getStudentID()
                : "" %></p>

            <p><strong>Full Name:</strong>
                <%= ((com.profilemanagement.model.ProfileBean)
                request.getAttribute("profile")).getName() %></p>

            <p><strong>Programme:</strong>
                <%= ((com.profilemanagement.model.ProfileBean)
                request.getAttribute("profile")).getProgramme() %></p>

            <p><strong>Email:</strong>
                <%= ((com.profilemanagement.model.ProfileBean)
                request.getAttribute("profile")).getEmail() %></p>

            <p><strong>Hobbies:</strong>
                <%= ((com.profilemanagement.model.ProfileBean)
                request.getAttribute("profile")).getHobbies() %></p>

            <p><strong>Self-Introduction:</strong></p>

            <p>
                <%= ((com.profilemanagement.model.ProfileBean)
                request.getAttribute("profile")).getIntroduction() %>
            </p>

        </div>

        <a href="index.html">Register Another Profile</a>
        <br>
        <a href="ProfileServlet">View All Profiles</a>

    </div>

</body>
</html>
