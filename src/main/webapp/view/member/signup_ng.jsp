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
				SIGNUP_NG
			</h1>

			<p class="message">${message}</p>

			<p class="guide">
				회원가입에 실패했습니다.
			</p>

			<a class="basic_button" href="${pageContext.request.contextPath}/signup_form.mem">다시 가입하기</a>

		</div>
	</section>

	<jsp:include page="../include/footer.jsp" />

</body>
</html>
