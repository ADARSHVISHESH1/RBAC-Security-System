package com.rbac.controller;

import java.io.IOException;
import java.sql.*;
import com.rbac.dao.AuditDAO;
import com.rbac.util.DBUtil;
import com.rbac.util.PasswordUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
    	String user = req.getParameter("username");
    	String hashedPass = PasswordUtil.hashPassword(req.getParameter("password"));
        String ip = req.getRemoteAddr();

        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement("SELECT role, status FROM app_users WHERE username=? AND password=?")) {

            ps.setString(1, user);
            ps.setString(2, hashedPass);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                String role = rs.getString("role");
                String status = rs.getString("status");

                if ("BLOCKED".equals(status)) {
                    AuditDAO.log(user, "BLOCKED_LOGIN_ATTEMPT", ip);
                    res.sendRedirect(req.getContextPath() + "/login.jsp?error=blocked");
                    return;
                }

                HttpSession session = req.getSession();
                session.setAttribute("username", user);
                session.setAttribute("role", role);
                AuditDAO.log(user, "LOGIN_SUCCESS (" + role + ")", ip);

                if ("ADMIN".equals(role)) {
                    res.sendRedirect(req.getContextPath() + "/admin/dashboard");
                } else {
                    res.sendRedirect(req.getContextPath() + "/user/home.jsp");
                }
            } else {
                AuditDAO.log(user, "LOGIN_FAILED", ip);
                res.sendRedirect(req.getContextPath() + "/login.jsp?error=1");
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}