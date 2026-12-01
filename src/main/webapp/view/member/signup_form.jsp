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
				SIGNUP_FORM
			</h1>

			<c:if test="${not empty message}">
				<p class="message">${message}</p>
			</c:if>

			<!-- action 은 버튼에 따라 JS 에서 지정 (중복 확인 / 회원가입) -->
			<form
				action="${pageContext.request.contextPath}/signup_confirm.mem"
				method="POST"
				name="signup_form">

				<input class="basic_input" type="text" name="memId" value="${param.memId}" maxlength="20" placeholder="Input new member ID">
				<br>
				<input class="basic_button" type="button" value="ID CHECK" onclick="idCheckForm();">
				<br>
				<input class="basic_input" type="password" name="memPw" maxlength="20" placeholder="Input new member PW (4자 이상)">
				<br>
				<input class="basic_input" type="password" name="memPwAgain" maxlength="20" placeholder="Again Input new member PW">
				<br>
				<input class="basic_input" type="email" name="memMail" value="${param.memMail}" maxlength="50" placeholder="Input new member MAIL (선택)">
				<br>
				<input class="basic_input" type="text" name="memPhone" value="${param.memPhone}" maxlength="30" placeholder="Input new member PHONE (선택)">
				<br>
				<input class="basic_button" type="button" value="SIGN UP" onclick="signupForm();">
				<input class="basic_button" type="reset" value="RESET">

			</form>

		</div>
	</section>

	<jsp:include page="../include/footer.jsp" />

</body>
</html>
