<!DOCTYPE html>
<html>
<head>
    <title>RBAC Login</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light d-flex align-items-center vh-100">
<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-4">
            <div class="card shadow-sm">
                <div class="card-body p-4">
                    <h4 class="text-center mb-3">Enterprise RBAC Login</h4>
                    <% String err = request.getParameter("error");
                       if ("1".equals(err)) { %>
                        <div class="alert alert-danger py-2">Invalid username or password.</div>
                    <% } else if ("blocked".equals(err)) { %>
                        <div class="alert alert-warning py-2">Account suspended by Admin.</div>
                    <% } %>
                    <form action="login" method="post">
                        <div class="mb-3">
                            <label class="form-label">Username</label>
                            <input type="text" name="username" class="form-control" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Password</label>
                            <input type="password" name="password" class="form-control" required>
                        </div>
                        <button type="submit" class="btn btn-primary w-100">Sign In</button>
                        <% if ("1".equals(request.getParameter("registered"))) { %>
    <div class="alert alert-success py-2">Account created! Please sign in.</div>
<% } %>
<div class="text-center mt-3">
    <a href="register.jsp" class="small">New user? Create an account</a>
</div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>