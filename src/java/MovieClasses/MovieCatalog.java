package MovieClasses;


import MovieClasses.Movie;
import java.util.ArrayList;
import java.util.List;

public class MovieCatalog {

    private final Movie[] movies;

    public MovieCatalog() {
        this.movies = new Movie[]{
            new Movie("Tron: Legacy", "Action", 2010, "Sci-Fi", 6.8),
            new Movie("Green Book", "Biography", 2018, "Drama", 8.2),
            new Movie("Isle of Dogs", "Animation", 2018, "Adventure", 7.8),
            new Movie("Parasite", "Drama", 2019, "Thriller", 8.5),
            new Movie("The Pursuit of Happyness", "Biography", 2006, "Drama", 8.0)
        };
    }
    public Movie[] getAllMovies() {
        Movie[] copy = new Movie[movies.length];
        System.arraycopy(movies, 0, copy, 0, movies.length);
        return copy;
    }

    public Movie[] filterByGenre(String selectedGenre) {
        if (selectedGenre == null || selectedGenre.isEmpty() || selectedGenre.equalsIgnoreCase("All")) {
            return getAllMovies();
        }

        List<Movie> matches = new ArrayList<Movie>();
        for (int i = 0; i < movies.length; i++) {
            if (movies[i].getGenre().equalsIgnoreCase(selectedGenre)) {
                matches.add(movies[i]);
            }
        }

        return matches.toArray(new Movie[0]);
    }

    public void applyUserRating(String title, double userRating) {
        if (title == null) {
            return;
        }
        for (int i = 0; i < movies.length; i++) {
            if (movies[i].getTitle().equalsIgnoreCase(title)) {
                double current = movies[i].getOwnRating();
                double updated = (current + userRating) / 2.0;
                if (updated >= current) {
                    updated = current - 0.2;
                }
                if (updated < 1.0) {
                    updated = 1.0;
                }
                if (updated > 10.0) {
                    updated = 10.0;
                }
                
                updated = Math.round(updated * 10.0) / 10.0;
                movies[i].setOwnRating(updated);
                return;
            }
        }
    }
}
