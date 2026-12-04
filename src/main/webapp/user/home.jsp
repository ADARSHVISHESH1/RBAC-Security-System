<!DOCTYPE html>
<html>
<head>
    <title>User Workspace - RBAC</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<nav class="navbar navbar-dark bg-primary px-4">
    <span class="navbar-brand">RBAC User Portal</span>
    <div class="text-white">
        Signed in as <strong><%= session.getAttribute("username") %></strong>
        <span class="badge bg-light text-primary ms-1"><%= session.getAttribute("role") %></span>
        <a href="<%= request.getContextPath() %>/logout" class="btn btn-sm btn-outline-light ms-3">Logout</a>
    </div>
</nav>

<div class="container my-5">
    <div class="row justify-content-center">
        <div class="col-md-7">
            <div class="card shadow-sm">
                <div class="card-body p-4">
                    <h4 class="card-title mb-2">Welcome, <%= session.getAttribute("username") %>!</h4>
                    <p class="text-muted">You are authenticated with standard <strong><%= session.getAttribute("role") %></strong> privileges.</p>
                    <hr>
                    <h6>Access Verification Tests</h6>
                    <p class="small text-secondary">Test role-based URL enforcement via <code>RoleFilter</code>:</p>
                    <div class="d-flex flex-wrap gap-2">
                        <a href="<%= request.getContextPath() %>/manage/reports.jsp" class="btn btn-outline-warning text-dark">
                            Try Manager Reports (/manage/*)
                        </a>
                        <a href="<%= request.getContextPath() %>/admin/dashboard" class="btn btn-outline-danger">
                            Try Admin Console (/admin/*)
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>