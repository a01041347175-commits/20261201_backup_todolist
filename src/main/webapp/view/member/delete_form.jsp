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
				DELETE_FORM
			</h1>

			<c:if test="${not empty message}">
				<p class="message">${message}</p>
			</c:if>

			<p class="guide">
				탈퇴하면 <b>${sessionScope.signinedMemberId}</b> 님의
				메모, 할 일, 일기, 헤어샵 예약이 모두 삭제되며 복구할 수 없습니다.
			</p>

			<form
				action="${pageContext.request.contextPath}/delete_confirm.mem"
				method="POST"
				name="delete_form">

				<label>
					<input type="checkbox" name="agree" value="Y"> 위 내용을 확인했습니다.
				</label>
				<br><br>
				<input class="basic_button" type="button" value="DELETE" onclick="deleteForm();">
				<input class="basic_button" type="button" value="CANCEL"
					onclick="location.href='${pageContext.request.contextPath}/';">

			</form>

		</div>
	</section>

	<jsp:include page="../include/footer.jsp" />

</body>
</html>
