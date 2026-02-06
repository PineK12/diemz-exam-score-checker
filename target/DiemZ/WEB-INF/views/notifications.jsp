<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    
    <title>DiemZ - Notifications</title>
    
    <link rel="icon" href='<c:url value="/resources/img/logora.png"/>' type="image/png">
    <link rel="stylesheet" href='<c:url value="/resources/css/styleNotifications.css"/>'>
    <link href="https://fonts.googleapis.com/css2?family=Patrick+Hand&display=swap" rel="stylesheet">
</head>

<body>
    <div class="container">
        <div class="header">
            <div class="logo-name">
                <img src="<c:url value="/resources/img/logora.png"/>" alt="logo">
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
            <div class="notebook-message">
                <h2>LỜI NHẮN</h2>
                <p>
                    Chào bạn!<br>

                    Trang web <strong>DiemZ</strong> được tạo ra với mong muốn góp một phần nhỏ giúp bạn dễ dàng tra cứu thông tin điểm chuẩn và lựa chọn trường THPT phù hợp tại Thành phố Hồ Chí Minh.<br>

                    Ý tưởng của <strong>DiemZ</strong> được lấy cảm hứng từ trang tra cứu điểm tuyển sinh chính thức của Sở GD&ĐT TP.HCM (<a href="https://ts10.hcm.edu.vn" target="_blank">ts10.hcm.edu.vn</a>), nhưng được đơn giản hóa và thiết kế lại theo hướng trực quan, dễ dùng hơn cho học sinh.<br>

                    Trang web này vẫn đang trong quá trình hoàn thiện. Nếu bạn có góp ý, phát hiện lỗi, hay đơn giản là muốn chia sẻ điều gì đó, đừng ngần ngại nhắn cho mình qua mục “Liên hệ”.<br>

                    Mong rằng <strong>DiemZ</strong> sẽ giúp bạn chọn đúng trường, đúng hướng – và luôn tự tin với lựa chọn của mình!<br>
					
                    <i>— Courage, viết nên DiemZ bằng cả sự đồng cảm và vài tách cà phê... （づ￣3￣）づ╭❤️～</i>
                </p>


            </div>

        </div>
        <div class="footer"></div>
    </div>
</body>

</html>