<%-- 
    Document   : error
    Created on : 10 17, 26, 11:13:06 PM
    Author     : Vaughn
--%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Error!</title>
    </head>
    <body>
        <div id="backgroundBox">
            <h2><span style="color: red">ERROR!</span></h2>
            <%
                String loginError = (String) request.getAttribute("errorMessage");
                Object statusCode = request.getAttribute("javax.servlet.error.status_code");

                if (loginError != null && !loginError.isEmpty()) {
            %>
                    <h3><%= loginError %></h3>
            <%
                } else if (statusCode != null && statusCode.toString().equals("400")) {
            %>
                    <h3>400 - Bad Request</h3>
                    <p>${requestScope['javax.servlet.error.message']}</p>
            <%
                } else if (statusCode != null && statusCode.toString().equals("403")) {
            %>
                    <h3>403 - Unauthorized Access</h3>
                    <p>${requestScope['javax.servlet.error.message']}</p>
            <%
                } else if (statusCode != null && statusCode.toString().equals("404")) {
            %>
                    <h3>404 - Page Not Found</h3>
            <%
                } else if (statusCode != null) {
            %>
                    <h3>Error <%= statusCode %></h3>
            <%
                } else {
            %>
                    <h3>An unexpected error occurred.</h3>
            <%
                }
            %>
            <form action="index.jsp">
                <button id="btn" type="submit">Return to Homepage</button>
            </form>
        </div>
    </body>
</html>
