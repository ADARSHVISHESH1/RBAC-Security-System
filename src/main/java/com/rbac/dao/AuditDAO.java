package com.rbac.dao;

import java.sql.*;
import java.util.*;
import com.rbac.model.AuditLog;
import com.rbac.util.DBUtil;

public class AuditDAO {
    public static void log(String username, String action, String ip) {
        String sql = "INSERT INTO audit_logs (username, action, ip_address) VALUES (?, ?, ?)";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, username);
            ps.setString(2, action);
            ps.setString(3, ip);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public static List<AuditLog> getRecentLogs() throws Exception {
        List<AuditLog> list = new ArrayList<>();
        String sql = "SELECT id, username, action, ip_address, created_at FROM audit_logs ORDER BY id DESC LIMIT 15";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(new AuditLog(
                    rs.getInt("id"),
                    rs.getString("username"),
                    rs.getString("action"),
                    rs.getString("ip_address"),
                    rs.getTimestamp("created_at")
                ));
            }
        }
        return list;
    }
}