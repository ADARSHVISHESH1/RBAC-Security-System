package com.rbac.filter;

import java.io.IOException;
import com.rbac.dao.AuditDAO;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.*;

@WebFilter(urlPatterns = {"/admin/*", "/user/*"})
public class RoleFilter implements Filter {
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;

        res.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
        res.setHeader("Pragma", "no-cache");
        res.setDateHeader("Expires", 0);

        HttpSession session = req.getSession(false);
        String role = (session != null) ? (String) session.getAttribute("role") : null;
        String user = (session != null) ? (String) session.getAttribute("username") : "ANONYMOUS";
        String uri = req.getRequestURI();

        if (role == null) {
            res.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        if (uri.contains("/admin/") && !"ADMIN".equals(role)) {
            AuditDAO.log(user, "UNAUTHORIZED_403_ATTEMPT -> " + uri, req.getRemoteAddr());
            res.sendRedirect(req.getContextPath() + "/unauthorized.jsp");
            return;
        }

        chain.doFilter(request, response);
    }
}