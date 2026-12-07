<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String ctx = request.getContextPath();
    String staffName = (String) session.getAttribute("staffName");
    if (staffName == null || staffName.trim().isEmpty()) staffName = "Nhân viên";
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Fakenut Bakery | Nhân viên</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@600;700&display=swap" rel="stylesheet">
    <style>
        :root{--pink:#d96b87;--pink-light:#fbe5eb;--pink-soft:#fff5f5;--brown:#59443d;--muted:#a58d91;--line:#f0e4e2;--cream:#fffaf7;--white:#fff}
        *{box-sizing:border-box}body{margin:0;background:var(--cream);color:var(--brown);font-family:'DM Sans',sans-serif;font-size:14px}
        a{text-decoration:none;color:inherit}.sidebar{position:fixed;inset:0 auto 0 0;width:280px;background:#fff;border-right:1px solid var(--line);padding:22px 17px;overflow-y:auto;z-index:5}
        .brand{display:flex;align-items:center;gap:13px;padding:3px 12px 28px;border-bottom:1px solid var(--line);margin-bottom:20px}.brand img{width:94px;height:94px;object-fit:contain;border-radius:50%}.brand-name{font-family:'Playfair Display',serif;font-size:23px;font-weight:700;line-height:1.25}.brand-name span{display:block;color:var(--pink)}.brand small{display:block;font:700 10px 'DM Sans';letter-spacing:2px;color:var(--muted);margin-top:5px}
        .menu-label{font-size:10px;font-weight:700;letter-spacing:1.5px;color:#b6a29d;margin:20px 12px 9px}.nav-link{display:flex;align-items:center;gap:14px;padding:12px 14px;border-radius:10px;margin:3px 0;color:#705f59;font-weight:600;transition:.2s}.nav-link i{width:18px;text-align:center;color:#b59d91}.nav-link:hover,.nav-link.active{background:var(--pink-light);color:var(--pink)}.nav-link:hover i,.nav-link.active i{color:var(--pink)}
        .main{margin-left:280px;min-height:100vh}.topbar{height:70px;background:#fff;border-bottom:1px solid var(--line);display:flex;align-items:center;justify-content:space-between;padding:0 38px}.crumb{color:var(--muted)}.crumb b{color:var(--brown);margin-left:12px}.user{display:flex;align-items:center;gap:12px;font-weight:700}.avatar{width:40px;height:40px;border-radius:50%;background:var(--pink-light);display:grid;place-items:center;color:var(--pink);font-size:17px}.user small{display:block;color:var(--muted);font-weight:400;margin-top:3px}
        .content{padding:34px 38px 50px;max-width:1700px;margin:auto}.welcome{display:flex;align-items:center;justify-content:space-between;gap:20px;margin-bottom:25px}.eyebrow{font-size:10px;letter-spacing:2px;font-weight:700;color:var(--pink)}h1,h2,h3{font-family:'Playfair Display',serif}h1{font-size:34px;margin:8px 0 5px}.sub{color:var(--muted);margin:0}.date-pill{background:#fff;border:1px solid var(--line);padding:11px 16px;border-radius:10px;color:var(--muted)}
        .stats{display:grid;grid-template-columns:repeat(4,minmax(0,1fr));gap:16px;margin:25px 0 20px}.stat,.panel,.task-card{background:#fff;border:1px solid var(--line);border-radius:15px}.stat{padding:20px}.stat-icon{width:42px;height:42px;border-radius:12px;background:var(--pink-light);display:grid;place-items:center;color:var(--pink);font-size:17px;margin-bottom:15px}.stat:nth-child(2) .stat-icon{background:#f8eee2;color:#bd956b}.stat:nth-child(3) .stat-icon{background:#eaf2ec;color:#72947d}.stat:nth-child(4) .stat-icon{background:#f0eafa;color:#9276b1}.stat-label{color:var(--muted)}.stat-value{font:700 25px 'Playfair Display';margin:7px 0}.stat-note{font-size:11px;color:#b5a5a0}
        .columns{display:grid;grid-template-columns:1.25fr 1fr;gap:18px}.panel{padding:21px}.panel-head{display:flex;justify-content:space-between;align-items:center;margin-bottom:18px}.panel-head h2{font-size:21px;margin:5px 0}.tiny-tag{font-size:11px;color:#b49a83;background:#fbf5eb;padding:7px 10px;border-radius:20px}.empty-chart{height:190px;border:1px dashed #e8d2d4;border-radius:12px;background:linear-gradient(135deg,#fffaf8,#fff3f5);display:flex;align-items:center;justify-content:center;text-align:center;color:var(--muted);padding:20px}.empty-chart i{font-size:26px;color:var(--pink);display:block;margin-bottom:12px}.empty-chart b{display:block;color:var(--brown);margin-bottom:7px}.quick-list{display:grid;gap:0}.quick-link{display:flex;align-items:center;gap:13px;padding:13px 4px;border-bottom:1px solid #f3eeee}.quick-link:last-child{border:0}.quick-icon{width:35px;height:35px;border-radius:10px;background:var(--pink-light);display:grid;place-items:center;color:var(--pink)}.quick-text{flex:1}.quick-text b{display:block;font-size:13px}.quick-text small{color:var(--muted);font-size:11px}.quick-link>i{color:#b8aaa5}
        .section-title{margin:24px 0 14px}.section-title .eyebrow{margin-bottom:5px}.section-title h2{font-size:22px;margin:0}.task-grid{display:grid;grid-template-columns:repeat(3,minmax(0,1fr));gap:14px}.task-card{padding:17px;display:flex;align-items:center;gap:13px;transition:.2s}.task-card:hover{border-color:#e6a8b8;transform:translateY(-2px);box-shadow:0 8px 22px #6b42420d}.task-icon{width:42px;height:42px;flex-shrink:0;border-radius:12px;background:var(--pink-light);display:grid;place-items:center;color:var(--pink);font-size:16px}.task-card b{display:block;font-size:13px}.task-card small{display:block;color:var(--muted);font-size:11px;margin-top:4px}.task-card>i{margin-left:auto;color:#b7aaa5}
        @media(max-width:1100px){.sidebar{width:235px}.main{margin-left:235px}.stats{grid-template-columns:repeat(2,1fr)}.task-grid{grid-template-columns:repeat(2,1fr)}.content{padding:28px 24px}.topbar{padding:0 24px}}
        @media(max-width:760px){.sidebar{position:relative;width:100%;height:auto;max-height:310px}.brand{padding-bottom:15px}.brand img{width:65px;height:65px}.main{margin-left:0}.columns{grid-template-columns:1fr}.task-grid{grid-template-columns:1fr}.welcome{align-items:flex-start;flex-direction:column}.topbar{height:60px}.content{padding:24px 16px}h1{font-size:27px}}
    </style>
</head>
<body>
<aside class="sidebar">
    <a class="brand" href="<%=ctx%>/staff/dashboard.jsp">
        <img src="<%=ctx%>/images/logo.jpg" alt="Fakenut Bakery">
        <div><div class="brand-name">Fakenut <span>Bakery</span></div><small>STAFF WORKSPACE</small></div>
    </a>
    <div class="menu-label">MENU NHÂN VIÊN</div>
    <a class="nav-link active" href="<%=ctx%>/staff/dashboard.jsp"><i class="fa-solid fa-chart-pie"></i>Tổng quan</a>
    <div class="menu-label">BÁN HÀNG & KHÁCH HÀNG</div>
    <a class="nav-link" href="<%=ctx%>/staff/orders.jsp"><i class="fa-solid fa-receipt"></i>Quản lý đơn hàng</a>
    <a class="nav-link" href="<%=ctx%>/staff/promotions.jsp"><i class="fa-solid fa-tags"></i>Khuyến mãi & quà tặng</a>
    <a class="nav-link" href="<%=ctx%>/staff/custom-cake.jsp"><i class="fa-solid fa-wand-magic-sparkles"></i>Đặt bánh theo yêu cầu</a>
    <a class="nav-link" href="<%=ctx%>/staff/chat.jsp"><i class="fa-solid fa-headset"></i>Hỗ trợ khách hàng</a>
    <div class="menu-label">HOẠT ĐỘNG CỬA HÀNG</div>
    <a class="nav-link" href="<%=ctx%>/staff/workshops.jsp"><i class="fa-solid fa-chalkboard-user"></i>Quản lý Workshop</a>
    <a class="nav-link" href="<%=ctx%>/staff/work-schedule.jsp"><i class="fa-solid fa-calendar-days"></i>Lịch làm việc</a>
    <a class="nav-link" href="<%=ctx%>/staff/leave-request.jsp"><i class="fa-solid fa-calendar-xmark"></i>Xin nghỉ phép</a>
    <div class="menu-label">KHO & SẢN XUẤT</div>
    <a class="nav-link" href="<%=ctx%>/staff/ingredients.jsp"><i class="fa-solid fa-carrot"></i>Nguyên liệu</a>
    <a class="nav-link" href="<%=ctx%>/staff/stock-receipts.jsp"><i class="fa-solid fa-boxes-stacked"></i>Nhập kho</a>
<!--    <a class="nav-link" href="<%=ctx%>/staff/stocktaking.jsp"><i class="fa-solid fa-clipboard-check"></i>Kiểm kê kho</a>-->
    <a class="nav-link" href="<%=ctx%>/staff/recipes.jsp"><i class="fa-solid fa-book-open"></i>Công thức bánh & giá vốn</a>
    <a class="nav-link" href="<%=ctx%>/staff/production.jsp"><i class="fa-solid fa-cake-candles"></i>Kế hoạch sản xuất</a>
    <div class="menu-label">THỐNG KÊ</div>
    <a class="nav-link" href="<%=ctx%>/staff/reports.jsp"><i class="fa-solid fa-chart-line"></i>Báo cáo</a>
    <div class="menu-label">TÀI KHOẢN</div>
    <a class="nav-link" href="<%=ctx%>/staff/profile.jsp"><i class="fa-solid fa-user"></i>Thông tin cá nhân</a>
  <a class="nav-link" href="<%=ctx%>/logout">
    <i class="fa-solid fa-right-from-bracket"></i>
    Đăng xuất
</a>
</aside>
<main class="main">
    <header class="topbar"><div class="crumb">Fakenut Bakery <span style="color:#d96b87;margin:0 9px">›</span><b>Tổng quan nhân viên</b></div><div class="user"><div class="avatar"><i class="fa-solid fa-user"></i></div><div><%=staffName%><small>Nhân viên</small></div></div></header>
    <div class="content">
        <section class="welcome"><div><div class="eyebrow">BAKERY STAFF WORKSPACE</div><h1>Xin chào, <%=staffName%>! <span style="color:#e28aa0">✦</span></h1><p class="sub">Chúc bạn một ngày làm việc thật hiệu quả tại Fakenut Bakery.</p></div><div class="date-pill"><i class="fa-regular fa-calendar"></i> Khu vực làm việc</div></section>
        <section class="stats">
            <div class="stat"><div class="stat-icon"><i class="fa-solid fa-receipt"></i></div><div class="stat-label">Đơn hàng cần xử lý</div><div class="stat-value">--</div><div class="stat-note">Theo dõi và xác nhận đơn mới</div></div>
            <div class="stat"><div class="stat-icon"><i class="fa-solid fa-wand-magic-sparkles"></i></div><div class="stat-label">Đơn bánh theo yêu cầu</div><div class="stat-value">--</div><div class="stat-note">Tiếp nhận và cập nhật tiến độ</div></div>
            <div class="stat"><div class="stat-icon"><i class="fa-solid fa-comments"></i></div><div class="stat-label">Yêu cầu hỗ trợ</div><div class="stat-value">--</div><div class="stat-note">Phản hồi khách hàng</div></div>
            <div class="stat"><div class="stat-icon"><i class="fa-solid fa-boxes-stacked"></i></div><div class="stat-label">Nguyên liệu cần chú ý</div><div class="stat-value">--</div><div class="stat-note">Theo dõi số lượng tồn kho</div></div>
        </section>
        <section class="columns">
            <div class="panel"><div class="panel-head"><div><div class="eyebrow">WORK OVERVIEW</div><h2>Tổng quan công việc</h2></div><span class="tiny-tag">Chờ kết nối dữ liệu</span></div><div class="empty-chart"><div><i class="fa-solid fa-chart-column"></i><b>Khu vực thống kê công việc</b>Kết nối Orders, CustomCakeRequests, ChatMessages và Ingredients để hiển thị số liệu.</div></div></div>
            <div class="panel"><div class="panel-head"><div><div class="eyebrow">QUICK ACCESS</div><h2>Truy cập nhanh</h2></div></div><div class="quick-list">
                <a class="quick-link" href="<%=ctx%>/staff/orders.jsp"><span class="quick-icon"><i class="fa-solid fa-receipt"></i></span><span class="quick-text"><b>Xử lý đơn hàng</b><small>Xem, xác nhận và cập nhật giao hàng</small></span><i class="fa-solid fa-chevron-right"></i></a>
                <a class="quick-link" href="<%=ctx%>/staff/custom-cake.jsp"><span class="quick-icon"><i class="fa-solid fa-wand-magic-sparkles"></i></span><span class="quick-text"><b>Đơn bánh theo yêu cầu</b><small>Báo giá và theo dõi tiến độ làm bánh</small></span><i class="fa-solid fa-chevron-right"></i></a>
                <a class="quick-link" href="<%=ctx%>/staff/chat.jsp"><span class="quick-icon"><i class="fa-solid fa-headset"></i></span><span class="quick-text"><b>Hỗ trợ khách hàng</b><small>Tiếp nhận tin nhắn tư vấn</small></span><i class="fa-solid fa-chevron-right"></i></a>
<!--                <a class="quick-link" href="<%=ctx%>/staff/stocktaking.jsp"><span class="quick-icon"><i class="fa-solid fa-clipboard-check"></i></span><span class="quick-text"><b>Kiểm kê nguyên liệu</b><small>Ghi nhận và đối chiếu tồn kho</small></span><i class="fa-solid fa-chevron-right"></i></a>-->
            </div></div>
        </section>
        <section><div class="section-title"><div class="eyebrow">STAFF FUNCTIONS</div><h2>Danh mục công việc</h2></div><div class="task-grid">
            <a class="task-card" href="<%=ctx%>/staff/orders.jsp"><span class="task-icon"><i class="fa-solid fa-cart-shopping"></i></span><span><b>Quản lý đơn hàng</b><small>Xác nhận, chuẩn bị và giao đơn</small></span><i class="fa-solid fa-chevron-right"></i></a>
            <a class="task-card" href="<%=ctx%>/staff/promotions.jsp"><span class="task-icon"><i class="fa-solid fa-tags"></i></span><span><b>Khuyến mãi & quà tặng</b><small>Chương trình ưu đãi sản phẩm</small></span><i class="fa-solid fa-chevron-right"></i></a>
            <a class="task-card" href="<%=ctx%>/staff/custom-cake.jsp"><span class="task-icon"><i class="fa-solid fa-cake-candles"></i></span><span><b>Đặt bánh theo yêu cầu</b><small>Tiếp nhận và xử lý yêu cầu riêng</small></span><i class="fa-solid fa-chevron-right"></i></a>
            <a class="task-card" href="<%=ctx%>/staff/workshops.jsp"><span class="task-icon"><i class="fa-solid fa-chalkboard-user"></i></span><span><b>Quản lý Workshop</b><small>Lịch tổ chức và đăng ký tham gia</small></span><i class="fa-solid fa-chevron-right"></i></a>
            <a class="task-card" href="<%=ctx%>/staff/work-schedule.jsp"><span class="task-icon"><i class="fa-solid fa-calendar-days"></i></span><span><b>Lịch làm việc</b><small>Theo dõi ca làm được phân công</small></span><i class="fa-solid fa-chevron-right"></i></a>
            <a class="task-card" href="<%=ctx%>/staff/leave-request.jsp"><span class="task-icon"><i class="fa-solid fa-calendar-minus"></i></span><span><b>Xin nghỉ phép</b><small>Gửi yêu cầu nghỉ đến quản lý</small></span><i class="fa-solid fa-chevron-right"></i></a>
            <a class="task-card" href="<%=ctx%>/staff/ingredients.jsp"><span class="task-icon"><i class="fa-solid fa-carrot"></i></span><span><b>Nguyên liệu & nhập kho</b><small>Theo dõi tồn và phiếu nhập</small></span><i class="fa-solid fa-chevron-right"></i></a>
<!--            <a class="task-card" href="<%=ctx%>/staff/stocktaking.jsp"><span class="task-icon"><i class="fa-solid fa-clipboard-check"></i></span><span><b>Kiểm kê kho</b><small>Ghi nhận và đối chiếu số lượng</small></span><i class="fa-solid fa-chevron-right"></i></a>-->
            <a class="task-card" href="<%=ctx%>/staff/chat.jsp"><span class="task-icon"><i class="fa-solid fa-comments"></i></span><span><b>Hỗ trợ khách hàng</b><small>Tư vấn bánh và phản hồi tin nhắn</small></span><i class="fa-solid fa-chevron-right"></i></a>
            <a class="task-card" href="<%=ctx%>/staff/recipes.jsp"><span class="task-icon"><i class="fa-solid fa-book-open"></i></span><span><b>Công thức & giá vốn</b><small>Định lượng nguyên liệu từng bánh</small></span><i class="fa-solid fa-chevron-right"></i></a>
            <a class="task-card" href="<%=ctx%>/staff/production.jsp"><span class="task-icon"><i class="fa-solid fa-industry"></i></span><span><b>Kế hoạch sản xuất</b><small>Theo dõi kế hoạch làm bánh</small></span><i class="fa-solid fa-chevron-right"></i></a>
            <a class="task-card" href="<%=ctx%>/staff/reports.jsp"><span class="task-icon"><i class="fa-solid fa-chart-line"></i></span><span><b>Báo cáo</b><small>Doanh thu và hiệu quả kinh doanh</small></span><i class="fa-solid fa-chevron-right"></i></a>
        </div></section>
    </div>
</main>
</body>
</html>
