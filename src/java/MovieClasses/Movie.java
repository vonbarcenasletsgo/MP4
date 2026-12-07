package MovieClasses;

/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

/**
 *
 * @author Vaughn
 */
public class Movie {
    private String title;
    private String genre;
    private int releaseYear;
    private double ownRating;
    private String theme;
    
    public Movie(String title, String genre, int releaseYear, String theme, double ownRating){
        this.title = title;
        this.genre = genre;
        this.releaseYear = releaseYear;
        this.ownRating = ownRating;
        this.theme = theme;
        
    }
    
    public String getTheme(){
        return theme;
    }
    
    public void setTheme(String theme){
        this.theme = theme;
    }
    public String getTitle(){
        return title;
    }
    
    public void setTitle(String title){
        this.title = title;
    }
    
    public String getGenre(){
        return genre;
    }
    
    public void setGenre(String genre){
        this.genre = genre;
    }
    public int getReleaseYear(){
        return releaseYear;
    }
    
    public void setReleaseYear(int releaseYear){
        this.releaseYear = releaseYear;
    }
    public double getOwnRating(){
        return ownRating;
    }
    
    public void setOwnRating(double ownRating){
        this.ownRating = ownRating;
    }
    
}
