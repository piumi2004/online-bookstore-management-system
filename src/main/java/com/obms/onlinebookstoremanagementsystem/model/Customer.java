package com.obms.onlinebookstoremanagementsystem.model;

import java.awt.print.Book;
import java.util.List;

public class Customer extends User {

    private List<Book> wishList;
    private List<Order> orderHistory;

    public Customer(){
        super();
    }

    public Customer(String userId, String firstName, String lastName, String email, String password, String phoneNumber, String address, List<Book> wishList, List<Order> orderHistory) {
        super(userId, firstName, lastName, email, password, phoneNumber, address);
        this.wishList = wishList;
        this.orderHistory = orderHistory;
    }

    public List<Book> getWishList() {
        return wishList;
    }

    public void setWishList(List<Book> wishList) {
        this.wishList = wishList;
    }

    public List<Order> getOrderHistory() {
        return orderHistory;
    }

    public void setOrderHistory(List<Order> orderHistory) {
        this.orderHistory = orderHistory;
    }

    @Override
    public String toString() {
        return "customer{" +
                "wishList=" + wishList +
                ", orderHistory=" + orderHistory +
                '}';
    }
}
