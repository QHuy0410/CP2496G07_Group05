<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:set var="ctx" value="${pageContext.request.contextPath}" />

<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Fakenut Bakery | Tiệm bánh ngọt</title>

        <link rel="stylesheet" href="${ctx}/css/customer-home.css">

        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@500;600;700&display=swap" rel="stylesheet">

        <link rel="stylesheet"
              href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    </head>

    <body>

        <!-- TOP ANNOUNCEMENT -->
        <div class="announcement">
            <span>♡</span> Fakenut Bakery - Ngọt ngào trong từng khoảnh khắc
            <span>♡</span>
        </div>

        <!-- HEADER -->
        <header class="header">
            <div class="header-inner">

                <a href="${ctx}/customer/home.jsp" class="logo">
                    <div class="logo-icon">
                        <img src="${ctx}/images/logo.jpg" alt="Fakenut Bakery Logo">
                    </div>
                    <div class="logo-text">
                        <strong>Fakenut <span>Bakery</span></strong>
                        <small>BAKED WITH LOVE</small>
                    </div>
                </a>

                <nav class="navbar">
                    <a href="${ctx}/customer/home.jsp" class="active">Trang chủ</a>
                    <a href="${ctx}/customer/products.jsp">Sản phẩm</a>
                    <a href="${ctx}/customer/products.jsp#events">Bánh theo sự kiện</a>
                    <a href="${ctx}/customer/workshops.jsp">Workshop</a>
                    <a href="${ctx}/customer/custom-cake.jsp">Đặt bánh riêng</a>
                </nav>

               
<div class="header-actions">

    <c:choose>

        <%-- ĐÃ ĐĂNG NHẬP VỚI TÀI KHOẢN CUSTOMER --%>
        <c:when test="${sessionScope.role eq 'CUSTOMER'}">

            <a href="${ctx}/customer/my-orders.jsp" title="Đơn hàng">
                <i class="fa-solid fa-receipt"></i>
            </a>

            <a href="${ctx}/customer/loyalty.jsp" title="Điểm thưởng">
                <i class="fa-solid fa-gift"></i>
            </a>

            <a href="${ctx}/customer/cart.jsp" class="cart-icon" title="Giỏ hàng">
                <i class="fa-solid fa-bag-shopping"></i>
                <span class="cart-count">
                    <c:out value="${cartCount != null ? cartCount : 0}"/>
                </span>
            </a>

            <a href="${ctx}/customer/profile.jsp" class="account-btn">
                <i class="fa-regular fa-user"></i>
                Tài khoản
            </a>

            <a href="${ctx}/logout" class="logout-btn">
                <i class="fa-solid fa-right-from-bracket"></i>
                Đăng xuất
            </a>

        </c:when>

        <%-- CHƯA ĐĂNG NHẬP --%>
        <c:otherwise>

            <a href="${ctx}/auth/login.jsp" class="account-btn">
                <i class="fa-regular fa-user"></i>
                Đăng nhập
            </a>

        </c:otherwise>

    </c:choose>

