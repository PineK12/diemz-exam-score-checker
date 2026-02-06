<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>DiemZ - Home</title>

<link rel="icon" href='<c:url value="/resources/img/logora.png"/>'
	type="image/png">
<link rel="stylesheet"
	href='<c:url value="/resources/css/styleHome.css" />'>
<!-- SweetAlert2 CDN -->
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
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
			<!-- Toggle button chỉ hiện trên mobile -->
			<div class="menu-toggle" onclick="toggleMenu()">☰</div>

		</div>
		<div class="content">
			<div class="slogan">
				<label>LƯỚT NHẸ NHẸ</label> <label>BIẾT ĐIỂM JUAN CỰC LẸK !</label>
			</div>
			<div class="search-bar">
				<form action="schools" accept-charset="UTF-8" method="get">
					<input type="text" name="search" id="bar"
						placeholder="Nhập tên trường..."> <input type="submit"
						value="&#8594;" id="butt">
				</form>
			</div>
			<div class="featured-cards">
				<div class="card">
					<img src="<c:url value="/resources/img/${TDN.maTruong }/${TDN.maTruong }_2.jpg"/>"
						alt="featured-cards"> <span class="name-school">${TDN.tenTruong }</span>
					<span class="address-school">${TDN.diaChi }</span> <a
						href="school-details?id=${TDN.maTruong }">Xem điểm</a>
				</div>
				<div class="card">
					<img src="<c:url value="/resources/img/${LMX.maTruong }/${LMX.maTruong }_2.jpg"/>"
						alt="featured-cards"> <span class="name-school">${LMX.tenTruong }</span>
					<span class="address-school">${LMX.diaChi }</span> <a
						href="school-details?id=${LMX.maTruong }">Xem điểm</a>
				</div>
				<div class="card">
					<img src="<c:url value="/resources/img/${LHP.maTruong }/${LHP.maTruong }_2.jpg"/>"
						alt="featured-cards"> <span class="name-school">${LHP.tenTruong }</span>
					<span class="address-school">${LHP.diaChi }</span> <a
						href="school-details?id=${LHP.maTruong }">Xem điểm</a>
				</div>
			</div>
		</div>
	</div>

	<script type="text/javascript"
		src='<c:url value="/resources/js/scriptHome.js"/>'></script>
</body>

</html>