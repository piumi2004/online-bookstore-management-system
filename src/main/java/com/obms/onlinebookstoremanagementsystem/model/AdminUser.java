package com.obms.onlinebookstoremanagementsystem.model;

import java.util.List;

public class AdminUser extends User {
    private String adminID;
    private String role;
    private List<String> permissions;

    public AdminUser(){
        super();
    }

    public AdminUser(String userId, String firstName, String lastName, String password, String phoneNumber, String address, String adminID, String role, List<String> permissions) {
        super(userId, firstName, lastName, password, phoneNumber, address);
        this.adminID = adminID;
        this.role = role;
        this.permissions = permissions;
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

    public List<String> getPermissions() {
        return permissions;
    }

    public void setPermissions(List<String> permissions) {
        this.permissions = permissions;
    }

    @Override
    public String toString() {
        return "adminUser{" +
                "adminID='" + adminID + '\'' +
                ", role='" + role + '\'' +
                ", permissions=" + permissions +
                '}';
    }
}
