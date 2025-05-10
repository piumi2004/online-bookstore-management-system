package com.obms.onlinebookstoremanagementsystem.service;

import com.obms.onlinebookstoremanagementsystem.dao.AdminDao;
import com.obms.onlinebookstoremanagementsystem.model.AdminUser;
import com.obms.onlinebookstoremanagementsystem.util.PasswordHash;

import java.util.List;
import java.util.Optional;

public class AdminService {
    private final AdminDao adminDao=new AdminDao();

    public boolean registerAdmin(AdminUser adminUser) throws Exception{
        if(findById(adminUser.getAdminID()).isPresent()){
            throw new Exception("Admin already Exists");
        }
        return adminDao.writeAdminUser(adminUser);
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

    public Optional<AdminUser> authenticateAdmin(String adminID,String password){
        Optional<AdminUser> adminOpt=findById(adminID);
        if(adminOpt.isPresent()){
            AdminUser admin=adminOpt.get();
            if(PasswordHash.checkPassword(password, admin.getPassword()));
            return Optional.of(admin);
        }
        return Optional.empty();
    }

    public boolean updatePassword(String empId,String newPassword){
        return adminDao.updatePassword(empId,newPassword);
    }

}
