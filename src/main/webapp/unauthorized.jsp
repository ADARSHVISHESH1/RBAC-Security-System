<!DOCTYPE html>
<html>
<head>
    <title>403 Access Denied</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light d-flex align-items-center vh-100">
<div class="container text-center">
    <div class="card shadow-sm mx-auto p-4" style="max-width: 450px;">
        <h1 class="display-4 text-danger fw-bold">403</h1>
        <h5 class="mb-2">Access Denied</h5>
        <p class="text-muted small">Your current role (<strong><%= session.getAttribute("role") %></strong>) does not have permission to access this resource. This attempt has been logged.</p>
        <div class="d-flex justify-content-center gap-2 mt-3">
            <a href="<%= request.getContextPath() %>/user/home.jsp" class="btn btn-secondary btn-sm">Back to Home</a>
            <a href="<%= request.getContextPath() %>/logout" class="btn btn-primary btn-sm">Switch Account</a>
        </div>
    </div>
</div>
</body>
</html>