
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String ctx = request.getContextPath();

    // Nếu đã đăng nhập thì chuyển về giao diện theo role
    String role = (String) session.getAttribute("role");

    if (role != null) {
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

    <title>Đăng ký | Fakenut Bakery</title>

    <link rel="stylesheet"
          href="<%=ctx%>/css/auth.css">

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #FFF5F5;
            color: #6B3F45;
        }

        .register-page {
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 30px 15px;
        }

        .register-container {
            width: 100%;
            max-width: 510px;
            padding: 35px 45px;
            background: #FFFFFF;
            border-radius: 20px;
            box-shadow: 0 8px 30px rgba(180, 100, 120, 0.12);
        }

        .register-logo {
            text-align: center;
            margin-bottom: 22px;
        }

        .register-logo img {
            width: 85px;
            height: 85px;
            object-fit: cover;
            border-radius: 50%;
            border: 3px solid #F8DDE5;
        }

        .register-logo h2 {
            color: #6B3F45;
            margin: 10px 0 3px;
            font-family: Georgia, serif;
        }

        .register-logo h2 span {
            color: #D96F8B;
        }

        .register-logo small {
            color: #A58D91;
            font-size: 10px;
            letter-spacing: 2px;
        }

        .register-heading {
            text-align: center;
            margin-bottom: 22px;
        }

        .register-heading .subtitle {
            color: #D96F8B;
            font-size: 12px;
            font-weight: bold;
            letter-spacing: 2px;
        }

        .register-heading h1 {
            color: #6B3F45;
            font-family: Georgia, serif;
            margin: 8px 0;
        }

        .register-heading p {
            color: #A58D91;
            font-size: 13px;
            line-height: 1.6;
        }

        .register-form label {
            display: block;
            color: #6B3F45;
            font-size: 13px;
            font-weight: 600;
            margin: 15px 0 7px;
        }

        .register-input {
            position: relative;
        }

        .register-input input {
            width: 100%;
            padding: 13px 15px 13px 42px;
            border: 1px solid #F0DDE2;
            border-radius: 10px;
            outline: none;
            font-size: 14px;
            color: #6B3F45;
            background: #FFFCFC;
            transition: .2s;
        }

        .register-input input:focus {
            border-color: #D96F8B;
            box-shadow: 0 0 0 3px rgba(217, 111, 139, .1);
        }

        .register-input > i:first-child {
            position: absolute;
            left: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: #D18A9D;
        }

        .register-button {
            width: 100%;
            padding: 14px;
            margin-top: 25px;
            border: none;
            border-radius: 10px;
            background: #D96F8B;
            color: white;
            font-size: 14px;
            font-weight: bold;
            letter-spacing: 1px;
            cursor: pointer;
            transition: .2s;
        }

        .register-button:hover {
            background: #C95778;
            transform: translateY(-2px);
        }

        .register-login {
            text-align: center;
            margin-top: 22px;
            color: #8B777A;
            font-size: 13px;
        }

        .register-login a {
            color: #D96F8B;
            text-decoration: none;
            font-weight: bold;
        }

        .register-login a:hover {
            text-decoration: underline;
        }

        .register-note {
            text-align: center;
            margin-top: 22px;
            color: #B9A5A5;
            font-size: 12px;
        }

        .register-error {
            background: #FFF0F0;
            color: #C74758;
            border: 1px solid #F5D1D5;
            padding: 12px;
            border-radius: 9px;
            font-size: 13px;
            margin-bottom: 15px;
        }

        .register-hint {
            font-size: 11px;
            color: #A58D91;
            margin-top: 5px;
        }

        @media (max-width: 550px) {
            .register-container {
                padding: 28px 22px;
            }
        }
    </style>
</head>

<body>

