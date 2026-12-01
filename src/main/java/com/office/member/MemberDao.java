package com.office.member;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.office.DatabaseInfo;

public class MemberDao implements DatabaseInfo {

	public boolean isMember(String memId) {

		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		int result = 0;

		try {
			// 1. 드라이버 로드 in 메모리
			Class.forName(DRIVER);

			// 2. 다리 연결 : 커넥션
			conn = DriverManager.getConnection(URL, USERNAME, PASSWORD);

			// 3. 작업 지시서 작성 : SQL문
			String sql = "select count(*) cnt from tbl_member where memId = ?";

			// 4. 일꾼 생성 : preparedStatement
			pstmt = conn.prepareStatement(sql);

			// 5. 데이터 주입 : 일꾼 에게
			pstmt.setString(1, memId);

			// 6. 작업 지시
			rs = pstmt.executeQuery();

			// 7. 데이터 추출
			while (rs.next()) {
				result = rs.getInt("cnt");

			}

		} catch (Exception e) {
			e.printStackTrace();

		} finally {

			// 8. 외부 자원 해제
			try {
				if (rs != null) 	rs.close();
				if (pstmt != null) 	pstmt.close();
				if (conn != null) 	conn.close();

			} catch (Exception e2) {
				e2.printStackTrace();

			}

		}

		return result > 0 ? true : false;

	}

	public int insertNewMember(MemberDto memberDto) {

		Connection conn = null;
		PreparedStatement pstmt = null;
		int result = 0;

		try {
			// 1. 드라이버 로드 in 메모리
			Class.forName(DRIVER);

			// 2. 다리 연결 : 커넥션
			conn = DriverManager.getConnection(URL, USERNAME, PASSWORD);

			// 3. 작업 지시서 작성 : SQL문
			String sql =  "insert into "
						+ 	"tbl_member("
						+ 		"memId, "
						+ 		"memPw, "
						+ 		"memMail, "
						+ 		"memPhone) "
						+ "values(?, ?, ?, ?)";

			// 4. 일꾼 생성 : preparedStatement
			pstmt = conn.prepareStatement(sql);

			// 5. 데이터 주입 : 일꾼 에게
			pstmt.setString(1, memberDto.getMemId());
			pstmt.setString(2, memberDto.getMemPw());
			pstmt.setString(3, memberDto.getMemMail());
			pstmt.setString(4, memberDto.getMemPhone());

			// 6. 작업 지시
			result = pstmt.executeUpdate();

		} catch (Exception e) {
			e.printStackTrace();

		} finally {

			// 8. 외부 자원 해제
			try {
				if (pstmt != null) 	pstmt.close();
				if (conn != null) 	conn.close();

			} catch (Exception e2) {
				e2.printStackTrace();

			}

		}

		return result;

	}

	public MemberDto selectMemberByMemId(String id) {

		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		List<MemberDto> memberDtos = new ArrayList<MemberDto>();

		try {
			// 1. 드라이버 로드 in 메모리
			Class.forName(DRIVER);

			// 2. 다리 연결 : 커넥션
			conn = DriverManager.getConnection(URL, USERNAME, PASSWORD);

			// 3. 작업 지시서 작성 : SQL문
			String sql =  "select "
						+ 	"* "
						+ "from "
						+ 	"tbl_member "
						+ "where "
						+ 	"memId = ?";

			// 4. 일꾼 생성 : preparedStatement
			pstmt = conn.prepareStatement(sql);

			// 5. 데이터 주입 : 일꾼 에게
			pstmt.setString(1, id);

			// 6. 작업 지시
			rs = pstmt.executeQuery();

			// 7. 데이터 추출
			while (rs.next()) {
				int memNo = rs.getInt("memNo");
				String memId = rs.getString("memId");
				String memPw = rs.getString("memPw");
				String memMail = rs.getString("memMail");
				String memPhone = rs.getString("memPhone");
				String memRegDate = rs.getString("memRegDate");
				String memModDate = rs.getString("memModDate");

				MemberDto dto = new MemberDto(memNo, memId, memPw, memMail, memPhone, memRegDate, memModDate);
				memberDtos.add(dto);

			}

		} catch (Exception e) {
			e.printStackTrace();

		} finally {

			// 8. 외부 자원 해제
			try {
				if (rs != null) 	rs.close();
				if (pstmt != null) 	pstmt.close();
				if (conn != null) 	conn.close();

			} catch (Exception e2) {
				e2.printStackTrace();

			}

		}

		return memberDtos.size() > 0 ? memberDtos.get(0) : null;

	}

