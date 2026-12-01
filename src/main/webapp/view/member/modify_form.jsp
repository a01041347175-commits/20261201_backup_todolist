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
				MODIFY_FORM
			</h1>

			<c:if test="${not empty message}">
				<p class="message">${message}</p>
			</c:if>

			<p class="guide">
				새 비밀번호를 비워두면 기존 비밀번호가 유지됩니다.
			</p>

			<form
				action="${pageContext.request.contextPath}/modify_confirm.mem"
				method="POST"
				name="modify_form">

				<input class="basic_input readonly_input" type="text" value="${memberDto.memId}" readonly>
				<br>
				<input class="basic_input" type="password" name="memPw" maxlength="20" placeholder="Input new PW (선택)">
				<br>
				<input class="basic_input" type="password" name="memPwAgain" maxlength="20" placeholder="Again Input new PW">
				<br>
				<input class="basic_input" type="email" name="memMail" value="${memberDto.memMail}" maxlength="50" placeholder="Input member MAIL (선택)">
				<br>
				<input class="basic_input" type="text" name="memPhone" value="${memberDto.memPhone}" maxlength="30" placeholder="Input member PHONE (선택)">
				<br>
				<input class="basic_button" type="button" value="MODIFY" onclick="modifyForm();">
				<input class="basic_button" type="button" value="CANCEL"
					onclick="location.href='${pageContext.request.contextPath}/';">

			</form>

		</div>
	</section>

	<jsp:include page="../include/footer.jsp" />

</body>
</html>
