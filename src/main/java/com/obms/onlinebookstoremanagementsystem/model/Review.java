package com.obms.onlinebookstoremanagementsystem.model;

public class Review {
    private String reviewID;
    private String bookID;
    private String userID;
    private int rating;
    private String comment;

    public Review(){
    }

    public Review(String reviewID, String bookID, String userID, int rating, String comment) {
        this.reviewID = reviewID;
        this.bookID = bookID;
        this.userID = userID;
        this.rating = rating;
        this.comment = comment;
    }

    public String getReviewID() {
        return reviewID;
    }

    public void setReviewID(String reviewID) {
        this.reviewID = reviewID;
    }

    public String getBookID() {
        return bookID;
    }

    public void setBookID(String bookID) {
        this.bookID = bookID;
    }

    public String getUserID() {
        return userID;
    }

    public void setUserID(String userID) {
        this.userID = userID;
    }

    public int getRating() {
        return rating;
    }

    public void setRating(int rating) {
        this.rating = rating;
    }

    public String getComment() {
        return comment;
    }

    public void setComment(String comment) {
        this.comment = comment;
    }

    @Override
    public String toString() {
        return "review{" +
                "reviewID='" + reviewID + '\'' +
                ", bookID='" + bookID + '\'' +
                ", userID='" + userID + '\'' +
                ", rating=" + rating +
                ", comment='" + comment + '\'' +
                '}';
    }
}
