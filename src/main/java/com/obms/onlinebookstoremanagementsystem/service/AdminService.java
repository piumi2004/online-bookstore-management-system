package com.obms.onlinebookstoremanagementsystem.service;

import com.obms.onlinebookstoremanagementsystem.dao.AdminDao;
import com.obms.onlinebookstoremanagementsystem.model.AdminUser;
import com.obms.onlinebookstoremanagementsystem.util.EmailSender;
import com.obms.onlinebookstoremanagementsystem.util.PasswordHash;

import java.util.List;
import java.util.Optional;

public class AdminService {
    private final AdminDao adminDao=new AdminDao();

    public boolean registerAdmin(AdminUser adminUser) throws Exception{
        if(findByEmail(adminUser.getEmail()).isPresent()){
            throw new Exception("Admin already Exists");
        }
        boolean isSucessfullyRegisterd= adminDao.writeAdminUser(adminUser);
        if(isSucessfullyRegisterd){
            EmailSender.sendEmail(adminUser.getEmail(), "Admin ID", adminUser.getAdminID());
            return true;
        }
        return false;
    }

    public Optional<AdminUser> findById(String adminID){
        List<AdminUser> admins=adminDao.getAdminUsers();
        for (AdminUser admin : admins) {
            if (admin.getAdminID().equals(adminID)) {
                return Optional.of(admin);
            }
        }
        return Optional.empty();
    }

    public Optional<AdminUser> findByEmail(String email){
        List<AdminUser> admins=adminDao.getAdminUsers();
        for (AdminUser admin : admins) {
            if (admin.getEmail().equals(email)) {
                return Optional.of(admin);
            }
        }
        return Optional.empty();
    }

    public Optional<AdminUser> authenticateAdmin(String adminID,String password){
        Optional<AdminUser> adminOpt=findById(adminID);
        if(adminOpt.isPresent()){
            AdminUser admin=adminOpt.get();
            if(PasswordHash.checkPassword(password, admin.getPassword())) return Optional.of(admin);
            else return Optional.empty();
        }
        return Optional.empty();
    }

    public boolean deleteAdmin(String adminID) throws Exception {
        List<AdminUser> admins = adminDao.getAdminUsers();
        int index = -1;
        for(int i = 0; i < admins.size(); i++) {
            if(admins.get(i).getAdminID().equals(adminID)) {
                index = i;
                break;
            }
        }
        if(index == -1) {
            throw new Exception("Admin Not Found");
        }
        return adminDao.deleteAdminUser(index);
    }

    public boolean updatePassword(String empId,String newPassword){
        return adminDao.updatePassword(empId,newPassword);
    }

    public boolean updateAdmin(AdminUser admin) throws Exception {
        List<AdminUser> admins = adminDao.getAdminUsers();
        int index = -1;

        for (int i = 0; i < admins.size(); i++) {
            if (admins.get(i).getAdminID().equals(admin.getAdminID())) {
                index = i;
                break;
            }
        }

        if (index == -1) {
            throw new Exception("Admin not found");
        }

        return adminDao.updateAdmin(admin, index);
    }

    public List<AdminUser> getAllAdmins() {
        return adminDao.getAdminUsers(); // Already returns List<AdminUser>
    }




}
