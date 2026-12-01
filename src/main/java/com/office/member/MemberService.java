package com.office.member;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class MemberService {

	final private MemberDao memberDao;

	public MemberService(MemberDao memberDao) {
		this.memberDao = memberDao;

	}

	// 아이디 중복 확인
	public void checkId(HttpServletRequest request, HttpServletResponse response) {

		String memId = request.getParameter("memId");

		if (isEmpty(memId)) {
			request.setAttribute("message", "아이디를 입력해주세요.");

		} else if (memberDao.isMember(memId)) {
			request.setAttribute("message", "[" + memId + "] 는 이미 사용중인 아이디입니다.");

		} else {
			request.setAttribute("message", "[" + memId + "] 는 사용 가능한 아이디입니다.");

		}

	}

	// 회원가입 (메일 · 연락처는 선택)
	public int signup(HttpServletRequest request, HttpServletResponse response) {

		String memId = request.getParameter("memId");
		String memPw = request.getParameter("memPw");
		String memPwAgain = request.getParameter("memPwAgain");
		String memMail = request.getParameter("memMail");
		String memPhone = request.getParameter("memPhone");

		// 1. 입력값 검사 (ID · PW)
		if (isEmpty(memId) || isEmpty(memPw)) {
			request.setAttribute("message", "아이디와 비밀번호를 입력해주세요.");
			return 0;

		}

		if (memId.length() > 20) {
			request.setAttribute("message", "아이디는 20자 이하로 입력해주세요.");
			return 0;

		}

		if (memPw.length() < 4 || memPw.length() > 20) {
			request.setAttribute("message", "비밀번호는 4~20자로 입력해주세요.");
			return 0;

		}

		if (!memPw.equals(memPwAgain)) {
			request.setAttribute("message", "비밀번호 확인이 일치하지 않습니다.");
			return 0;

		}

		// 2. ID 중복 체크
		if (memberDao.isMember(memId)) {
			request.setAttribute("message", "[" + memId + "] 는 이미 사용중인 아이디입니다.");
			return 0;

		}

		// 3. 회원가입 (비어 있는 메일 · 연락처는 null 로 저장)
		int result = memberDao.insertNewMember(new MemberDto(memId, memPw, emptyToNull(memMail), emptyToNull(memPhone)));

		if (result > 0) {
			System.out.println("[MemberService] SIGNUP SUCCESS");

		} else {
			System.out.println("[MemberService] SIGNUP FAIL");
			request.setAttribute("message", "회원가입에 실패했습니다.");

		}

		return result;

	}

	// 로그인
	public MemberDto signin(HttpServletRequest request, HttpServletResponse response) {

		String memId = request.getParameter("memId");
		String memPw = request.getParameter("memPw");

		if (isEmpty(memId) || isEmpty(memPw)) {
			request.setAttribute("message", "아이디와 비밀번호를 입력해주세요.");
			return null;

		}

		MemberDto selectedMemberDto = memberDao.selectMemberByMemId(memId);

		if (selectedMemberDto != null && selectedMemberDto.getMemPw().equals(memPw)) {
			System.out.println("[MemberService] SIGNIN SUCCESS");

			return selectedMemberDto;

		}

		System.out.println("[MemberService] SIGNIN FAIL");
		request.setAttribute("message", "아이디 또는 비밀번호를 확인해주세요.");

		return null;

	}

	// 비밀번호 재인증 (회원정보 수정 / 회원탈퇴 전)
	public boolean verifyPassword(HttpServletRequest request, HttpServletResponse response) {

		String signinedMemberId = (String) request.getSession().getAttribute("signinedMemberId");
		String memPw = request.getParameter("memPw");
		String purpose = request.getParameter("purpose");

		if (!"modify".equals(purpose) && !"delete".equals(purpose)) {
			request.setAttribute("message", "잘못된 요청입니다.");
			return false;

		}

		if (isEmpty(memPw)) {
			request.setAttribute("message", "현재 비밀번호를 입력해주세요.");
			return false;

		}

		MemberDto selectedMemberDto = memberDao.selectMemberByMemId(signinedMemberId);

		if (selectedMemberDto != null && selectedMemberDto.getMemPw().equals(memPw)) {
			System.out.println("[MemberService] VERIFY SUCCESS");

			return true;

		}

		System.out.println("[MemberService] VERIFY FAIL");
		request.setAttribute("message", "비밀번호가 일치하지 않습니다.");

		return false;

	}

	// 회원정보 조회 (수정 폼)
	public void selectMember(HttpServletRequest request, HttpServletResponse response) {

		String signinedMemberId = (String) request.getSession().getAttribute("signinedMemberId");

		MemberDto memberDto = memberDao.selectMemberByMemId(signinedMemberId);

		request.setAttribute("memberDto", memberDto);

	}

	// 회원정보 수정 (PW · MAIL · PHONE, 새 비밀번호를 비우면 기존 비밀번호 유지)
	public int modify(HttpServletRequest request, HttpServletResponse response) {

		String signinedMemberId = (String) request.getSession().getAttribute("signinedMemberId");
		String memPw = request.getParameter("memPw");
		String memPwAgain = request.getParameter("memPwAgain");
		String memMail = request.getParameter("memMail");
		String memPhone = request.getParameter("memPhone");

		MemberDto memberDto = new MemberDto(signinedMemberId, memPw, emptyToNull(memMail), emptyToNull(memPhone));
		int result = 0;

		if (isEmpty(memPw)) {
			// 새 비밀번호를 입력하지 않으면 메일 · 연락처만 수정
			result = memberDao.updateContact(memberDto);

		} else {

			if (memPw.length() < 4 || memPw.length() > 20) {
				request.setAttribute("message", "비밀번호는 4~20자로 입력해주세요.");
				return 0;

			}

			if (!memPw.equals(memPwAgain)) {
				request.setAttribute("message", "비밀번호 확인이 일치하지 않습니다.");
				return 0;

			}

			result = memberDao.updateMember(memberDto);

		}

		if (result > 0) {
			System.out.println("[MemberService] MODIFY SUCCESS");
			request.setAttribute("message", "회원정보가 수정되었습니다.");

		} else {
			System.out.println("[MemberService] MODIFY FAIL");
			request.setAttribute("message", "회원정보 수정에 실패했습니다.");

		}

		return result;

	}

	// 회원탈퇴
	public int deleteMember(HttpServletRequest request, HttpServletResponse response) {

		String signinedMemberId = (String) request.getSession().getAttribute("signinedMemberId");
		String agree = request.getParameter("agree");

		if (!"Y".equals(agree)) {
			request.setAttribute("message", "탈퇴 안내를 확인하고 체크해주세요.");
			return 0;

		}

		int result = memberDao.deleteMember(signinedMemberId);

		if (result > 0) {
			System.out.println("[MemberService] DELETE SUCCESS");
			request.setAttribute("message", "회원탈퇴가 완료되었습니다.");

		} else {
			System.out.println("[MemberService] DELETE FAIL");
			request.setAttribute("message", "회원탈퇴에 실패했습니다.");

		}

		return result;

	}

	private boolean isEmpty(String value) {
		return value == null || value.trim().equals("");
	}

	// 비어 있으면 null (메일 · 연락처 선택 항목)
	private String emptyToNull(String value) {
		return isEmpty(value) ? null : value.trim();
	}

}
