package com.obms.onlinebookstoremanagementsystem.util;

public class FileNames {
    public static final String ADMIN = "admin.json";
    public static final String BOOKS = "books.json";
    public static final String CUSTOMER = "customer.json";
    public static final String ORDER = "order.json";

    public static String generateFilePath(String fileName) {
        return  System.getProperty("user.home") + "/.obms/" + fileName;
    }
}