</div>


            </div>
        </header>

        <main>

            <!-- HERO BANNER -->
            <section class="hero">
                <div class="hero-content">

                    <div class="hero-label">
                        <i class="fa-solid fa-heart"></i>
                        SWEET MOMENTS, SWEET CAKES
                    </div>

                    <h1>
                        Một chút ngọt ngào<br>
                        cho ngày thêm <span>đáng yêu!</span>
                    </h1>

                    <p>
                        Những chiếc bánh được làm bằng cả sự tận tâm,
                        mang đến hương vị ngọt ngào trong từng khoảnh khắc của bạn.
                    </p>

                    <div class="hero-buttons">
                        <a href="${ctx}/customer/products.jsp" class="btn-primary">
                            Khám phá bánh <i class="fa-solid fa-arrow-right"></i>
                        </a>

                        <a href="${ctx}/customer/custom-cake.jsp" class="btn-outline">
                            Đặt bánh theo yêu cầu
                        </a>
                    </div>

                    <div class="hero-note">
                        <i class="fa-solid fa-heart"></i>
                        Freshly baked with love every day
                    </div>
                </div>

                <div class="hero-image">
                    <img src="${ctx}/images/hero-cake.jpg"
                         alt="Bánh kem Fakenut Bakery">

                    <div class="hero-floating">
                        <i class="fa-solid fa-heart"></i>
                        <div>
                            <strong>Made with love</strong>
                            <small>Fresh & Delicious</small>
                        </div>
                    </div>
                </div>

                <div class="hero-decoration decoration-one">♡</div>
                <div class="hero-decoration decoration-two">✿</div>
            </section>

            <!-- BENEFITS -->
            <section class="benefits">
                <div class="benefit-item">
                    <div class="benefit-icon"><i class="fa-solid fa-cake-candles"></i></div>
                    <div>
                        <strong>Bánh tươi mỗi ngày</strong>
                        <small>Chất lượng và thơm ngon</small>
                    </div>
                </div>

                <div class="benefit-item">
                    <div class="benefit-icon"><i class="fa-solid fa-heart"></i></div>
                    <div>
                        <strong>Làm bánh bằng tâm huyết</strong>
                        <small>Chăm chút từng chi tiết</small>
                    </div>
                </div>

                <div class="benefit-item">
                    <div class="benefit-icon"><i class="fa-solid fa-truck-fast"></i></div>
                    <div>
                        <strong>Giao hàng tận nơi</strong>
                        <small>Tiện lợi và nhanh chóng</small>
                    </div>
                </div>

                <div class="benefit-item">
                    <div class="benefit-icon"><i class="fa-solid fa-gift"></i></div>
                    <div>
                        <strong>Tích điểm đổi quà</strong>
                        <small>Ưu đãi dành cho thành viên</small>
                    </div>
                </div>
            </section>

            <!-- CATEGORY -->
            <section class="section category-section">
                <div class="section-heading">
                    <div>
                        <span class="section-subtitle">EXPLORE OUR COLLECTION</span>
                        <h2>Khám phá <span>danh mục bánh</span></h2>
                        <p>Lựa chọn chiếc bánh phù hợp với sở thích của bạn.</p>
                    </div>

                    <a href="${ctx}/customer/products.jsp" class="view-all">
                        Xem tất cả <i class="fa-solid fa-arrow-right"></i>
                    </a>
                </div>

                <div class="category-grid">

                    <c:forEach var="category" items="${categories}">
                        <a class="category-card"
                           href="${ctx}/customer/products.jsp?categoryId=${category.categoryID}">

                            <div class="category-image">
                                <img src="${ctx}/productimages/${category.image}"
                                     alt="${category.categoryName}">
                            </div>

                            <h3><c:out value="${category.categoryName}"/></h3>
                            <span>Khám phá ngay <i class="fa-solid fa-arrow-right"></i></span>
                        </a>
                    </c:forEach>

                    <c:if test="${empty categories}">
                        <div class="empty-message">
                            Danh mục bánh sẽ được cập nhật sớm.
                        </div>
                    </c:if>

                </div>
            </section>

            <!-- BEST SELLER -->
            <section class="section bestseller-section">
                <div class="section-heading">
                    <div>
                        <span class="section-subtitle">CUSTOMER FAVORITES</span>
                        <h2>Những chiếc bánh <span>được yêu thích</span></h2>
                        <p>Những hương vị được khách hàng Fakenut lựa chọn nhiều nhất.</p>
                    </div>

                    <a href="${ctx}/customer/products.jsp?sort=popular" class="view-all">
                        Xem tất cả <i class="fa-solid fa-arrow-right"></i>
                    </a>
                </div>

                <div class="product-grid">

                    <c:forEach var="product" items="${hotProducts}">
                        <div class="product-card">

                            <div class="product-image">
                                <img src="${ctx}/productimages/${product.image}"
                                     alt="${product.productName}">

                                <span class="product-badge">Bán chạy</span>

                                <a href="${ctx}/customer/product-detail.jsp?id=${product.productID}"
                                   class="quick-view">
                                    <i class="fa-regular fa-eye"></i>
                                </a>
                            </div>

                            <div class="product-info">
                                <span class="product-category">
                                    <c:out value="${product.categoryName}"/>
                                </span>

                                <h3>
                                    <a href="${ctx}/customer/product-detail.jsp?id=${product.productID}">
                                        <c:out value="${product.productName}"/>
                                    </a>
                                </h3>

                                <div class="product-bottom">
                                    <strong class="price">
                                        <fmt:formatNumber value="${product.price}"
                                                          type="number"
                                                          groupingUsed="true"/> đ
                                    </strong>

                                    <a href="${ctx}/customer/product-detail.jsp?id=${product.productID}"
                                       class="add-cart">
                                        <i class="fa-solid fa-plus"></i>
                                    </a>
                                </div>
                            </div>
                        </div>
                    </c:forEach>

                    <c:if test="${empty hotProducts}">
                        <div class="empty-message">
                            Các sản phẩm bán chạy sẽ được cập nhật tại đây.
                        </div>
                    </c:if>

                </div>
            </section>

            <!-- EVENT CAKES -->
            <section class="event-section" id="events">
                <div class="event-heading">
                    <span class="section-subtitle">CAKES FOR EVERY MOMENT</span>
                    <h2>Mỗi dịp đặc biệt, <span>một chiếc bánh riêng</span></h2>
                    <p>Gửi gắm yêu thương qua những chiếc bánh ngọt ngào.</p>
                </div>

                <div class="event-grid">

                    <c:forEach var="event" items="${events}">
                        <a class="event-card"
                           href="${ctx}/customer/products.jsp?eventId=${event.eventID}">

                            <img src="${ctx}/images/${event.image}"
                                 alt="${event.eventName}">

                            <div class="event-overlay">
                                <h3><c:out value="${event.eventName}"/></h3>
                                <span>Khám phá bộ sưu tập <i class="fa-solid fa-arrow-right"></i></span>
                            </div>
                        </a>
                    </c:forEach>

                    <c:if test="${empty events}">
                        <div class="empty-message">
                            Bộ sưu tập bánh theo sự kiện sẽ sớm được cập nhật.
                        </div>
                    </c:if>

                </div>
            </section>

            <!-- CUSTOM CAKE -->
            <section class="custom-section">
                <div class="custom-content">
                    <span class="section-subtitle">YOUR CAKE, YOUR STORY</span>

                    <h2>Chiếc bánh của riêng bạn,<br>
                        <span>câu chuyện của riêng bạn!</span>
                    </h2>

                    <p>
                        Bạn muốn một chiếc bánh mang dấu ấn riêng?
                        Hãy chia sẻ ý tưởng, màu sắc, kích thước và chủ đề
                        mà bạn yêu thích. Fakenut sẽ giúp bạn hiện thực hóa.
                    </p>

                    <a href="${ctx}/customer/custom-cake.jsp" class="btn-primary">
                        Thiết kế bánh riêng <i class="fa-solid fa-wand-magic-sparkles"></i>
                    </a>
                </div>

                <div class="custom-image">
                    <img src="${ctx}/images/custom-cake.jpg"
                         alt="Bánh thiết kế theo yêu cầu">
                </div>
            </section>

            <!-- WORKSHOP -->
            <section class="section workshop-section">
                <div class="section-heading">
                    <div>
                        <span class="section-subtitle">BAKE & CREATE</span>
                        <h2>Cùng Fakenut <span>làm bánh nhé!</span></h2>
                        <p>Trải nghiệm những buổi workshop thú vị dành cho bạn.</p>
                    </div>

                    <a href="${ctx}/customer/workshops.jsp" class="view-all">
                        Xem workshop <i class="fa-solid fa-arrow-right"></i>
                    </a>
                </div>

                <div class="workshop-banner">
                    <div>
                        <span>CREATIVE TIME</span>
                        <h3>Một ngày làm thợ bánh<br>có gì thú vị?</h3>
                        <p>Đăng ký tham gia workshop và tự tay tạo nên chiếc bánh của mình.</p>

                        <a href="${ctx}/customer/workshops.jsp" class="btn-primary">
                            Đăng ký ngay <i class="fa-solid fa-arrow-right"></i>
                        </a>
                    </div>

                    <img src="${ctx}/images/workshop.jpg" alt="Workshop làm bánh">
                </div>
            </section>

            <!-- LOYALTY -->
            <section class="loyalty-section">
                <div class="loyalty-icon">
                    <i class="fa-solid fa-gift"></i>
                </div>

                <div class="loyalty-content">
                    <span>FAKENUT MEMBER</span>
                    <h2>Ngọt ngào hơn với <span>điểm thưởng!</span></h2>
                    <p>
                        Tích điểm qua mỗi đơn hàng và đổi lấy những phần quà
                        hấp dẫn dành riêng cho thành viên.
                    </p>
                </div>

                <a href="${ctx}/customer/loyalty.jsp" class="loyalty-btn">
                    Khám phá ưu đãi <i class="fa-solid fa-arrow-right"></i>
                </a>
            </section>

        </main>

        <!-- FOOTER -->
        <footer class="footer">

            <div class="footer-main">

                <div class="footer-brand">
                    <a href="${ctx}/customer/home.jsp" class="logo">
                        <div class="logo-icon">
                            <img src="${ctx}/images/logo.jpg" alt="Fakenut Bakery Logo">
                        </div>
                        <div class="logo-text">
                            <strong>Fakenut <span>Bakery</span></strong>
                            <small>BAKED WITH LOVE</small>
                        </div>
                    </a>

                    <p>
                        Mang đến những chiếc bánh thơm ngon,
                        xinh xắn và những khoảnh khắc ngọt ngào.
                    </p>

                    <div class="social-links">
                        <a href="#"><i class="fa-brands fa-facebook-f"></i></a>
                        <a href="#"><i class="fa-brands fa-instagram"></i></a>
                        <a href="#"><i class="fa-brands fa-tiktok"></i></a>
                    </div>
                </div>

                <div class="footer-column">
                    <h3>Khám phá</h3>
                    <a href="${ctx}/customer/home.jsp">Trang chủ</a>
                    <a href="${ctx}/customer/products.jsp">Sản phẩm</a>
                    <a href="${ctx}/customer/workshops.jsp">Workshop</a>
                    <a href="${ctx}/customer/custom-cake.jsp">Đặt bánh riêng</a>
                </div>

                <div class="footer-column">
                    <h3>Hỗ trợ khách hàng</h3>
                    <a href="${ctx}/customer/my-orders.jsp">Đơn hàng của tôi</a>
                    <a href="${ctx}/customer/loyalty.jsp">Điểm thưởng</a>
                    <a href="${ctx}/customer/profile.jsp">Tài khoản</a>

                    <a href="${ctx}/customer/chat.jsp">Liên hệ hỗ trợ</a>
                </div>

                <div class="footer-column footer-contact">
                    <h3>Liên hệ</h3>
                    <p><i class="fa-solid fa-location-dot"></i>
                        Cần Thơ, Việt Nam
                    </p>
                    <p><i class="fa-solid fa-phone"></i>
                        Thông tin liên hệ cửa hàng
                    </p>
                    <p><i class="fa-regular fa-clock"></i>
                        Thứ 2 - Thứ 7
                        8:00 - 17:00
                    </p>
                </div>

            </div>

            <div class="footer-bottom">
                <span>© 2026 Fakenut Bakery. All rights reserved.</span>
                <span>Made with <i class="fa-solid fa-heart"></i> in Can Tho</span>
            </div>

        </footer>

    </body>
</html>
