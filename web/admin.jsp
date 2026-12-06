<%-- 
    Document   : admin
    Created on : 11 28, 26, 10:39:33 PM
    Author     : Vaughn
--%>

<%
    //prevent access thru back-navigation
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);

    //verify login credentials
    if (session.getAttribute("username") == null || !"admin".equals(session.getAttribute("role"))) {
        response.sendRedirect("index.jsp");
        return;
    }
%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Admin Page</title>
    </head>
    <body>
        <section id="backgroundBox">
            <h2>Hello admin!</h2>
            
            <!-- back to home page -->
            <button type="button" id="btn" onclick="window.location.href = 'LogoutServlet'">Sign Out</button>
        </section>
        
    </body>
</html>
