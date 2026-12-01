<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<jsp:include page="../include/title.jsp" />

<link href="./res/css/member/member.css" rel="stylesheet">

</head>
<body>

	<jsp:include page="../include/header.jsp" />

	<jsp:include page="../include/nav.jsp" />

	<section>
		<div class="section_wrap">

			<h1>
				DELETE_OK
			</h1>

			<p class="guide">
				${message}<br>
				그동안 이용해 주셔서 감사합니다.
			</p>

			<a class="basic_button" href="${pageContext.request.contextPath}/">홈으로</a>

		</div>
	</section>

	<jsp:include page="../include/footer.jsp" />

</body>
</html>
