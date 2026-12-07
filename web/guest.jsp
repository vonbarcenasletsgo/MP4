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
    if (session.getAttribute("username") == null || !"guest".equals(session.getAttribute("role"))) {
        response.sendRedirect("index.jsp");
        return;
    }
    
    //get all the movies in the movie catalog file
    Movie[] movies = (Movie[]) request.getAttribute("movies");
    if (movies == null) {
        MovieCatalog defaultCatalog = new MovieCatalog();
        movies = defaultCatalog.getAllMovies();
    }
%>

<%@page import="MovieClasses.Movie, MovieClasses.MovieCatalog"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Guest Page</title>
    </head>
    <body>
        <section id="backgroundBox">
            <section id="backgroundBox">
                <h2>Hello user!</h2>

                <form action="MovieServlet" method="GET">
                    <select name="genre">
                        <option value="All">All Genres</option>
                        <option value="Action">Action</option>
                        <option value="Biography">Biography</option>
                        <option value="Animation">Animation</option>
                        <option value="Drama">Drama</option>
                    </select>
                    <button type="submit" id="btn">Filter</button>
                </form>

                <div>
                    <h2>Movies:</h2>
                    <%
                        for (int i = 0; i < movies.length; i++) {
                            Movie m = movies[i];
                    %>
                    <div>
                        <p>
                            <strong><%= m.getTitle()%></strong> (<%= m.getReleaseYear()%>)<br>
                            Genre: <%= m.getGenre()%> | Theme: <%= m.getTheme()%> | Rating: <%= m.getOwnRating()%>
                        </p>
                        <form action="MovieServlet" method="POST">
                            <input type="hidden" name="action" value="rate">
                            <input type="hidden" name="movieTitle" value="<%= m.getTitle()%>">
                            <input type="number" name="userRating" step="0.1" min="1.0" max="10.0" placeholder="Your rating" required>
                            <button type="submit">Rate</button>
                        </form>
                    </div>
                    <hr>
                    <%
                        }
                    %>
                </div>

                <!-- back to home page -->
                <button type="button" id="btn" onclick="window.location.href = 'LogoutServlet'">Sign Out</button>
            </section>
    </body>
</html>
