package com.office.todo;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("*.todo")
public class TodoController extends HttpServlet {
	private static final long serialVersionUID = 1L;

    public TodoController() {
        super();
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

		String requestURI = request.getRequestURI();
		String contextPath = request.getContextPath();
		String command = requestURI.substring(contextPath.length());

		String signinedMemberId = (String) request.getSession().getAttribute("signinedMemberId");

		TodoService todoService = null;
		String nextPage = null;

		if (signinedMemberId == null) {
			request.setAttribute("message", "로그인이 필요합니다.");
			nextPage = "/signin_form.mem";

		} else {

			todoService = new TodoService(new TodoDao());

			switch (command) {
			case "/todo_list.todo":					// 할 일 목록 (수정 버튼 → ?editNo=번호 : 그 줄만 입력칸)

				todoService.getTodos(request, response);

				nextPage = generateView("todo_list");

				break;

			case "/todo_add_confirm.todo":			// 할 일 추가

				todoService.addTodo(request, response);
				todoService.getTodos(request, response);

				nextPage = generateView("todo_list");

				break;

			case "/todo_check_confirm.todo":		// 완료 체크 / 해제

				todoService.changeChecked(request, response);
				todoService.getTodos(request, response);

				nextPage = generateView("todo_list");

				break;

			case "/todo_modify_confirm.todo":		// 할 일 수정

				todoService.modifyTodo(request, response);
				todoService.getTodos(request, response);

				nextPage = generateView("todo_list");

				break;

			case "/todo_delete_confirm.todo":		// 할 일 삭제

				todoService.deleteTodo(request, response);
				todoService.getTodos(request, response);

				nextPage = generateView("todo_list");

				break;

			default:

				nextPage = "/todo_list.todo";

				break;

			}

		}

		RequestDispatcher dispatcher = request.getRequestDispatcher(nextPage);
		dispatcher.forward(request, response);

	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		doGet(request, response);
	}

	private String generateView(String viewName) {
		return "view/todo/" + viewName + ".jsp";
	}

}
