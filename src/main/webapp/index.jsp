<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<jsp:include page="./view/include/title.jsp" />

<link href="./res/css/index.css" rel="stylesheet">

</head>
<body>

	<jsp:include page="./view/include/header.jsp" />

	<jsp:include page="./view/include/nav.jsp" />

	<section>
		<div class="section_wrap">
			<h1>
				HOME.
			</h1>

			<c:if test="${not empty message}">
				<p class="message">${message}</p>
			</c:if>

			<p class="guide">
				회원 · 메모 · 할 일 · 한 줄 일기 · 헤어샵 예약 서비스
			</p>
		</div>
	</section>

	<jsp:include page="./view/include/footer.jsp" />

</body>
</html>
