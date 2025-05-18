package com.obms.onlinebookstoremanagementsystem.dao;

import com.fasterxml.jackson.core.type.TypeReference;
import com.obms.onlinebookstoremanagementsystem.model.AdminUser;
import com.obms.onlinebookstoremanagementsystem.util.FileNames;
import com.obms.onlinebookstoremanagementsystem.util.JsonFileActions;
import com.obms.onlinebookstoremanagementsystem.util.PasswordHash;

import java.util.List;

public class AdminDao {

    private final JsonFileActions jsonFileActions=new JsonFileActions(FileNames.generateFilePath(FileNames.ADMIN));

    public List<AdminUser> getAdminUsers() {
        return jsonFileActions.readJsonFile(new TypeReference<List<AdminUser>>() {});
    }

    public boolean writeAdminUser(AdminUser adminUser) {
        return jsonFileActions.writeJsonFile(adminUser);
    }

    public boolean updatePassword(String empId, String newPassword)
    {
        AdminUser selectedAdminuser=null;
        int selectedAdminindex = -1;
        List<AdminUser> adminUsers=getAdminUsers();

        for(int i=0;i<adminUsers.size();i++){
            if(adminUsers.get(i).getAdminID().equals(empId)){
                selectedAdminuser=adminUsers.get(i);
                selectedAdminindex=i;
                break;
            }
        }
        if(selectedAdminindex == -1){
            return false;
        }

        selectedAdminuser.setPassword(PasswordHash.hashPassword(newPassword));
        return jsonFileActions.updateJsonFile(selectedAdminuser,selectedAdminindex);
    }

    public boolean deleteAdminUser(int index)
    {
        return jsonFileActions.deleteJsonFile(index);
    }

    public boolean updateAdmin(AdminUser admin, int index) {
        return jsonFileActions.updateJsonFile(admin, index);
    }

}
