<%@ page import="java.util.List, com.rbac.model.User, com.rbac.model.AuditLog" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Control Center</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<nav class="navbar navbar-dark bg-dark px-4">
    <span class="navbar-brand">RBAC Admin Console</span>
    <div class="text-white">
        Logged in as <strong><%= session.getAttribute("username") %></strong>
        <a href="<%= request.getContextPath() %>/user/home.jsp" class="btn btn-sm btn-outline-light ms-3">User View</a>
        <a href="<%= request.getContextPath() %>/logout" class="btn btn-sm btn-danger ms-2">Logout</a>
    </div>
</nav>

<div class="container my-4">
    <div class="card shadow-sm mb-4">
        <div class="card-header bg-white fw-bold">User & Role Management</div>
        <div class="card-body table-responsive">
            <table class="table table-hover align-middle">
                <thead class="table-light">
                    <tr><th>ID</th><th>Username</th><th>Role</th><th>Status</th><th>Assign Role</th><th>Actions</th></tr>
                </thead>
                <tbody>
                <% List<User> users = (List<User>) request.getAttribute("users");
                   if (users != null) {
                       for (User u : users) {
                           boolean isSelf = u.getUsername().equals(session.getAttribute("username")); %>
                    <tr>
                        <td><%= u.getId() %></td>
                        <td><strong><%= u.getUsername() %></strong></td>
                        <td><span class="badge <%= "ADMIN".equals(u.getRole()) ? "bg-danger" : ("MANAGER".equals(u.getRole()) ? "bg-warning text-dark" : "bg-primary") %>"><%= u.getRole() %></span></td>
                        <td><span class="badge <%= "ACTIVE".equals(u.getStatus()) ? "bg-success" : "bg-secondary" %>"><%= u.getStatus() %></span></td>
                        <td>
                            <% if (!isSelf) { %>
                            <form action="<%= request.getContextPath() %>/admin/dashboard" method="post" class="d-flex gap-2">
                                <input type="hidden" name="action" value="changeRole">
                                <input type="hidden" name="userId" value="<%= u.getId() %>">
                                <input type="hidden" name="targetUser" value="<%= u.getUsername() %>">
                                <select name="newRole" class="form-select form-select-sm w-auto">
                                    <option value="USER" <%= "USER".equals(u.getRole()) ? "selected" : "" %>>USER</option>
                                    <option value="MANAGER" <%= "MANAGER".equals(u.getRole()) ? "selected" : "" %>>MANAGER</option>
                                    <option value="ADMIN" <%= "ADMIN".equals(u.getRole()) ? "selected" : "" %>>ADMIN</option>
                                </select>
                                <button type="submit" class="btn btn-sm btn-outline-primary">Save</button>
                            </form>
                            <% } else { %><span class="text-muted small">Current Admin</span><% } %>
                        </td>
                        <td>
                            <% if (!isSelf) { %>
                            <form action="<%= request.getContextPath() %>/admin/dashboard" method="post" class="d-inline">
                                <input type="hidden" name="action" value="toggleStatus">
                                <input type="hidden" name="userId" value="<%= u.getId() %>">
                                <input type="hidden" name="targetUser" value="<%= u.getUsername() %>">
                                <input type="hidden" name="currentStatus" value="<%= u.getStatus() %>">
                                <button type="submit" class="btn btn-sm <%= "ACTIVE".equals(u.getStatus()) ? "btn-warning" : "btn-success" %>">
                                    <%= "ACTIVE".equals(u.getStatus()) ? "Block" : "Activate" %>
                                </button>
                            </form>
                            <form action="<%= request.getContextPath() %>/admin/dashboard" method="post" class="d-inline">
                                <input type="hidden" name="action" value="delete">
                                <input type="hidden" name="userId" value="<%= u.getId() %>">
                                <input type="hidden" name="targetUser" value="<%= u.getUsername() %>">
                                <button type="submit" class="btn btn-sm btn-outline-danger">Delete</button>
                            </form>
                            <% } %>
                        </td>
                    </tr>
                <% } } %>
                </tbody>
            </table>
        </div>
    </div>

    <div class="card shadow-sm">
        <div class="card-header bg-white fw-bold">Security Audit Trail (Latest 15 Events)</div>
        <div class="card-body table-responsive">
            <table class="table table-sm table-striped">
                <thead><tr><th>Time</th><th>User</th><th>Event / Action</th><th>IP Address</th></tr></thead>
                <tbody>
                <% List<AuditLog> logs = (List<AuditLog>) request.getAttribute("logs");
                   if (logs != null) {
                       for (AuditLog log : logs) { %>
                    <tr>
                        <td><%= log.getCreatedAt() %></td>
                        <td><strong><%= log.getUsername() %></strong></td>
                        <td><%= log.getAction() %></td>
                        <td><code><%= log.getIpAddress() %></code></td>
                    </tr>
                <% } } %>
                </tbody>
            </table>
        </div>
    </div>
</div>
</body>
</html>