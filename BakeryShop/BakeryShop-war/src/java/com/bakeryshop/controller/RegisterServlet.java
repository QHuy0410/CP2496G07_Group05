
package com.bakeryshop.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.text.Normalizer;

import jakarta.annotation.Resource;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import javax.sql.DataSource;

@WebServlet(name = "RegisterServlet", urlPatterns = {"/register"})
public class RegisterServlet extends HttpServlet {

    @Resource(lookup = "jdbc/BakeryShop")
    private DataSource dataSource;

    // Hiển thị thông báo lỗi
    private void showError(
            HttpServletRequest request,
            HttpServletResponse response,
            String message)
            throws ServletException, IOException {

        request.setAttribute("error", message);

        request.getRequestDispatcher("/auth/register.jsp")
                .forward(request, response);
    }

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        response.sendRedirect(
                request.getContextPath() + "/auth/register.jsp"
        );
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        // 1. Nhận dữ liệu từ form
        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");

        // 2. Kiểm tra null
        if (fullName == null || email == null
                || phone == null || password == null
                || confirmPassword == null) {

            showError(request, response,
                    "Vui lòng nhập đầy đủ tất cả thông tin!");
            return;
        }

        // 3. Kiểm tra rỗng hoặc chỉ chứa khoảng trắng
        if (fullName.isEmpty() || fullName.trim().isEmpty()
                || email.isEmpty() || email.trim().isEmpty()
                || phone.isEmpty() || phone.trim().isEmpty()
                || password.isEmpty() || password.trim().isEmpty()
                || confirmPassword.isEmpty()
                || confirmPassword.trim().isEmpty()) {

            showError(request, response,
                    "Tất cả thông tin không được để trống!");
            return;
        }

        // 4. Chuẩn hóa Unicode họ tên tiếng Việt
        fullName = Normalizer.normalize(
                fullName, Normalizer.Form.NFC
        );

        // Chuyển email về chữ thường nhưng KHÔNG xóa khoảng trắng
        email = email.toLowerCase();

        // Không trim phone, email, password để phát hiện dữ liệu sai

        // 5. Kiểm tra họ tên
        // Chỉ chứa chữ cái, giữa các từ có đúng một dấu cách
        if (!fullName.matches("\\p{L}+(?: \\p{L}+)*")) {

            showError(request, response,
                    "Họ tên chỉ được chứa chữ cái và một dấu cách giữa các từ. "
                    + "Không được có số, ký tự đặc biệt, dấu cách đầu hoặc cuối!");
            return;
        }

        if (fullName.length() > 100) {

            showError(request, response,
                    "Họ tên không được vượt quá 100 ký tự!");
            return;
        }

        // 6. Kiểm tra email
        String emailRegex =
                "^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$";

        if (email.length() > 50 || !email.matches(emailRegex)) {

            showError(request, response,
                    "Email không hợp lệ! Vui lòng nhập đúng định dạng email "
                    + "và không vượt quá 50 ký tự!");
            return;
        }

        // 7. Kiểm tra số điện thoại
        // Đúng 10 chữ số, bắt đầu bằng 0
        if (!phone.matches("^0[0-9]{9}$")) {

            showError(request, response,
                    "Số điện thoại phải gồm đúng 10 chữ số và bắt đầu bằng số 0!");
            return;
        }

        // 8. Kiểm tra mật khẩu không có khoảng trắng
        if (password.matches("(?s).*\\s.*")) {

            showError(request, response,
                    "Mật khẩu không được chứa khoảng trắng!");
            return;
        }

        // 9. Kiểm tra mật khẩu tối thiểu 6 ký tự
        if (password.length() < 6) {

            showError(request, response,
                    "Mật khẩu phải có ít nhất 6 ký tự!");
            return;
        }

        // 10. Kiểm tra xác nhận mật khẩu không có khoảng trắng
        if (confirmPassword.matches("(?s).*\\s.*")) {

            showError(request, response,
                    "Xác nhận mật khẩu không được chứa khoảng trắng!");
            return;
        }

        // 11. Kiểm tra hai mật khẩu giống nhau
        if (!password.equals(confirmPassword)) {

            showError(request, response,
                    "Mật khẩu xác nhận không khớp!");
            return;
        }

        // 12. SQL kiểm tra email và username đã tồn tại
        String checkSql =
                "SELECT UserID FROM Users "
                + "WHERE Username = ? OR Email = ?";

        // 13. SQL thêm tài khoản
        String insertUserSql =
                "INSERT INTO Users "
                + "(Username, Password, Email, Role, FullName, Phone, IsActive) "
                + "VALUES (?, ?, ?, 'CUSTOMER', ?, ?, 1)";

        // 14. SQL thêm thông tin khách hàng
        String insertCustomerSql =
                "INSERT INTO Customers "
                + "(UserID, Email, FullName, Phone, Points) "
                + "VALUES (?, ?, ?, ?, 0)";

        try (Connection con = dataSource.getConnection()) {

            con.setAutoCommit(false);

            try {

                // 15. Kiểm tra email đã đăng ký chưa
                try (PreparedStatement ps =
                        con.prepareStatement(checkSql)) {

                    ps.setString(1, email);
                    ps.setString(2, email);

                    try (ResultSet rs = ps.executeQuery()) {

                        if (rs.next()) {

                            con.rollback();

                            showError(request, response,
                                    "Email này đã được đăng ký! "
                                    + "Vui lòng sử dụng email khác.");
                            return;
                        }
                    }
                }

                int userID;

                // 16. Thêm vào bảng Users
                try (PreparedStatement ps =
                        con.prepareStatement(
                                insertUserSql,
                                Statement.RETURN_GENERATED_KEYS)) {

                    ps.setString(1, email);
                    ps.setString(2, password);
                    ps.setString(3, email);
                    ps.setString(4, fullName);
                    ps.setString(5, phone);

                    ps.executeUpdate();

                    // Lấy UserID vừa tạo
                    try (ResultSet keys = ps.getGeneratedKeys()) {

                        if (!keys.next()) {
                            throw new SQLException(
                                    "Không lấy được UserID!");
                        }

                        userID = keys.getInt(1);
                    }
                }

                // 17. Thêm vào bảng Customers
                try (PreparedStatement ps =
                        con.prepareStatement(insertCustomerSql)) {

                    ps.setInt(1, userID);
                    ps.setString(2, email);
                    ps.setString(3, fullName);
                    ps.setString(4, phone);

                    ps.executeUpdate();
                }

                // 18. Hoàn tất transaction
                con.commit();

                // 19. Đăng ký thành công, chuyển sang đăng nhập
                request.setAttribute("success",
                        "Đăng ký tài khoản thành công! "
                        + "Vui lòng đăng nhập.");

                request.getRequestDispatcher("/auth/login.jsp")
                        .forward(request, response);

            } catch (SQLException e) {

                // Nếu có lỗi thì hoàn tác dữ liệu
                con.rollback();

                // SQLState 23: lỗi ràng buộc, ví dụ UNIQUE
                if (e.getSQLState() != null
                        && e.getSQLState().startsWith("23")) {

                    showError(request, response,
                            "Email hoặc tài khoản đã tồn tại!");
                    return;
                }

                throw e;

            } finally {

                con.setAutoCommit(true);
            }

        } catch (SQLException e) {

            throw new ServletException(
                    "Lỗi cơ sở dữ liệu khi đăng ký tài khoản!", e
            );
        }
    }
}
