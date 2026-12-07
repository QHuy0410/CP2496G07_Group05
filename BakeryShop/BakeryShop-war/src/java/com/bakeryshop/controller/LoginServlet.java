
package com.bakeryshop.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import jakarta.annotation.Resource;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import javax.sql.DataSource;

@WebServlet(name = "LoginServlet", urlPatterns = {"/login"})
public class LoginServlet extends HttpServlet {

    @Resource(lookup = "jdbc/BakeryShop")
    private DataSource dataSource;

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String ctx = request.getContextPath();

        if (username == null || password == null
                || username.trim().isEmpty()
                || password.isEmpty()) {

            request.setAttribute("error",
                    "Vui lòng nhập đầy đủ tài khoản và mật khẩu!");

            request.getRequestDispatcher("/auth/login.jsp")
                    .forward(request, response);
            return;
        }

        String sql =
            "SELECT UserID, Username, Email, Password, Role, "
            + "FullName, Position, IsActive "
            + "FROM Users "
            + "WHERE Username = ? AND Password = ? AND IsActive = 1";

        try (
            Connection con = dataSource.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)
        ) {
            ps.setString(1, username.trim());
            ps.setString(2, password);

            try (ResultSet rs = ps.executeQuery()) {

                if (!rs.next()) {
                    request.setAttribute("error",
                            "Email hoặc mật khẩu không chính xác!");

                    request.getRequestDispatcher("/auth/login.jsp")
                            .forward(request, response);
                    return;
                }

                String role = rs.getString("Role");

                if (role == null
                        || (!"ADMIN".equalsIgnoreCase(role)
                        && !"STAFF".equalsIgnoreCase(role)
                        && !"CUSTOMER".equalsIgnoreCase(role))) {

                    request.setAttribute("error",
                            "Vai trò tài khoản không hợp lệ!");

                    request.getRequestDispatcher("/auth/login.jsp")
                            .forward(request, response);
                    return;
                }

                // Hủy session cũ để tránh giữ thông tin đăng nhập cũ
                HttpSession oldSession = request.getSession(false);

                if (oldSession != null) {
                    oldSession.invalidate();
                }

                HttpSession session = request.getSession(true);

                session.setAttribute("userID", rs.getInt("UserID"));
                session.setAttribute("username", rs.getString("Username"));
                session.setAttribute("email", rs.getString("Email"));
                session.setAttribute("fullName", rs.getString("FullName"));
                session.setAttribute("role", role.toUpperCase());
                session.setAttribute("position", rs.getString("Position"));

                session.setMaxInactiveInterval(30 * 60);

                // Chuyển đến giao diện theo Role
                if ("ADMIN".equalsIgnoreCase(role)) {
                    response.sendRedirect(ctx + "/admin/dashboard.jsp");

                } else if ("STAFF".equalsIgnoreCase(role)) {
                    response.sendRedirect(ctx + "/staff/dashboard.jsp");

                } else {
                    response.sendRedirect(ctx + "/customer/home.jsp");
                }
            }

        } catch (SQLException e) {
            throw new ServletException(
                    "Lỗi truy vấn cơ sở dữ liệu khi đăng nhập!", e);
        }
    }
}
