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
				VERIFY_FORM
			</h1>

			<c:if test="${not empty message}">
				<p class="message">${message}</p>
			</c:if>

			<p class="guide">
				<c:choose>
					<c:when test="${param.purpose eq 'delete'}">
						회원탈퇴를 위해 현재 비밀번호를 입력해주세요.
					</c:when>
					<c:otherwise>
						회원정보 수정을 위해 현재 비밀번호를 입력해주세요.
					</c:otherwise>
				</c:choose>
			</p>

			<form
				action="${pageContext.request.contextPath}/verify_confirm.mem"
				method="POST"
				name="verify_form">

				<input type="hidden" name="purpose" value="${param.purpose}">

				<input class="basic_input" type="password" name="memPw" maxlength="20" placeholder="Input current PW">
				<br>
				<input class="basic_button" type="button" value="VERIFY" onclick="verifyForm();">
				<input class="basic_button" type="button" value="CANCEL"
					onclick="location.href='${pageContext.request.contextPath}/';">

			</form>

		</div>
	</section>

	<jsp:include page="../include/footer.jsp" />

</body>
</html>
