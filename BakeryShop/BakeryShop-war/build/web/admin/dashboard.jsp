<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
String adminName = session.getAttribute("fullName") != null
    ? session.getAttribute("fullName").toString() : "Quản trị viên";
%>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Admin Dashboard | Fakenut Bakery</title>
<link rel="stylesheet" href="<%=request.getContextPath()%>/css/admin.css">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
</head>
<body>
<div class="layout">
<aside class="sidebar">
    
<a class="brand" href="<%=request.getContextPath()%>/admin/dashboard.jsp">

           <img class="brand-logo"
         src="<%=request.getContextPath()%>/images/logo.jpg"
         alt="Fakenut Bakery Logo"> 
  

    <span>Fakenut <b>Bakery</b><small>ADMINISTRATION</small></span>
</a>

<p class="nav-caption">MENU CHÍNH</p>
<nav>
<a class="nav-item active" href="<%=request.getContextPath()%>/admin/dashboard.jsp"><i class="fa-solid fa-chart-pie"></i>Tổng quan</a>
<p class="nav-caption">QUẢN LÝ CỬA HÀNG</p>
<a class="nav-item" href="<%=request.getContextPath()%>/admin/users.jsp"><i class="fa-solid fa-users"></i>Người dùng</a>
<a class="nav-item" href="<%=request.getContextPath()%>/admin/categories.jsp"><i class="fa-solid fa-layer-group"></i>Danh mục bánh</a>
<a class="nav-item" href="<%=request.getContextPath()%>/admin/products.jsp"><i class="fa-solid fa-cake-candles"></i>Sản phẩm</a>
<a class="nav-item" href="<%=request.getContextPath()%>/admin/events.jsp"><i class="fa-solid fa-calendar-days"></i>Sự kiện & bánh theo sự kiện</a>
<a class="nav-item" href="<%=request.getContextPath()%>/admin/promotions.jsp"><i class="fa-solid fa-tags"></i>Khuyến mãi</a>
<p class="nav-caption">ĐƠN HÀNG & KHÁCH HÀNG</p>
<a class="nav-item" href="<%=request.getContextPath()%>/admin/orders.jsp"><i class="fa-solid fa-receipt"></i>Đơn hàng</a>
<a class="nav-item" href="<%=request.getContextPath()%>/admin/payments.jsp"><i class="fa-solid fa-credit-card"></i>Thanh toán</a>
<a class="nav-item" href="<%=request.getContextPath()%>/admin/reviews.jsp"><i class="fa-solid fa-star"></i>Đánh giá sản phẩm</a>
<a class="nav-item" href="<%=request.getContextPath()%>/admin/customcakes.jsp"><i class="fa-solid fa-wand-magic-sparkles"></i>Đặt bánh theo yêu cầu</a>
<a class="nav-item" href="<%=request.getContextPath()%>/admin/loyalty.jsp"><i class="fa-solid fa-gift"></i>Điểm & quà đổi thưởng</a>
<p class="nav-caption">KHO & SẢN XUẤT</p>
<a class="nav-item" href="<%=request.getContextPath()%>/admin/ingredients.jsp"><i class="fa-solid fa-carrot"></i>Nguyên liệu</a>
<a class="nav-item" href="<%=request.getContextPath()%>/admin/stock-imports.jsp"><i class="fa-solid fa-boxes-stacked"></i>Nhập kho</a>
<a class="nav-item" href="<%=request.getContextPath()%>/admin/recipes.jsp"><i class="fa-solid fa-book-open"></i>Công thức & giá vốn</a>
<a class="nav-item" href="<%=request.getContextPath()%>/admin/production.jsp"><i class="fa-solid fa-fire-burner"></i>Sản xuất bánh</a>
<p class="nav-caption">NHÂN SỰ & BÁO CÁO</p>
<a class="nav-item" href="<%=request.getContextPath()%>/admin/employees.jsp"><i class="fa-solid fa-user-tie"></i>Nhân viên</a>
<a class="nav-item" href="<%=request.getContextPath()%>/admin/schedule.jsp"><i class="fa-solid fa-calendar-check"></i>Lịch làm & xin nghỉ</a>
<a class="nav-item" href="<%=request.getContextPath()%>/admin/workshops.jsp"><i class="fa-solid fa-people-group"></i>Workshop</a>
<a class="nav-item" href="<%=request.getContextPath()%>/admin/reports.jsp"><i class="fa-solid fa-chart-column"></i>Thống kê & báo cáo</a>
</nav>
<div class="side-bottom">
<div class="store"><i class="fa-solid fa-location-dot"></i><span><b>Fakenut Bakery</b><small>Cần Thơ, Việt Nam</small></span></div>
<a class="logout" href="<%=request.getContextPath()%>/logout">
    <i class="fa-solid fa-arrow-right-from-bracket"></i>
    Đăng xuất
