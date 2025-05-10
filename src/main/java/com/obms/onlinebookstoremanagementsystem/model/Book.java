package com.obms.onlinebookstoremanagementsystem.model;

public class Book {
    private String bookID;
    private String title;
    private String author;
    private String description;
    private double price;
    private String genre;
    private int numberOfPages;
    private String publisher;
    private String isbn;
    private int stock;
    private String binding;

    public Book(){
    }

    public Book(String bookID, String title, String author, String description, double price, String genre, int numberOfPages, String publisher, String isbn, int stock, String binding) {
        this.bookID = bookID;
        this.title = title;
        this.author = author;
        this.description = description;
        this.price = price;
        this.genre = genre;
        this.numberOfPages = numberOfPages;
        this.publisher = publisher;
        this.isbn = isbn;
        this.stock = stock;
        this.binding = binding;
    }

    public String getBookID() {
        return bookID;
    }

    public void setBookID(String bookID) {
        this.bookID = bookID;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getAuthor() {
        return author;
    }

    public void setAuthor(String author) {
        this.author = author;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public String getGenre() {
        return genre;
    }

    public void setGenre(String genre) {
        this.genre = genre;
    }

    public int getNumberOfPages() {
        return numberOfPages;
    }

    public void setNumberOfPages(int numberOfPages) {
        this.numberOfPages = numberOfPages;
    }

    public String getPublisher() {
        return publisher;
    }

    public void setPublisher(String publisher) {
        this.publisher = publisher;
    }

    public String getIsbn() {
        return isbn;
    }

    public void setIsbn(String isbn) {
        this.isbn = isbn;
    }

    public int getStock() {
        return stock;
    }

    public void setStock(int stock) {
        this.stock = stock;
    }

    public String getBinding() {
        return binding;
    }

    public void setBinding(String binding) {
        this.binding = binding;
    }

    @Override
    public String toString() {
        return "book{" +
                "bookID='" + bookID + '\'' +
                ", title='" + title + '\'' +
                ", author='" + author + '\'' +
                ", description='" + description + '\'' +
                ", price=" + price +
                ", genre='" + genre + '\'' +
                ", numberOfPages=" + numberOfPages +
                ", publisher='" + publisher + '\'' +
                ", isbn='" + isbn + '\'' +
                ", stock=" + stock +
                ", binding='" + binding + '\'' +
                '}';
    }
}
