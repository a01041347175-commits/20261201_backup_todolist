package com.office.todo;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.office.DatabaseInfo;

public class TodoDao implements DatabaseInfo {

	// 내 할 일 목록 (등록 순 : 추가한 할 일이 아래에 붙음)
	public List<TodoDto> selectTodos(String id) {

		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		List<TodoDto> todoDtos = new ArrayList<TodoDto>();

		try {
			// 1. 드라이버 로드 in 메모리
			Class.forName(DRIVER);

			// 2. 다리 연결 : 커넥션
			conn = DriverManager.getConnection(URL, USERNAME, PASSWORD);

			// 3. 작업 지시서 작성 : SQL문
			String sql =  "select "
						+ 	"todoNo, memId, todoContent, todoChecked, todoRegDate, todoModDate "
						+ "from tbl_todo "
						+ "where memId = ? "
						+ "order by todoNo";

			// 4. 일꾼 생성 : preparedStatement
			pstmt = conn.prepareStatement(sql);

			// 5. 데이터 주입 : 일꾼 에게
			pstmt.setString(1, id);

			// 6. 작업 지시
			rs = pstmt.executeQuery();

			// 7. 데이터 추출
			while (rs.next()) {
				int todoNo = rs.getInt("todoNo");
				String memId = rs.getString("memId");
				String todoContent = rs.getString("todoContent");
				int todoChecked = rs.getInt("todoChecked");
				String todoRegDate = rs.getString("todoRegDate");
				String todoModDate = rs.getString("todoModDate");

				TodoDto dto = new TodoDto(todoNo, memId, todoContent, todoChecked, todoRegDate, todoModDate);
				todoDtos.add(dto);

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

		return todoDtos;

	}

	// 할 일 추가
	public int insertTodo(TodoDto todoDto) {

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
						+ 	"tbl_todo(memId, todoContent) "
						+ "values(?, ?)";

			// 4. 일꾼 생성 : preparedStatement
			pstmt = conn.prepareStatement(sql);

			// 5. 데이터 주입 : 일꾼 에게
			pstmt.setString(1, todoDto.getMemId());
			pstmt.setString(2, todoDto.getTodoContent());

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

	// 완료 체크 / 해제 (본인 할 일만)
	public int updateTodoChecked(int no, int checked, String id) {

		Connection conn = null;
		PreparedStatement pstmt = null;
		int result = 0;

		try {
			// 1. 드라이버 로드 in 메모리
			Class.forName(DRIVER);

			// 2. 다리 연결 : 커넥션
			conn = DriverManager.getConnection(URL, USERNAME, PASSWORD);

			// 3. 작업 지시서 작성 : SQL문
			String sql = "update tbl_todo set todoChecked = ? where todoNo = ? and memId = ?";

			// 4. 일꾼 생성 : preparedStatement
			pstmt = conn.prepareStatement(sql);

			// 5. 데이터 주입 : 일꾼 에게
			pstmt.setInt(1, checked);
			pstmt.setInt(2, no);
			pstmt.setString(3, id);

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

	// 할 일 내용 수정 (본인 할 일만)
	public int updateTodoContent(int no, String content, String id) {

		Connection conn = null;
		PreparedStatement pstmt = null;
		int result = 0;

		try {
			// 1. 드라이버 로드 in 메모리
			Class.forName(DRIVER);

			// 2. 다리 연결 : 커넥션
			conn = DriverManager.getConnection(URL, USERNAME, PASSWORD);

			// 3. 작업 지시서 작성 : SQL문
			String sql = "update tbl_todo set todoContent = ? where todoNo = ? and memId = ?";

			// 4. 일꾼 생성 : preparedStatement
			pstmt = conn.prepareStatement(sql);

			// 5. 데이터 주입 : 일꾼 에게
			pstmt.setString(1, content);
			pstmt.setInt(2, no);
			pstmt.setString(3, id);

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

	// 할 일 삭제 (본인 할 일만)
	public int deleteTodo(int no, String id) {

		Connection conn = null;
		PreparedStatement pstmt = null;
		int result = 0;

		try {
			// 1. 드라이버 로드 in 메모리
			Class.forName(DRIVER);

			// 2. 다리 연결 : 커넥션
			conn = DriverManager.getConnection(URL, USERNAME, PASSWORD);

			// 3. 작업 지시서 작성 : SQL문
			String sql = "delete from tbl_todo where todoNo = ? and memId = ?";

			// 4. 일꾼 생성 : preparedStatement
			pstmt = conn.prepareStatement(sql);

			// 5. 데이터 주입 : 일꾼 에게
			pstmt.setInt(1, no);
			pstmt.setString(2, id);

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

}
