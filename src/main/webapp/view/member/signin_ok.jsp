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
				SIGNIN_OK
			</h1>

			<p class="guide">
				<b>${sessionScope.signinedMemberId}</b> 님, 환영합니다.<br>
				위 메뉴에서 이용할 서비스를 선택해주세요.
			</p>

		</div>
	</section>

	<jsp:include page="../include/footer.jsp" />

</body>
</html>
