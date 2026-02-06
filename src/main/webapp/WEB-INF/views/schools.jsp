<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html lang="en">

<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	
	<title>DiemZ - Schools</title>
	
	<link rel="icon" href='<c:url value="/resources/img/logora.png"/>' type="image/png">
	<link rel="stylesheet" href='<c:url value="/resources/css/styleSchools.css"/>'>

	<!-- CDN FA (v5) -->
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">

	<!-- jQuery -->
	<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
	
	<!-- Select2 -->
	<link href="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/css/select2.min.css" rel="stylesheet" />
	<script src="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/js/select2.min.js"></script>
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
			<div class="filter-box">
				<label class="title-filter">Bộ lọc</label>

				<form action="schools" method="get">
					<!-- District search -->
					<label for="lo-select">Quận, huyện</label><br> <select
						name="location" id="lo-select" size="1">
						<option value="" disabled selected>Chọn quận, huyện...</option>
						<option value="Thành phố Thủ Đức">Thành phố Thủ Đức</option>

						<!-- Huyen -->
						<option value="Huyện Bình Chánh">Huyện Bình Chánh</option>
						<option value="Huyện Hóc Môn">Huyện Hóc Môn</option>
						<option value="Huyện Nhà Bè">Huyện Nhà Bè</option>
						<option value="Huyện Cần Giờ">Huyện Cần Giờ</option>
						<option value="Huyện Củ Chi">Huyện Củ Chi</option>

						<!-- Quan -->
						<option value="Quận Bình Tân">Quận Bình Tân</option>
						<option value="Quận Tân Bình">Quận Tân Bình</option>
						<option value="Quận Gò Vấp">Quận Gò Vấp</option>
						<option value="Quận Phú Nhuận">Quận Phú Nhuận</option>
						<option value="Quận Bình Thạnh">Quận Bình Thạnh</option>
						<option value="Quận Tân Phú">Quận Tân Phú</option>
						<option value="Quận 1">Quận 1</option>
						<option value="Quận 3">Quận 3</option>
						<option value="Quận 4">Quận 4</option>
						<option value="Quận 5">Quận 5</option>
						<option value="Quận 6">Quận 6</option>
						<option value="Quận 7">Quận 7</option>
						<option value="Quận 8">Quận 8</option>
						<option value="Quận 10">Quận 10</option>
						<option value="Quận 11">Quận 11</option>
						<option value="Quận 12">Quận 12</option>

					</select><br>

					<!-- Type school -->
					<label>Loại hình trường</label><br> <input type="radio"
						name="own" value="Công lập"><span>Trường THPT Công
						lập</span><br> <input type="radio" name="own" value="Ngoài Công lập"><span>Trường
						THPT Ngoài Công lập</span><br>

					<!-- Ownship school -->
					<label>Loại hình đào tạo</label><br> <input type="radio"
						name="type" value="Chuyên"><span>Chuyên</span><br> <input
						type="radio" name="type" value="Thường"><span>Thường</span><br>
					<br> <input type="submit" value="Xác nhận">
				</form>
			</div>
			<div class="school-list">
			
				<c:if test="${empty dsTruong }">
					<p>Rất tiếc không có trường đã tìm kiếm.</p>
					<p>Xin vui lòng nhập thông tin khác !</p>
				</c:if>
				
				<!-- Max 10 card/page -->
				<c:forEach var="lists" items="${dsTruong }">
					<div class="card">
						<c:if test="${lists.LSoHuu.maSoHuu eq 1}">
							<img src="<c:url value="/resources/img/${lists.maTruong }/${lists.maTruong }_2.jpg"/>" alt="logo">
						</c:if>
						
						<c:if test="${lists.LSoHuu.maSoHuu eq 2}">
							<img src='<c:url value="/resources/img/logora.png"/>' alt="logo">
						</c:if>
						
						<div class="info">
							<label class="school-name">${lists.tenTruong }</label> <label
								class="school-address">${lists.diaChi }</label> <label
								class="school-ownship">${lists.LSoHuu.tenSoHuu }</label> <a
								href="school-details?id=${lists.maTruong }">Xem điểm</a>
						</div>
					</div>
				</c:forEach>

				<!-- Pre/Next Page -->
				<div class="page-controls">

					<c:if test="${currentPage > 0 }">
						<a
							href="schools?page=${currentPage - 1}
							
							<c:if test='${not empty search}'>&search=${search}</c:if>
							<c:if test='${not empty location}'>&location=${location}</c:if>
							<c:if test='${not empty own}'>&own=${own}</c:if>
							<c:if test='${not empty type}'>&type=${type}</c:if>"
							class="pre-page"><i class="fas fa-chevron-left"></i></a>
					</c:if>

					<c:set var="nextPage" value="${currentPage + 1}" />

					<c:if test="${nextPage < totalPages }">
						<span>${currentPage + 1} ... ${totalPages}</span>

						<a
							href="schools?page=${currentPage + 1}
							
							<c:if test='${not empty search}'>&search=${search}</c:if>
							<c:if test='${not empty location}'>&location=${location}</c:if>
							<c:if test='${not empty own}'>&own=${own}</c:if>
							<c:if test='${not empty type}'>&type=${type}</c:if>"
							class="next-page"><i class="fas fa-chevron-right"></i></a>
					</c:if>
				</div>
			</div>
		</div>
		<div class="footer"></div>
	</div>

	<script type="text/javascript"
		src='<c:url value="/resources/js/scriptSchools.js"/>'></script>
</body>

</html>