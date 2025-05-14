package com.obms.onlinebookstoremanagementsystem.controller.auth.admin;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.obms.onlinebookstoremanagementsystem.model.AdminUser;
import com.obms.onlinebookstoremanagementsystem.service.AdminService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;
import java.util.Optional;

@WebServlet(urlPatterns = {"/auth/admin/list"})
public class AdminListController extends HttpServlet {

    private final AdminService adminService = new AdminService();
    private final ObjectMapper objectMapper = new ObjectMapper();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Remove the switch case and directly send the admin list
        sendAdminListAsJson(req,resp);
}

private void sendAdminListAsJson(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String id = req.getParameter("id");
        try{

        if(id==null){

        List<AdminUser> admins = adminService.getAllAdmins();
        resp.setContentType("application/json");
        resp.setCharacterEncoding("UTF-8");
        resp.getWriter().write(objectMapper.writeValueAsString(admins));
        return;
        } else {
           Optional<AdminUser> adminUserOptional = adminService.findById(id);
           if(adminUserOptional.isPresent()){

            resp.setContentType("application/json");
            resp.setCharacterEncoding("UTF-8");
            resp.getWriter().write(objectMapper.writeValueAsString(adminUserOptional.get()));

           } else {
               resp.setStatus(404);
               resp.getWriter().write("Not Found");

           }
        }
        } catch(Exception e){
            resp.setStatus(500);
            resp.getWriter().write("Internal Server Error");
        }



    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");

        if ("add".equals(action)) {
            addAdmin(req, resp);
        } else if ("update".equals(action)) {
            updateAdmin(req, resp);
        } else if ("delete".equals(action)) {
            deleteAdmin(req, resp);
        } else {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid action");
        }
    }

    private void addAdmin(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        try {
            AdminUser admin = new AdminUser(
                    req.getParameter("userId"),
                    req.getParameter("firstName"),
                    req.getParameter("lastName"),
                    req.getParameter("email"),
                    req.getParameter("password"),
                    req.getParameter("phone"),
                    req.getParameter("address"),
                    req.getParameter("employeeId"),
                    req.getParameter("role")
            );
            boolean success = adminService.registerAdmin(admin);
            if (success) {
                resp.sendRedirect(req.getContextPath() + "/auth/admin/admin-list.jsp");
            } else {
                resp.sendRedirect(req.getContextPath() + "/auth/admin/admin-list.jsp?error=Failed to add admin");
            }
        } catch (Exception e) {
            resp.sendRedirect(req.getContextPath() + "/auth/admin/admin-list.jsp?error=" + e.getMessage());
        }
    }

    private void updateAdmin(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        // Not implemented yet, but can be added similarly
        resp.getWriter().write("{\"status\": \"success\", \"message\": \"Update not yet supported\"}");
    }

    private void deleteAdmin(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String empId = req.getParameter("empId");
        if (empId == null || empId.isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/auth/admin/admin-list.jsp?error=Employee ID is required");
            return;
        }
        try {
            adminService.deleteAdmin(empId);
            resp.sendRedirect(req.getContextPath() + "/auth/admin/admin-list.jsp");
        } catch (Exception e) {
            resp.sendRedirect(req.getContextPath() + "/auth/admin/admin-list.jsp?error=" + e.getMessage());
        }
    }
}



