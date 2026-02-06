<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    
    <title>DiemZ - Contact</title>
    
    <link rel="icon" href='<c:url value="/resources/img/logora.png"/>' type="image/png">
    <link rel="stylesheet" href='<c:url value="/resources/css/styleContact.css"/>'>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>

<body>
    <div class="container">
        <div class="header">
            <div class="logo-name">
                <img src='<c:url value="/resources/img/logora.png"/>' alt="logo">
                <label>DiemZ</label>
            </div>
            <nav>
                <ul>
                    <li><a href="home">Trang chủ</a></li>
                    <li><a href="schools">Danh sách trường</a></li>
                    <li><a href="notifications">Thông báo</a></li>
                    <li><a href="contact">Liên hệ</a></li>
                </ul>
            </nav>
        </div>
        <div class="content">
            <section class="contact-container">
                <div class="contact-card">
                    <img src='<c:url value="/resources/img/courage.jpg"/>' alt="Avatar" class="contact-avatar" />
                    <h2 class="contact-name">Courage</h2>
                    <div class="contact-links">
                        <a href="https://www.facebook.com/thanh.tai.898136" target="_blank" title="Facebook">
                            <i class="fab fa-facebook-f"></i>
                        </a>
                        <a href="mailto:nguyenthanhtai794@gmail.com" title="Email">
                            <i class="fas fa-envelope"></i>
                        </a>
                        <a href="tel:+0901086177" title="Điện thoại / Zalo">
                            <i class="fas fa-phone"></i>
                        </a>
                    </div>
                    <p class="contact-note">Mọi thắc mắc hoặc góp ý xin vui lòng liên hệ!</p>
                </div>
            </section>

        </div>
        <div class="footer"></div>
    </div>
</body>

</html>