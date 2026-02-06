<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>DiemZ - School Details</title>

<link rel="icon" href='<c:url value="/resources/img/logora.png"/>'
	type="image/png">
<link rel="stylesheet"
	href='<c:url value="/resources/css/styleSchoolDetails.css"/>'>
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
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
			<div class="logo-school">
				<c:if test="${truong.LSoHuu.maSoHuu eq 1 }">
					<img
						src="<c:url value="/resources/img/${truong.maTruong }/${truong.maTruong }.webp"/>"
						alt="Logo's school">
				</c:if>
				<c:if test="${truong.LSoHuu.maSoHuu eq 2 }">
					<img src="<c:url value="/resources/img/logora.png"/>"
						alt="Logo's school">
				</c:if>
				<label class="school-name">${truong.tenTruong }</label> <label
					class="school-address">${truong.diaChi }</label> <label
					class="school">${truong.LSoHuu.tenSoHuu }</label>
			</div>

			<c:if test="${truong.LSoHuu.maSoHuu eq 1 }">
				<div class="imgs-school">
					<div class="scroll-left" onclick="scrollImgs(-1)">&#9664;</div>

					<div class="scroll-container" id="imageScroll">
						<img
							src="<c:url value="/resources/img/${truong.maTruong }/${truong.maTruong }_1.jpg"/>"
							alt="Img's chool"> <img
							src="<c:url value="/resources/img/${truong.maTruong }/${truong.maTruong }_2.jpg"/>"
							alt="Img's chool"> <img
							src="<c:url value="/resources/img/${truong.maTruong }/${truong.maTruong }_3.jpg"/>"
							alt="Img's chool">
					</div>

					<div class="scroll-right" onclick="scrollImgs(1)">&#9654;</div>
				</div>
				<div class="title-score">
					<span>Bảng điểm</span>
				</div>
				<div class="score-table">
					<table>
						<tr>
							<th>Năm học</th>
							<th>NV1</th>
							<th>NV2</th>
							<th>NV3</th>
						</tr>
						<c:forEach var="ds" items="${diems }">
							<tr>
								<td>${ds.namHoc }</td>
								<td>${ds.NV1 }</td>
								<td>${ds.NV2 }</td>
								<td>${ds.NV3 }</td>
							</tr>
						</c:forEach>
					</table>
				</div>
			</c:if>

			<div class="title-contact">
				<span>Liên hệ</span>
			</div>
			<div class="contact-table">
				<table>
					<tr>
						<td style="width: 0.5rem;"><i class="fas fa-phone"></i></td>
						<td><span>${truong.sdt }</span></td>
					</tr>
					<tr>
						<td><i class="fas fa-envelope"></i></td>
						<td><span>${truong.email }</span></td>
					</tr>
					<tr>
						<td><i class="fab fa-facebook-f"></i></td>
						<td><a href="${truong.facebook }" target="_blank"
							rel="noopener noreferrer">${truong.facebook }</a></td>
					</tr>
					<tr>
						<td><i class="fas fa-globe"></i></td>
						<td><a href="${truong.website }" target="_blank"
							rel="noopener noreferrer">${truong.website }</a></td>
					</tr>
				</table>
			</div>
		</div>
		<div class="footer"></div>
	</div>

	<script type="text/javascript"
		src='<c:url value="/resources/js/scriptSchoolDetails.js"/>'></script>
</body>

</html>