package com.obms.onlinebookstoremanagementsystem.model;

import java.util.List;

public class AdminUser extends User {
    private String adminID;
    private String role;
    private String image;

    public AdminUser(){
        super();
    }

    public AdminUser(String userId, String firstName, String lastName, String email, String password, String phoneNumber, String address, String adminID, String role) {
        super(userId, firstName, lastName, email, password, phoneNumber, address);
        this.adminID = adminID;
        this.role = role;
    }

    public String getAdminID() {
        return adminID;
    }

    public void setAdminID(String adminID) {
        this.adminID = adminID;
    }

    public String getRole() {
        return role;
    }

    public void setRole(String role) {
        this.role = role;
    }

    public String getImage() {
        return image;
    }

    public void setImage(String image) {
        this.image = image;
    }

    @Override
    public String toString() {
        return "AdminUser{" +
                "adminID='" + adminID + '\'' +
                ", role='" + role + '\'' +
                ", image='" + image + '\'' +
                '}';
    }
}
