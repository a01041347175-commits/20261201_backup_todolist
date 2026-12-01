package com.office.todo;

import java.util.List;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class TodoService {

	final private TodoDao todoDao;

	public TodoService(TodoDao todoDao) {
		this.todoDao = todoDao;
	}

	// 내 할 일 목록 → ${todoDtos}, 완료 / 미완료 개수 → ${doneCount}, ${undoneCount}
	//   수정 버튼을 누르면 editNo 가 넘어와요 → ${editNo} 인 줄만 입력칸으로 보여줘요
	public void getTodos(HttpServletRequest request, HttpServletResponse response) {

		String signinedMemberId = (String) request.getSession().getAttribute("signinedMemberId");

		List<TodoDto> todoDtos = todoDao.selectTodos(signinedMemberId);

		int doneCount = 0;
		for (TodoDto todoDto : todoDtos) {
			if (todoDto.getTodoChecked() == 1) {
				doneCount++;

			}

		}

		request.setAttribute("todoDtos", todoDtos);
		request.setAttribute("doneCount", doneCount);
		request.setAttribute("undoneCount", todoDtos.size() - doneCount);
		request.setAttribute("editNo", parseNumber(request.getParameter("editNo")));

	}

	// 할 일 추가
	public int addTodo(HttpServletRequest request, HttpServletResponse response) {

		String signinedMemberId = (String) request.getSession().getAttribute("signinedMemberId");
		String todoContent = request.getParameter("todoContent");

		if (!isRightContent(request, todoContent)) {
			return 0;

		}

		int result = todoDao.insertTodo(new TodoDto(signinedMemberId, todoContent));

		if (result > 0) {
			System.out.println("[TodoService] ADD SUCCESS");

		} else {
			System.out.println("[TodoService] ADD FAIL");
			request.setAttribute("message", "할 일 추가에 실패했습니다.");

		}

		return result;

	}

	// 완료 체크 / 해제
	public int changeChecked(HttpServletRequest request, HttpServletResponse response) {

		String signinedMemberId = (String) request.getSession().getAttribute("signinedMemberId");
		int todoNo = parseNumber(request.getParameter("todoNo"));
		String todoChecked = request.getParameter("todoChecked");

		if (!"0".equals(todoChecked) && !"1".equals(todoChecked)) {
			request.setAttribute("message", "잘못된 요청입니다.");
			return 0;

		}

		// where todoNo = ? and memId = ? → 다른 회원 할 일이면 0건
		int result = todoDao.updateTodoChecked(todoNo, Integer.parseInt(todoChecked), signinedMemberId);

		if (result > 0) {
			System.out.println("[TodoService] CHECK SUCCESS");

		} else {
			System.out.println("[TodoService] CHECK FAIL");
			request.setAttribute("message", "완료 상태 변경에 실패했습니다.");

		}

		return result;

	}

	// 할 일 내용 수정
	public int modifyTodo(HttpServletRequest request, HttpServletResponse response) {

		String signinedMemberId = (String) request.getSession().getAttribute("signinedMemberId");
		int todoNo = parseNumber(request.getParameter("todoNo"));
		String todoContent = request.getParameter("todoContent");

		if (!isRightContent(request, todoContent)) {
			return 0;

		}

		int result = todoDao.updateTodoContent(todoNo, todoContent, signinedMemberId);

		if (result > 0) {
			System.out.println("[TodoService] MODIFY SUCCESS");
			request.setAttribute("message", "할 일이 수정되었습니다.");

		} else {
			System.out.println("[TodoService] MODIFY FAIL");
			request.setAttribute("message", "할 일 수정에 실패했습니다.");

		}

		return result;

	}

	// 할 일 삭제
	public int deleteTodo(HttpServletRequest request, HttpServletResponse response) {

		String signinedMemberId = (String) request.getSession().getAttribute("signinedMemberId");
		int todoNo = parseNumber(request.getParameter("todoNo"));

		int result = todoDao.deleteTodo(todoNo, signinedMemberId);

		if (result > 0) {
			System.out.println("[TodoService] DELETE SUCCESS");
			request.setAttribute("message", "할 일이 삭제되었습니다.");

		} else {
			System.out.println("[TodoService] DELETE FAIL");
			request.setAttribute("message", "할 일 삭제에 실패했습니다.");

		}

		return result;

	}

	// 할 일 내용 검사 (추가, 수정 공통)
	private boolean isRightContent(HttpServletRequest request, String todoContent) {

		if (isEmpty(todoContent)) {
			request.setAttribute("message", "할 일을 입력해주세요.");
			return false;

		}

		if (todoContent.length() > 200) {
			request.setAttribute("message", "할 일은 200자 이하로 입력해주세요.");
			return false;

		}

		return true;

	}

	private boolean isEmpty(String value) {
		return value == null || value.trim().equals("");
	}

	// 숫자가 아니면 0 반환
	private int parseNumber(String value) {
		try {
			return Integer.parseInt(value);

		} catch (Exception e) {
			return 0;

		}
	}

}
