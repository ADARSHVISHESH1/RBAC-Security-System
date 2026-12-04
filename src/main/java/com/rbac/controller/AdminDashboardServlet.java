package com.rbac.controller;

import java.io.IOException;
import com.rbac.dao.AuditDAO;
import com.rbac.dao.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/admin/dashboard")
public class AdminDashboardServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        try {
            req.setAttribute("users", UserDAO.getAllUsers());
            req.setAttribute("logs", AuditDAO.getRecentLogs());
            req.getRequestDispatcher("/admin/dashboard.jsp").forward(req, res);
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String action = req.getParameter("action");
        int userId = Integer.parseInt(req.getParameter("userId"));
        String targetUser = req.getParameter("targetUser");
        String adminUser = (String) req.getSession().getAttribute("username");
        String ip = req.getRemoteAddr();

        try {
            if ("changeRole".equals(action)) {
                String newRole = req.getParameter("newRole");
                UserDAO.updateRole(userId, newRole);
                AuditDAO.log(adminUser, "CHANGED_ROLE of " + targetUser + " to " + newRole, ip);
            } else if ("toggleStatus".equals(action)) {
                String currentStatus = req.getParameter("currentStatus");
                UserDAO.toggleStatus(userId, currentStatus);
                AuditDAO.log(adminUser, "TOGGLED_STATUS of " + targetUser, ip);
            } else if ("delete".equals(action)) {
                UserDAO.deleteUser(userId);
                AuditDAO.log(adminUser, "DELETED_USER " + targetUser, ip);
            }
            res.sendRedirect(req.getContextPath() + "/admin/dashboard");
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}