<div class="register-page">

    <div class="register-container">

        <!-- LOGO -->
        <div class="register-logo">
            <img src="<%=ctx%>/images/logo.jpg"
                 alt="Fakenut Bakery">

            <h2>Fakenut <span>Bakery</span></h2>
            <small>SWEET MOMENTS EVERY DAY</small>
        </div>

        <!-- TIÊU ĐỀ -->
        <div class="register-heading">
            <p class="subtitle">JOIN OUR BAKERY</p>
            <h1>Tạo tài khoản</h1>
            <p>
                Đăng ký để cùng Fakenut lưu giữ
                những khoảnh khắc ngọt ngào!
            </p>
        </div>

        <!-- THÔNG BÁO LỖI -->
        <% if (request.getAttribute("error") != null) { %>
            <div class="register-error">
                <i class="fa-solid fa-circle-exclamation"></i>
                <%= request.getAttribute("error") %>
            </div>
        <% } %>

        <!-- FORM -->
        <form class="register-form"
              id="registerForm"
              action="<%=ctx%>/register"
              method="post"
              accept-charset="UTF-8">

            <label>Họ và tên</label>
            <div class="register-input">
                <i class="fa-regular fa-user"></i>
                <input type="text"
                       name="fullName"
                       id="fullName"
                       placeholder="Nhập họ và tên"
                       maxlength="100"
                       autocomplete="name"
                       required>
            </div>
           

            <label>Email</label>
            <div class="register-input">
                <i class="fa-regular fa-envelope"></i>
                <input type="email"
                       name="email"
                       id="email"
                       placeholder="example@gmail.com"
                       maxlength="100"
                       autocomplete="email"
                       required>
            </div>

            <label>Số điện thoại</label>
            <div class="register-input">
                <i class="fa-solid fa-phone"></i>
                <input type="tel"
                       name="phone"
                       id="phone"
                       placeholder="Nhập số điện thoại"
                       maxlength="10"
                       minlength="10"
                       inputmode="numeric"
                       pattern="0[0-9]{9}"
                       title="Số điện thoại phải có đúng 10 chữ số và bắt đầu bằng số 0"
                       autocomplete="tel"
                       required>
            </div>
            <div class="register-hint">
                Gồm đúng 10 chữ số, bắt đầu bằng số 0.
            </div>

            <label>Mật khẩu</label>
            <div class="register-input">
                <i class="fa-solid fa-lock"></i>
                <input type="password"
                       name="password"
                       id="password"
                       placeholder="Nhập mật khẩu"
                       minlength="6"
                       maxlength="255"
                       autocomplete="new-password"
                       required>
            </div>
            <div class="register-hint">
                Ít nhất 6 ký tự, không chứa khoảng trắng.
            </div>

            <label>Xác nhận mật khẩu</label>
            <div class="register-input">
                <i class="fa-solid fa-lock"></i>
                <input type="password"
                       name="confirmPassword"
                       id="confirmPassword"
                       placeholder="Nhập lại mật khẩu"
                       minlength="6"
                       maxlength="255"
                       autocomplete="new-password"
                       required>
            </div>

            <button type="submit" class="register-button">
                TẠO TÀI KHOẢN
                <i class="fa-solid fa-arrow-right"></i>
            </button>

        </form>

        <div class="register-login">
            Bạn đã có tài khoản?
            <a href="<%=ctx%>/auth/login.jsp">
                Đăng nhập ngay
            </a>
        </div>

        <div class="register-note">
            <i class="fa-solid fa-heart"></i>
            Made with love ♡ Fakenut Bakery
        </div>

    </div>
</div>

<script>
    const form = document.getElementById("registerForm");

    const fullName = document.getElementById("fullName");
    const email = document.getElementById("email");
    const phone = document.getElementById("phone");
    const password = document.getElementById("password");
    const confirmPassword = document.getElementById("confirmPassword");

    // Kiểm tra trước khi gửi form
    form.addEventListener("submit", function(event) {

        const nameValue = fullName.value;
        const emailValue = email.value;
        const phoneValue = phone.value;
        const passwordValue = password.value;
        const confirmValue = confirmPassword.value;

        // Không cho để trống hoặc chỉ chứa khoảng trắng
        if (!nameValue.trim() || !emailValue.trim()
                || !phoneValue.trim() || !passwordValue
                || !confirmValue) {

            alert("Vui lòng nhập đầy đủ tất cả thông tin!");
            event.preventDefault();
            return;
        }

        // Họ tên: chỉ chữ Unicode và một dấu cách giữa các từ
        const nameRegex = /^\p{L}+(?: \p{L}+)*$/u;

        if (!nameRegex.test(nameValue)) {
            alert("Họ tên chỉ được chứa chữ cái và dấu cách giữa các từ. Không có dấu cách đầu hoặc cuối!");
            fullName.focus();
            event.preventDefault();
            return;
        }

        // Email không chứa khoảng trắng
        if (/\s/.test(emailValue)) {
            alert("Email không được chứa khoảng trắng!");
            email.focus();
            event.preventDefault();
            return;
        }

        // Số điện thoại đúng 10 số, bắt đầu bằng 0
        if (!/^0[0-9]{9}$/.test(phoneValue)) {
            alert("Số điện thoại phải có đúng 10 chữ số và bắt đầu bằng số 0!");
            phone.focus();
            event.preventDefault();
            return;
        }

        // Mật khẩu ít nhất 6 ký tự
        if (passwordValue.length < 6) {
            alert("Mật khẩu phải có ít nhất 6 ký tự!");
            password.focus();
            event.preventDefault();
            return;
        }

        // Mật khẩu không được có khoảng trắng
        if (/\s/.test(passwordValue)) {
            alert("Mật khẩu không được chứa khoảng trắng!");
            password.focus();
            event.preventDefault();
            return;
        }

        if (/\s/.test(confirmValue)) {
            alert("Xác nhận mật khẩu không được chứa khoảng trắng!");
            confirmPassword.focus();
            event.preventDefault();
            return;
        }

        // Hai mật khẩu phải giống nhau
        if (passwordValue !== confirmValue) {
            alert("Mật khẩu xác nhận không khớp!");
            confirmPassword.focus();
            event.preventDefault();
            return;
        }
    });

    // Chỉ cho nhập chữ số trong ô số điện thoại
    phone.addEventListener("input", function() {
        this.value = this.value.replace(/[^0-9]/g, "").slice(0, 10);
    });
</script>

</body>
</html>
