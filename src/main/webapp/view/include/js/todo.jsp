<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<script>

	// 할 일 추가
	const todoAddForm = () => {
		console.log('todoAddForm() CALLED!!');

		let form = document.todo_add_form;
		if (form.todoContent.value.trim() === '') {
			alert('Input todo!!');
			form.todoContent.focus();

		} else {
			form.submit();

		}

	}

	// 할 일 수정 (수정 버튼을 누른 줄의 입력칸)
	const todoModifyForm = () => {
		console.log('todoModifyForm() CALLED!!');

		let form = document.todo_modify_form;
		if (form.todoContent.value.trim() === '') {
			alert('Input todo!!');
			form.todoContent.focus();

		} else {
			form.submit();

		}

	}

	// 할 일 삭제 확인
	const deleteConfirm = (form) => {
		console.log('deleteConfirm() CALLED!!');

		if (confirm('정말 삭제하시겠습니까?')) {
			form.submit();

		}

	}

</script>
