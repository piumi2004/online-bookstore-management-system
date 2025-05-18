package com.obms.onlinebookstoremanagementsystem.controller.auth.admin;

import com.obms.onlinebookstoremanagementsystem.model.AdminUser;
import com.obms.onlinebookstoremanagementsystem.service.AdminService;
import com.obms.onlinebookstoremanagementsystem.util.PasswordHash;
import com.obms.onlinebookstoremanagementsystem.util.UUIDGenerator;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
@WebServlet("/auth/admin/register")
public class SignupController  extends HttpServlet {
    private final AdminService adminService = new AdminService();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
            String firstName=req.getParameter("firstName");
            String lastName=req.getParameter("lastName");
            String email=req.getParameter("email");
            String password=req.getParameter("password");

        if (firstName == null || lastName == null || email == null || password == null ||
                firstName.isEmpty() || lastName.isEmpty() || email.isEmpty() || password.isEmpty()) {
                resp.sendRedirect(req.getContextPath()+"/auth/admin/admin-signup.jsp?error=All fields are required");
            return;
        }
        try{
            AdminUser adminUser = new AdminUser(UUIDGenerator.generate(),firstName,lastName,email, PasswordHash.hashPassword(password),null,null,UUIDGenerator.generateAdminId(),"ADMIN");
            adminService.registerAdmin(adminUser);
            resp.sendRedirect(req.getContextPath()+"/auth/admin/admin-login.jsp");
            return;
        }catch(Exception e){
            resp.sendRedirect(req.getContextPath()+"/auth/admin/admin-signup.jsp?error="+e.getMessage());
        }
    }


}
