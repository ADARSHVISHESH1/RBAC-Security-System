# Role-Based Access Control (RBAC) & Security Audit System

A full-stack Java web application implementing role-based authentication, URL-level authorization, salted SHA-256 password hashing, administrative user management, and real-time security audit logging.

## Tech Stack
* **Backend:** Java 21, Jakarta Servlets & Filters, JSP, JDBC
* **Server:** Apache Tomcat 10.1
* **Database:** PostgreSQL (`rbac_db`)
* **Frontend:** Bootstrap 5

## Key Features
* **URL-Level Role Enforcement (`RoleFilter`):** Intercepts protected routes (`/admin/*`, `/user/*`), redirects unauthenticated sessions to login, and blocks privilege escalation attempts with a `403 Access Denied` page.
* **Salted SHA-256 Password Hashing (`PasswordUtil`):** Hashes all user credentials via Java's `MessageDigest` before database persistence and login verification.
* **Session & Cache Security:** Invalidates sessions cleanly on logout and injects `Cache-Control: no-cache, no-store, must-revalidate` HTTP headers to prevent browser back-button page exposure.
* **Admin Control Center:** Allows `ADMIN` users to promote/demote roles, suspend (`BLOCKED`) or activate accounts, and delete users dynamically.
* **Security Audit Trail:** Logs every login success, failed login, blocked login attempt, role mutation, logout, and `403` unauthorized access attempt with timestamps and client IP addresses.

## Project Structure
```text
RBAC/
├── src/main/java/com/rbac/
│   ├── controller/   # LoginServlet, RegisterServlet, AdminDashboardServlet, LogoutServlet
│   ├── dao/          # UserDAO, AuditDAO
│   ├── filter/       # RoleFilter (Security & Cache-Control Enforcement)
│   ├── model/        # User, AuditLog
│   └── util/         # DBUtil, PasswordUtil
├── src/main/webapp/
│   ├── admin/        # dashboard.jsp (User Management & Audit Logs)
│   ├── user/         # home.jsp (Standard User Portal)
│   ├── WEB-INF/      # lib/ (PostgreSQL JDBC driver) & web.xml
│   ├── login.jsp
│   ├── register.jsp
│   └── unauthorized.jsp
├── schema.sql
└── README.md