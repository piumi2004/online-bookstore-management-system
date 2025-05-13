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

@WebServlet(urlPatterns = {"/auth/admin/remove"})
public class RemoveController extends HttpServlet {
    private final AdminService adminService=new AdminService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        super.doPost(req, resp);
        String empId=req.getParameter("empId");

        if(empId==null||empId.isEmpty()){
            resp.sendRedirect(req.getContextPath()+"/auth/admin/admin-list.jsp?error=All fields are required");
            return;
        }
        try {
            adminService.deleteAdmin(empId);
            resp.sendRedirect(req.getContextPath()+"/auth/admin/admin-list.jsp");
        }catch(Exception e){
            resp.sendRedirect(req.getContextPath()+"/auth/admin/admin-list.jsp?error="+e.getMessage());
        }

    }
}
