<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<jsp:include page="../include/title.jsp" />

<link href="./res/css/member/member.css" rel="stylesheet">

<jsp:include page="../include/js/member.jsp" />

</head>
<body>

	<jsp:include page="../include/header.jsp" />

	<jsp:include page="../include/nav.jsp" />

	<section>
		<div class="section_wrap">

			<h1>
				SIGNIN_FORM
			</h1>

			<c:if test="${not empty message}">
				<p class="message">${message}</p>
			</c:if>

			<form
				action="${pageContext.request.contextPath}/signin_confirm.mem"
				method="POST"
				name="signin_form">

				<input class="basic_input" type="text" name="memId" maxlength="20" placeholder="Input member ID">
				<br>
				<input class="basic_input" type="password" name="memPw" maxlength="20" placeholder="Input member PW">
				<br>
				<input class="basic_button" type="button" value="SIGN IN" onclick="signinForm();">
				<input class="basic_button" type="reset" value="RESET">

			</form>

		</div>
	</section>

	<jsp:include page="../include/footer.jsp" />

</body>
</html>
