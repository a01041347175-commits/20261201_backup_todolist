<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<jsp:include page="../include/title.jsp" />

<link href="./res/css/todo/todo.css" rel="stylesheet">

<jsp:include page="../include/js/todo.jsp" />

</head>
<body>

	<jsp:include page="../include/header.jsp" />

	<jsp:include page="../include/nav.jsp" />

	<section>
		<div class="section_wrap">

			<%-- 1. 페이지 이름 --%>
			<h1>
				To Do List
			</h1>

			<%-- 2. 내용 입력칸 + ADD 버튼 (추가하면 같은 화면 목록 맨 아래에 붙어요) --%>
			<form
				action="${pageContext.request.contextPath}/todo_add_confirm.todo"
				method="POST"
				name="todo_add_form">

				<input class="basic_input" type="text" name="todoContent" maxlength="200" placeholder="Input todo">
				<input class="basic_button" type="button" value="ADD" onclick="todoAddForm();">

			</form>

			<c:if test="${not empty message}">
				<p class="message">${message}</p>
			</c:if>

			<%-- 3. List 문구 --%>
			<h3>List</h3>

			<c:if test="${empty todoDtos}">
				<p class="empty">할 일이 없습니다. 위에 입력해서 추가해주세요.</p>
			</c:if>

			<%-- 4. 작성한 리스트 : [체크박스] 내용 ............ [수정] [삭제] --%>
			<c:forEach var="item" items="${todoDtos}">

				<c:choose>

					<%-- 4-1. 수정 버튼을 누른 줄 : 내용 자리에 입력칸 --%>
					<c:when test="${item.todoNo eq editNo}">
						<div class="todo_item">
							<form
								action="${pageContext.request.contextPath}/todo_modify_confirm.todo"
								method="POST"
								name="todo_modify_form">

								<input type="hidden" name="todoNo" value="${item.todoNo}">
								<input class="edit_input" type="text" name="todoContent" value="${item.todoContent}" maxlength="200">

								<div class="item_button">
									<input class="small_button" type="button" value="저장" onclick="todoModifyForm();">
									<a class="small_button" href="${pageContext.request.contextPath}/todo_list.todo">취소</a>
								</div>

							</form>
						</div>
					</c:when>

					<%-- 4-2. 보통 줄 --%>
					<c:otherwise>
						<div class="todo_item">

							<%-- 체크박스 : 누르면 바로 완료 / 해제 --%>
							<form action="${pageContext.request.contextPath}/todo_check_confirm.todo" method="POST">

								<input type="hidden" name="todoNo" value="${item.todoNo}">

								<c:choose>
									<c:when test="${item.todoChecked eq 1}">
										<input type="hidden" name="todoChecked" value="0">
										<input type="checkbox" checked onclick="this.form.submit();">
										<span class="done">${item.todoContent}</span>
									</c:when>
									<c:otherwise>
										<input type="hidden" name="todoChecked" value="1">
										<input type="checkbox" onclick="this.form.submit();">
										<span>${item.todoContent}</span>
									</c:otherwise>
								</c:choose>

							</form>

							<%-- 오른쪽에 작게 [수정] [삭제] --%>
							<div class="item_button">
								<a class="small_button"
									href="${pageContext.request.contextPath}/todo_list.todo?editNo=${item.todoNo}">수정</a>

								<form action="${pageContext.request.contextPath}/todo_delete_confirm.todo" method="POST">
									<input type="hidden" name="todoNo" value="${item.todoNo}">
									<input class="small_button" type="button" value="삭제" onclick="deleteConfirm(this.form);">
								</form>
							</div>

						</div>
					</c:otherwise>

				</c:choose>

			</c:forEach>

			<%-- 5. 완료 / 미완료 개수 --%>
			<p class="todo_count">완료 : ${doneCount} &nbsp;|&nbsp; 미완료 : ${undoneCount}</p>

		</div>
	</section>

	<jsp:include page="../include/footer.jsp" />

</body>
</html>
