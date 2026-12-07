
package com.bakeryshop.controller;

import java.io.IOException;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.FilterConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebFilter(filterName = "AuthFilter", urlPatterns = {
    "/admin/*",
    "/staff/*",
    "/customer/*"
})
public class AuthFilter implements Filter {

    @Override
    public void init(FilterConfig config)
            throws ServletException {
    }

    @Override
    public void doFilter(
            ServletRequest request,
            ServletResponse response,
            FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;

        String ctx = req.getContextPath();
        String path = req.getServletPath();

        // Các trang CUSTOMER được phép truy cập công khai
        if (path.equals("/customer/home.jsp")
                || path.equals("/customer/products.jsp")
                || path.equals("/customer/product-detail.jsp")
                || path.equals("/customer/workshops.jsp")) {

            chain.doFilter(request, response);
            return;
        }

        HttpSession session = req.getSession(false);

        String role = null;

        if (session != null) {
            role = (String) session.getAttribute("role");
        }

        // Chưa đăng nhập
        if (role == null) {
            res.sendRedirect(ctx + "/auth/login.jsp");
            return;
        }

        // Kiểm tra quyền ADMIN
        if (path.startsWith("/admin/")
                && !"ADMIN".equalsIgnoreCase(role)) {

            redirectByRole(role, ctx, res);
            return;
        }

        // Kiểm tra quyền STAFF
        if (path.startsWith("/staff/")
                && !"STAFF".equalsIgnoreCase(role)) {

            redirectByRole(role, ctx, res);
            return;
        }

        // Kiểm tra quyền CUSTOMER
        if (path.startsWith("/customer/")
                && !"CUSTOMER".equalsIgnoreCase(role)) {

            redirectByRole(role, ctx, res);
            return;
        }

        chain.doFilter(request, response);
    }

    private void redirectByRole(
            String role,
            String ctx,
            HttpServletResponse res)
            throws IOException {

        if ("ADMIN".equalsIgnoreCase(role)) {
            res.sendRedirect(ctx + "/admin/dashboard.jsp");

        } else if ("STAFF".equalsIgnoreCase(role)) {
            res.sendRedirect(ctx + "/staff/dashboard.jsp");

        } else if ("CUSTOMER".equalsIgnoreCase(role)) {
            res.sendRedirect(ctx + "/customer/home.jsp");

        } else {
            res.sendRedirect(ctx + "/auth/login.jsp");
        }
    }

    @Override
    public void destroy() {
    }
}
