package com.office.todo;

public class TodoDto {

	private int todoNo;
	private String memId;
	private String todoContent;
	private int todoChecked;		// 0 미완료 / 1 완료
	private String todoRegDate;
	private String todoModDate;

	public TodoDto() { }

	public TodoDto(int todoNo, String memId, String todoContent,
			int todoChecked, String todoRegDate, String todoModDate) {
		this.todoNo = todoNo;
		this.memId = memId;
		this.todoContent = todoContent;
		this.todoChecked = todoChecked;
		this.todoRegDate = todoRegDate;
		this.todoModDate = todoModDate;
	}

	public TodoDto(String memId, String todoContent) {
		this.memId = memId;
		this.todoContent = todoContent;
	}

	public int getTodoNo() {
		return todoNo;
	}

	public void setTodoNo(int todoNo) {
		this.todoNo = todoNo;
	}

	public String getMemId() {
		return memId;
	}

	public void setMemId(String memId) {
		this.memId = memId;
	}

	public String getTodoContent() {
		return todoContent;
	}

	public void setTodoContent(String todoContent) {
		this.todoContent = todoContent;
	}

	public int getTodoChecked() {
		return todoChecked;
	}

	public void setTodoChecked(int todoChecked) {
		this.todoChecked = todoChecked;
	}

	public String getTodoRegDate() {
		return todoRegDate;
	}

	public void setTodoRegDate(String todoRegDate) {
		this.todoRegDate = todoRegDate;
	}

	public String getTodoModDate() {
		return todoModDate;
	}

	public void setTodoModDate(String todoModDate) {
		this.todoModDate = todoModDate;
	}

}
