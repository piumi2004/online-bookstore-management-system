package com.obms.onlinebookstoremanagementsystem.controller.auth.admin;

import com.obms.onlinebookstoremanagementsystem.model.AdminUser;
import com.obms.onlinebookstoremanagementsystem.service.AdminService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.Optional;

@WebServlet(urlPatterns = {"/auth/admin/login"})
public class LoginController extends HttpServlet {
    private final AdminService adminService=new AdminService();
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String empId=req.getParameter("empId");
        String password=req.getParameter("password");

        if(empId==null||password==null||empId.isEmpty()||password.isEmpty()){
            resp.sendRedirect(req.getContextPath()+"/auth/admin/admin-login.jsp?error=All fie   rrlds are required");
            return;
        }
        try {
           Optional<AdminUser> adminUser = adminService.authenticateAdmin(empId,password);
           if(adminUser.isPresent()){
               // create session with adminuser
               req.getSession().setAttribute("adminUser",adminUser.get());
            resp.sendRedirect(req.getContextPath()+"/auth/admin/admin-profile.jsp");
            return;


           }else {
            resp.sendRedirect(req.getContextPath()+"/auth/admin/admin-login.jsp?error=User Not Found");
               return;
           }
        }catch (Exception e){
            resp.sendRedirect(req.getContextPath()+"/auth/admin/admin-login.jsp?error="+e.getMessage());
        }
    }
}