</a>
</div>
</aside>

<main class="main">
<header class="topbar">
<div class="crumb">Fakenut Bakery <i class="fa-solid fa-chevron-right"></i> <b>Tổng quan</b></div>
<div class="profile"><span class="avatar"><i class="fa-solid fa-user"></i></span><span><b><%=adminName%></b><small>Administrator</small></span></div>
</header>

<div class="content">
<section class="welcome">
<div><p class="eyebrow">BAKERY MANAGEMENT SYSTEM</p><h1>Xin chào, <%=adminName%>! <em>✦</em></h1>
<p>Chúc bạn một ngày làm việc hiệu quả. Đây là tình hình tổng quan của cửa hàng.</p></div>
<a class="button" href="<%=request.getContextPath()%>/admin/reports.jsp"><i class="fa-solid fa-chart-line"></i> Xem báo cáo</a>
</section>

<!-- Số liệu đang để trống để chờ kết nối Servlet và SQL Server. -->
<section class="stats">
<article class="stat"><span class="stat-icon pink"><i class="fa-solid fa-wallet"></i></span><p>Doanh thu</p><strong>-- <small>VNĐ</small></strong><small>Theo đơn hàng đã hoàn tất</small></article>
<article class="stat"><span class="stat-icon peach"><i class="fa-solid fa-receipt"></i></span><p>Tổng đơn hàng</p><strong>--</strong><small>Theo dõi trạng thái đơn</small></article>
<article class="stat"><span class="stat-icon green"><i class="fa-solid fa-chart-line"></i></span><p>Lợi nhuận</p><strong>-- <small>VNĐ</small></strong><small>Doanh thu trừ giá vốn</small></article>
<article class="stat"><span class="stat-icon purple"><i class="fa-solid fa-users"></i></span><p>Khách hàng</p><strong>--</strong><small>Tổng tài khoản khách hàng</small></article>
</section>

<section class="middle">
<article class="panel chart-panel">
<div class="panel-title"><div><p class="eyebrow">BUSINESS OVERVIEW</p><h2>Tổng quan hoạt động</h2></div><span class="tag">Chờ kết nối dữ liệu</span></div>
<div class="chart-empty"><i class="fa-solid fa-chart-area"></i><b>Khu vực biểu đồ doanh thu</b><span>Kết nối Orders và OrderDetails để hiển thị doanh thu theo ngày/tháng.</span></div>
<div class="chart-foot"><span>● Doanh thu</span><span>● Lợi nhuận</span><a href="<%=request.getContextPath()%>/admin/reports.jsp">Đến báo cáo <i class="fa-solid fa-arrow-right"></i></a></div>
</article>
<article class="panel quick-panel">
<div class="panel-title"><div><p class="eyebrow">QUICK ACCESS</p><h2>Truy cập nhanh</h2></div></div>
<a class="quick" href="<%=request.getContextPath()%>/admin/products.jsp"><i class="fa-solid fa-cake-candles pink-text"></i><span><b>Quản lý sản phẩm</b><small>Danh sách và thông tin bánh</small></span><i class="fa-solid fa-chevron-right"></i></a>
<a class="quick" href="<%=request.getContextPath()%>/admin/orders.jsp"><i class="fa-solid fa-bag-shopping peach-text"></i><span><b>Quản lý đơn hàng</b><small>Xem và theo dõi đơn mới</small></span><i class="fa-solid fa-chevron-right"></i></a>
<a class="quick" href="<%=request.getContextPath()%>/admin/customcakes.jsp"><i class="fa-solid fa-wand-magic-sparkles purple-text"></i><span><b>Đơn bánh theo yêu cầu</b><small>Kiểm tra yêu cầu và báo giá</small></span><i class="fa-solid fa-chevron-right"></i></a>
<a class="quick" href="<%=request.getContextPath()%>/admin/stock-imports.jsp"><i class="fa-solid fa-boxes-stacked green-text"></i><span><b>Nhập kho nguyên liệu</b><small>Quản lý phiếu nhập kho</small></span><i class="fa-solid fa-chevron-right"></i></a>
</article>
</section>

