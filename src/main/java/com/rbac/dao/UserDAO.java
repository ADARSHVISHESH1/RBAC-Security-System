package com.rbac.dao;

import java.sql.*;
import java.util.*;
import com.rbac.model.User;
import com.rbac.util.DBUtil;

public class UserDAO {
    public static List<User> getAllUsers() throws Exception {
        List<User> list = new ArrayList<>();
        String sql = "SELECT id, username, role, status FROM app_users ORDER BY id ASC";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(new User(
                    rs.getInt("id"),
                    rs.getString("username"),
                    rs.getString("role"),
                    rs.getString("status")
                ));
            }
        }
        return list;
    }

    public static void updateRole(int id, String newRole) throws Exception {
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement("UPDATE app_users SET role=? WHERE id=?")) {
            ps.setString(1, newRole);
            ps.setInt(2, id);
            ps.executeUpdate();
        }
    }

    public static void toggleStatus(int id, String currentStatus) throws Exception {
        String nextStatus = "ACTIVE".equals(currentStatus) ? "BLOCKED" : "ACTIVE";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement("UPDATE app_users SET status=? WHERE id=?")) {
            ps.setString(1, nextStatus);
            ps.setInt(2, id);
            ps.executeUpdate();
        }
    }

    public static void deleteUser(int id) throws Exception {
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement("DELETE FROM app_users WHERE id=?")) {
            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }
}