	// 비밀번호 포함 수정
	public int updateMember(MemberDto memberDto) {

		Connection conn = null;
		PreparedStatement pstmt = null;
		int result = 0;

		try {
			// 1. 드라이버 로드 in 메모리
			Class.forName(DRIVER);

			// 2. 다리 연결 : 커넥션
			conn = DriverManager.getConnection(URL, USERNAME, PASSWORD);

			// 3. 작업 지시서 작성 : SQL문
			String sql =  "update tbl_member "
						+ "set "
						+ 	"memPw = ?, "
						+ 	"memMail = ?, "
						+ 	"memPhone = ? "
						+ "where "
						+ 	"memId = ?";

			// 4. 일꾼 생성 : preparedStatement
			pstmt = conn.prepareStatement(sql);

			// 5. 데이터 주입 : 일꾼 에게
			pstmt.setString(1, memberDto.getMemPw());
			pstmt.setString(2, memberDto.getMemMail());
			pstmt.setString(3, memberDto.getMemPhone());
			pstmt.setString(4, memberDto.getMemId());

			// 6. 작업 지시
			result = pstmt.executeUpdate();

		} catch (Exception e) {
			e.printStackTrace();

		} finally {

			// 8. 외부 자원 해제
			try {
				if (pstmt != null) 	pstmt.close();
				if (conn != null) 	conn.close();

			} catch (Exception e2) {
				e2.printStackTrace();

			}

		}

		return result;

	}

	// 비밀번호 유지, 메일/연락처만 수정
	public int updateContact(MemberDto memberDto) {

		Connection conn = null;
		PreparedStatement pstmt = null;
		int result = 0;

		try {
			// 1. 드라이버 로드 in 메모리
			Class.forName(DRIVER);

			// 2. 다리 연결 : 커넥션
			conn = DriverManager.getConnection(URL, USERNAME, PASSWORD);

			// 3. 작업 지시서 작성 : SQL문
			String sql =  "update tbl_member "
						+ "set "
						+ 	"memMail = ?, "
						+ 	"memPhone = ? "
						+ "where "
						+ 	"memId = ?";

			// 4. 일꾼 생성 : preparedStatement
			pstmt = conn.prepareStatement(sql);

			// 5. 데이터 주입 : 일꾼 에게
			pstmt.setString(1, memberDto.getMemMail());
			pstmt.setString(2, memberDto.getMemPhone());
			pstmt.setString(3, memberDto.getMemId());

			// 6. 작업 지시
			result = pstmt.executeUpdate();

		} catch (Exception e) {
			e.printStackTrace();

		} finally {

			// 8. 외부 자원 해제
			try {
				if (pstmt != null) 	pstmt.close();
				if (conn != null) 	conn.close();

			} catch (Exception e2) {
				e2.printStackTrace();

			}

		}

		return result;

	}

	// 회원탈퇴 : 자식 데이터부터 순서대로 삭제 후 마지막에 회원 삭제
	// 회원탈퇴 : 회원의 메모 · 할 일 · 일기 · 예약을 먼저 삭제하고 마지막에 회원 삭제
	public int deleteMember(String memId) {

		Connection conn = null;
		PreparedStatement pstmt = null;
		int result = 0;

		try {
			// 1. 드라이버 로드 in 메모리
			Class.forName(DRIVER);

			// 2. 다리 연결 : 커넥션
			conn = DriverManager.getConnection(URL, USERNAME, PASSWORD);

			// 3-1. 회원의 데이터 삭제 (메모, 할 일, 일기, 예약)
			String[] sqls = {
					"delete from tbl_memo where memId = ?",
					"delete from tbl_todo where memId = ?",
					"delete from tbl_diary where memId = ?",
					"delete from tbl_reservation where memId = ?"
			};

			for (int i = 0; i < sqls.length; i++) {
				// 4. 일꾼 생성 → 5. 데이터 주입 → 6. 작업 지시
				pstmt = conn.prepareStatement(sqls[i]);
				pstmt.setString(1, memId);
				pstmt.executeUpdate();
				pstmt.close();

			}

			// 3-2. 마지막으로 회원 삭제
			String sql = "delete from tbl_member where memId = ?";
			pstmt = conn.prepareStatement(sql);
			pstmt.setString(1, memId);
			result = pstmt.executeUpdate();

		} catch (Exception e) {
			e.printStackTrace();

		} finally {

			// 8. 외부 자원 해제
			try {
				if (pstmt != null) 	pstmt.close();
				if (conn != null) 	conn.close();

			} catch (Exception e2) {
				e2.printStackTrace();

			}

		}

		return result;

	}

}