<section class="panel modules">
<div class="panel-title"><div><p class="eyebrow">MANAGEMENT</p><h2>Danh mục quản lý</h2><p class="sub">Chọn chức năng để đi đến trang quản lý tương ứng.</p></div></div>
<div class="module-grid">
<a href="<%=request.getContextPath()%>/admin/users.jsp"><i class="fa-solid fa-users purple-bg"></i><b>Người dùng</b><small>Khách hàng & nhân viên</small></a>
<a href="<%=request.getContextPath()%>/admin/categories.jsp"><i class="fa-solid fa-layer-group peach-bg"></i><b>Danh mục bánh</b><small>Nhóm và loại bánh</small></a>
<a href="<%=request.getContextPath()%>/admin/products.jsp"><i class="fa-solid fa-cake-candles pink-bg"></i><b>Sản phẩm</b><small>Thông tin và giá bán</small></a>
<a href="<%=request.getContextPath()%>/admin/events.jsp"><i class="fa-solid fa-calendar-days yellow-bg"></i><b>Sự kiện</b><small>Bánh theo dịp lễ</small></a>
<a href="<%=request.getContextPath()%>/admin/promotions.jsp"><i class="fa-solid fa-tags green-bg"></i><b>Khuyến mãi</b><small>Ưu đãi theo sản phẩm</small></a>
<a href="<%=request.getContextPath()%>/admin/orders.jsp"><i class="fa-solid fa-receipt peach-bg"></i><b>Đơn hàng</b><small>Trạng thái và giao hàng</small></a>
<a href="<%=request.getContextPath()%>/admin/payments.jsp"><i class="fa-solid fa-credit-card purple-bg"></i><b>Thanh toán</b><small>Lịch sử thanh toán</small></a>
<a href="<%=request.getContextPath()%>/admin/reviews.jsp"><i class="fa-solid fa-star yellow-bg"></i><b>Đánh giá</b><small>Kiểm duyệt nhận xét</small></a>
<a href="<%=request.getContextPath()%>/admin/ingredients.jsp"><i class="fa-solid fa-carrot green-bg"></i><b>Nguyên liệu</b><small>Số lượng và giá vốn</small></a>
<a href="<%=request.getContextPath()%>/admin/stock-imports.jsp"><i class="fa-solid fa-boxes-stacked peach-bg"></i><b>Nhập kho</b><small>Lịch sử nhập nguyên liệu</small></a>
<a href="<%=request.getContextPath()%>/admin/customcakes.jsp"><i class="fa-solid fa-wand-magic-sparkles pink-bg"></i><b>Đặt bánh riêng</b><small>Yêu cầu và báo giá</small></a>
<a href="<%=request.getContextPath()%>/admin/production.jsp"><i class="fa-solid fa-fire-burner yellow-bg"></i><b>Sản xuất bánh</b><small>Công thức và thành phẩm</small></a>
<a href="<%=request.getContextPath()%>/admin/schedule.jsp"><i class="fa-solid fa-calendar-check purple-bg"></i><b>Lịch nhân viên</b><small>Xếp lịch và duyệt nghỉ</small></a>
<a href="<%=request.getContextPath()%>/admin/loyalty.jsp"><i class="fa-solid fa-gift pink-bg"></i><b>Điểm & đổi thưởng</b><small>Điểm, quà và khấu trừ</small></a>
<a href="<%=request.getContextPath()%>/admin/reports.jsp"><i class="fa-solid fa-chart-column green-bg"></i><b>Báo cáo</b><small>Doanh thu và lợi nhuận</small></a>
<a href="<%=request.getContextPath()%>/admin/workshops.jsp"><i class="fa-solid fa-people-group peach-bg"></i><b>Workshop</b><small>Lịch và đăng ký tham gia</small></a>
</div>
</section>

<footer class="footer"><b>Fakenut Bakery</b><span>Ngọt ngào trong từng khoảnh khắc</span><span><i class="fa-solid fa-location-dot"></i> Cần Thơ, Việt Nam · Địa chỉ cụ thể: cập nhật theo địa chỉ cửa hàng thực tế</span><small>© 2026 Fakenut Bakery. Admin Management System.</small></footer>
</div>
</main>
</div>
</body>
</html>
