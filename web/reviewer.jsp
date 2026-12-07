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
    if (session.getAttribute("username") == null || !"reviewer".equals(session.getAttribute("role"))) {
        response.sendError(HttpServletResponse.SC_FORBIDDEN, "You do not have permission to access this page.");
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
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Reviewer Page</title>
    </head>
    <body>
        <section id="backgroundBox" class="table-box">
            <h2>Hello reviewer!</h2>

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
            </br>
            <h2>Movies:</h2>
            <%-- table creation for da user --%>
            <table class="movie-table">
                <thead>
                    <tr>
                        <th>Title</th>
                        <th>Year</th>
                        <th>Genre</th>
                        <th>Theme</th>
                        <th>Rating</th>
                        <th>Rate</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        if (movies != null) {
                            for (int i = 0; i < movies.length; i++) {
                                Movie m = movies[i];
                    %>
                    <tr>
                        <td><strong><%= m.getTitle()%></strong></td>
                        <td><%= m.getReleaseYear()%></td>
                        <td><%= m.getGenre()%></td>
                        <td><%= m.getTheme()%></td>
                        <td><%= m.getOwnRating()%></td>
                        <td>
                            <form class="rate-form" action="MovieServlet" method="POST">
                                <input type="hidden" name="action" value="rate">
                                <input type="hidden" name="movieTitle" value="<%= m.getTitle()%>">
                                <input class="rate-input" type="number" name="reviewerRating" step="0.1" min="1.0" max="10.0" placeholder="1.0-10.0" required>
                                <button class="rate-btn" type="submit">Rate</button>
                            </form>
                        </td>
                    </tr>
                    <%
                            }
                        }
                    %>
                </tbody>
            </table>

            <!-- back to home page -->
            <button type="button" id="btn" onclick="window.location.href = 'LogoutServlet'">Sign Out</button>
        </section>

    </body>
</html>
