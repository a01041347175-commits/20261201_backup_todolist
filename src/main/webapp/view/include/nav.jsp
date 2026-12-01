<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<link href="./res/css/include/nav.css" rel="stylesheet" type="text/css">
<nav>
	<div class="nav_wrap">
		<a href="${pageContext.request.contextPath}/">홈</a>
		&nbsp;&nbsp; | &nbsp;&nbsp;

		<c:choose>

			<c:when test="${empty sessionScope.signinedMemberId}">
				<a href="${pageContext.request.contextPath}/signin_form.mem">로그인</a>
				&nbsp;&nbsp; | &nbsp;&nbsp;
				<a href="${pageContext.request.contextPath}/signup_form.mem">회원가입</a>
			</c:when>

			<c:otherwise>
				<b>${sessionScope.signinedMemberId}</b> 님
				&nbsp;&nbsp; | &nbsp;&nbsp;
				<a href="${pageContext.request.contextPath}/memo_list.memo">메모</a>
				&nbsp;&nbsp; | &nbsp;&nbsp;
				<a href="${pageContext.request.contextPath}/todo_list.todo">할 일</a>
				&nbsp;&nbsp; | &nbsp;&nbsp;
				<a href="${pageContext.request.contextPath}/diary_list.dir">한 줄 일기</a>
				&nbsp;&nbsp; | &nbsp;&nbsp;
				<a href="${pageContext.request.contextPath}/reserve_form.res">헤어샵 예약</a>
				&nbsp;&nbsp; | &nbsp;&nbsp;
				<a href="${pageContext.request.contextPath}/verify_form.mem?purpose=modify">회원정보 수정</a>
				&nbsp;&nbsp; | &nbsp;&nbsp;
				<a href="${pageContext.request.contextPath}/verify_form.mem?purpose=delete">회원탈퇴</a>
				&nbsp;&nbsp; | &nbsp;&nbsp;
				<a href="${pageContext.request.contextPath}/signout_confirm.mem">로그아웃</a>
			</c:otherwise>

		</c:choose>

	</div>
</nav>
