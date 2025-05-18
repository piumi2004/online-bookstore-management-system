package com.obms.onlinebookstoremanagementsystem.controller.auth.admin;

import com.obms.onlinebookstoremanagementsystem.model.AdminUser;
import com.obms.onlinebookstoremanagementsystem.service.AdminService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet(urlPatterns = {"/auth/admin/profile/update"})
public class AdminProfileController extends HttpServlet {
    private final AdminService adminService = new AdminService();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        AdminUser currentAdmin = (AdminUser) session.getAttribute("adminUser");
        
        if (currentAdmin == null) {
            resp.sendRedirect(req.getContextPath() + "/auth/admin/admin-login.jsp");
            return;
        }

        // Get updated information from form
        String firstName = req.getParameter("firstName");
        String lastName = req.getParameter("lastName");
        String email = req.getParameter("email");
        String phone = req.getParameter("phone");
        String address = req.getParameter("address");

        // Update the admin user object
        currentAdmin.setFirstName(firstName);
        currentAdmin.setLastName(lastName);
        currentAdmin.setEmail(email);
        currentAdmin.setPhoneNumber(phone);
        currentAdmin.setAddress(address);

        try {
            boolean success = adminService.updateAdmin(currentAdmin);
            if (success) {
                // Update session with new admin info
                session.setAttribute("adminUser", currentAdmin);
                resp.sendRedirect(req.getContextPath() + "/auth/admin/admin-profile.jsp?success=Profile updated successfully");
            } else {
                resp.sendRedirect(req.getContextPath() + "/auth/admin/admin-profile.jsp?error=Failed to update profile");
            }
        } catch (Exception e) {
            resp.sendRedirect(req.getContextPath() + "/auth/admin/admin-profile.jsp?error=" + e.getMessage());
        }
    }
}
