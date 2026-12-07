<%-- 
    Document   : newindex
    Created on : 11 28, 26, 10:24:47 PM
    Author     : Vaughn
    Purpose    : movie recommendation website reviewer can review, user can only view
--%>

<%
    String role = (String) session.getAttribute("role");

    if ("user".equals(role) | "reviewer".equals(role)) {
        response.sendRedirect("MovieServlet");
    }
%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Machine Problem 4</title>
        <link rel="stylesheet" href="/MP4/style.css">
    </head>
    <body>
        <section id="backgroundBox">
            <form action="/MP4/LoginServlet" method="POST">
                <h2>Login</h2>
                
                <input type="text" id="userName" name="userName" placeholder="Name">
                
                </br>
                
                <input type="text" id="password" name="password" placeholder="Password">
                
                </br>


                <select id="role" name="role" required>
                    <option value="" disabled selected>--Select Role--</option>
                    <option value="user">User</option>
                    <option value="reviewer">Reviewer</option>
                </select>

                <button type="submit" id="btn">Log-In</button>
            </form>
        </section>
    </body>
</html>
