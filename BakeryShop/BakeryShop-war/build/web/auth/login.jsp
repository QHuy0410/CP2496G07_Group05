
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String ctx = request.getContextPath();

    if (session.getAttribute("role") != null) {
        String role = (String) session.getAttribute("role");

        if ("ADMIN".equalsIgnoreCase(role)) {
            response.sendRedirect(ctx + "/admin/dashboard.jsp");
            return;
        } else if ("STAFF".equalsIgnoreCase(role)) {
            response.sendRedirect(ctx + "/staff/dashboard.jsp");
            return;
        } else if ("CUSTOMER".equalsIgnoreCase(role)) {
            response.sendRedirect(ctx + "/customer/home.jsp");
            return;
        }
    }
%>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Đăng nhập | Fakenut Bakery</title>

    <link rel="stylesheet"
          href="<%=ctx%>/css/auth.css">

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
</head>

<body>

<div class="login-container">

    <div class="login-left">

        <div class="brand">
            <img src="<%=ctx%>/images/logo.jpg" alt="Fakenut Bakery">
            <div>
                <h2>Fakenut <span>Bakery</span></h2>
                <small>SWEET MOMENTS EVERY DAY</small>
            </div>
        </div>

        <div class="welcome">
            <p class="subtitle">WELCOME TO FAKENUT</p>
            <h1>Một chút ngọt ngào<br>cho ngày thêm vui!</h1>
            <p>
                Cùng Fakenut Bakery tạo nên những khoảnh khắc
                thật đáng nhớ qua từng chiếc bánh.
            </p>
        </div>

        <div class="left-footer">
            Made with love ♡ Fakenut Bakery
        </div>

    </div>

    <div class="login-right">

        <div class="login-box">

            <div class="mobile-logo">
                <img src="<%=ctx%>/images/logo.jpg" alt="Logo">
            </div>

            <p class="form-subtitle">WELCOME BACK</p>

            <h1>Đăng nhập</h1>

            <p class="description">
                Chào mừng bạn quay trở lại với Fakenut Bakery.
            </p>

            <% if (request.getAttribute("error") != null) { %>
    <div class="error-message">
        <i class="fa-solid fa-circle-exclamation"></i>
        <%= request.getAttribute("error") %>
    </div>
<% } %>

<% if (request.getAttribute("success") != null) { %>
    <div class="success-message">
        <i class="fa-solid fa-circle-check"></i>
        <%= request.getAttribute("success") %>
    </div>
<% } %>

            <form action="<%=ctx%>/login" method="post">

                <label>Tên đăng nhập</label>

                <div class="input-group">
                    <i class="fa-regular fa-user"></i>

                    <input type="text"
                           name="username"
                           placeholder="Email hoặc username"
                           required>
                </div>

                <label>Mật khẩu</label>

                <div class="input-group">
                    <i class="fa-solid fa-lock"></i>

                    <input type="password"
                           name="password"
                           id="password"
                           placeholder="Nhập mật khẩu"
                           required>

                    <i class="fa-regular fa-eye toggle-password"
                       onclick="togglePassword()"></i>
                </div>

                <div class="forgot">
                    <a href="<%=ctx%>/auth/forgot-password.jsp">
                        Quên mật khẩu?
                    </a>
                </div>

                <button type="submit" class="login-button">
                    ĐĂNG NHẬP
                    <i class="fa-solid fa-arrow-right"></i>
                </button>

            </form>

            <div class="register">
                Bạn chưa có tài khoản?
                <a href="<%=ctx%>/auth/register.jsp">
                    Đăng ký ngay
                </a>
            </div>

            <div class="login-note">
                <i class="fa-solid fa-heart"></i>
                Chúc bạn có trải nghiệm thật ngọt ngào!
            </div>

        </div>

    </div>

</div>

<script>
function togglePassword() {
    var password = document.getElementById("password");

    if (password.type === "password") {
        password.type = "text";
    } else {
        password.type = "password";
    }
}
</script>

</body>
</html>
