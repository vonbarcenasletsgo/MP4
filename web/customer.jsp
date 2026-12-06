<%-- 
    Document   : guest
    Created on : 11 28, 26, 10:39:44 PM
    Author     : Vaughn
--%>

<%
    //prevent access thru back-navigation
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);

    //verify login credentials
    if (session.getAttribute("username") == null || !"customer".equals(session.getAttribute("role"))) {
        response.sendRedirect("index.jsp");
        return; 
    }
%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Customer Page</title>
    </head>
    <body>
        <section id="backgroundBox">
            <h2>Hello customer!</h2>
            
            <!-- back to home page -->
            <button type="button" id="btn" onclick="window.location.href = 'LogoutServlet'">Sign Out</button>
        </section>
    </body>
</html>
