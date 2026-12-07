<%-- 
    Document   : footer
    Created on : 10 26, 26, 8:26:18 PM
    Author     : Koji
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="style.css">
    </head>
    <body>
        <!-- <jsp:include page="/VisitCounterServlet" /> -->
        <footer id="footer">
            <span class="footer-mp">MP4</span>
            <span class="footer-date">The date is: ${applicationScope.timeNow}</span>
            <span class="footer-visits">Visits: ${applicationScope.visitCounter}</span>
        </footer>
    </body>
</html>
