package com.rbac.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import com.rbac.dao.AuditDAO;
import com.rbac.util.DBUtil;
import com.rbac.util.PasswordUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String user = req.getParameter("username").trim();
        String pass = req.getParameter("password");
        String hashedPass = PasswordUtil.hashPassword(pass);
        String ip = req.getRemoteAddr();

        String sql = "INSERT INTO app_users (username, password, role, status) VALUES (?, ?, 'USER', 'ACTIVE')";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, user);
            ps.setString(2, hashedPass);
            ps.executeUpdate();

            AuditDAO.log(user, "USER_REGISTERED", ip);
            res.sendRedirect(req.getContextPath() + "/login.jsp?registered=1");
        } catch (SQLException e) {
            if ("23505".equals(e.getSQLState())) {
                res.sendRedirect(req.getContextPath() + "/register.jsp?error=exists");
            } else {
                throw new ServletException(e);
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}