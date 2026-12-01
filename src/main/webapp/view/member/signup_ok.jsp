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
				SIGNUP_OK
			</h1>

			<p class="guide">
				<b>${param.memId}</b> 님, 회원가입이 완료되었습니다.
			</p>

			<a class="basic_button" href="${pageContext.request.contextPath}/signin_form.mem">로그인 하러 가기</a>

		</div>
	</section>

	<jsp:include page="../include/footer.jsp" />

</body>
</html>
