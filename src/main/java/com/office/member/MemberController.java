package com.office.member;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("*.mem")
public class MemberController extends HttpServlet {
	private static final long serialVersionUID = 1L;

    public MemberController() {
        super();
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

		String requestURI = request.getRequestURI();
		String contextPath = request.getContextPath();
		String command = requestURI.substring(contextPath.length());

		HttpSession session = request.getSession();
		String signinedMemberId = (String) session.getAttribute("signinedMemberId");
		String verifiedPurpose = (String) session.getAttribute("verifiedPurpose");

		MemberService memberService = null;
		String nextPage = null;

		switch (command) {

		case "/signup_form.mem":					// 회원가입 양식

			nextPage = generateView("signup_form");

			break;

		case "/id_check.mem":						// 아이디 중복 확인

			memberService = new MemberService(new MemberDao());
			memberService.checkId(request, response);

			nextPage = generateView("signup_form");

			break;

		case "/signup_confirm.mem":					// 회원가입 확인

			memberService = new MemberService(new MemberDao());
			int resultForSignup = memberService.signup(request, response);

			if (resultForSignup > 0) {
				nextPage = generateView("signup_ok");

			} else {
				nextPage = generateView("signup_ng");

			}

			break;

		case "/signin_form.mem":					// 로그인 양식

			nextPage = generateView("signin_form");

			break;

		case "/signin_confirm.mem":					// 로그인 확인

			memberService = new MemberService(new MemberDao());
			MemberDto signinedMemberDto = memberService.signin(request, response);

			if (signinedMemberDto != null) {
				System.out.println("[MemberController] SIGNIN SUCCESS");

				session.setAttribute("signinedMemberId", signinedMemberDto.getMemId());
				session.setMaxInactiveInterval(60 * 30);

				nextPage = generateView("signin_ok");

			} else {
				System.out.println("[MemberController] SIGNIN FAIL");

				nextPage = generateView("signin_ng");

			}

			break;

		case "/signout_confirm.mem":				// 로그아웃 → 홈

			session.invalidate();
			request.setAttribute("message", "로그아웃 되었습니다.");

			nextPage = "/index.jsp";

			break;

		case "/verify_form.mem":					// 비밀번호 재인증 양식

			if (signinedMemberId == null) {
				request.setAttribute("message", "로그인이 필요합니다.");
				nextPage = generateView("signin_form");

			} else {
				nextPage = generateView("verify_form");

			}

			break;

		case "/verify_confirm.mem":					// 비밀번호 재인증 확인

			if (signinedMemberId == null) {
				request.setAttribute("message", "로그인이 필요합니다.");
				nextPage = generateView("signin_form");

			} else {
				memberService = new MemberService(new MemberDao());
				boolean isVerified = memberService.verifyPassword(request, response);
				String purpose = request.getParameter("purpose");

				if (isVerified) {
					session.setAttribute("verifiedPurpose", purpose);

					if (purpose.equals("modify")) {
						nextPage = "/modify_form.mem";

					} else {
						nextPage = "/delete_form.mem";

					}

				} else {
					nextPage = generateView("verify_form");

				}

			}

			break;

		case "/modify_form.mem":					// 회원정보 수정 양식

			if (signinedMemberId == null) {
				request.setAttribute("message", "로그인이 필요합니다.");
				nextPage = generateView("signin_form");

			} else if (!"modify".equals(verifiedPurpose)) {
				request.setAttribute("message", "현재 비밀번호를 먼저 확인해주세요.");
				nextPage = "/verify_form.mem?purpose=modify";

			} else {
				memberService = new MemberService(new MemberDao());
				memberService.selectMember(request, response);

				nextPage = generateView("modify_form");

			}

			break;

		case "/modify_confirm.mem":					// 회원정보 수정 확인

			if (signinedMemberId == null) {
				request.setAttribute("message", "로그인이 필요합니다.");
				nextPage = generateView("signin_form");

			} else if (!"modify".equals(verifiedPurpose)) {
				request.setAttribute("message", "현재 비밀번호를 먼저 확인해주세요.");
				nextPage = "/verify_form.mem?purpose=modify";

			} else {
				memberService = new MemberService(new MemberDao());
				int resultForModify = memberService.modify(request, response);

				if (resultForModify > 0) {
					session.removeAttribute("verifiedPurpose");
					nextPage = generateView("modify_ok");

				} else {
					nextPage = generateView("modify_ng");

				}

			}

			break;

		case "/delete_form.mem":					// 회원탈퇴 확인 양식

			if (signinedMemberId == null) {
				request.setAttribute("message", "로그인이 필요합니다.");
				nextPage = generateView("signin_form");

			} else if (!"delete".equals(verifiedPurpose)) {
				request.setAttribute("message", "현재 비밀번호를 먼저 확인해주세요.");
				nextPage = "/verify_form.mem?purpose=delete";

			} else {
				nextPage = generateView("delete_form");

			}

			break;

		case "/delete_confirm.mem":					// 회원탈퇴 확인

			if (signinedMemberId == null) {
				request.setAttribute("message", "로그인이 필요합니다.");
				nextPage = generateView("signin_form");

			} else if (!"delete".equals(verifiedPurpose)) {
				request.setAttribute("message", "현재 비밀번호를 먼저 확인해주세요.");
				nextPage = "/verify_form.mem?purpose=delete";

			} else {
				memberService = new MemberService(new MemberDao());
				int resultForDelete = memberService.deleteMember(request, response);

				if (resultForDelete > 0) {
					session.invalidate();
					nextPage = generateView("delete_ok");

				} else {
					nextPage = generateView("delete_form");

				}

			}

			break;

		default:

			nextPage = "/index.jsp";

			break;

		}

		RequestDispatcher dispatcher = request.getRequestDispatcher(nextPage);
		dispatcher.forward(request, response);

	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");
		doGet(request, response);
	}

	private String generateView(String viewName) {
		return "view/member/" + viewName + ".jsp";
	}

}
