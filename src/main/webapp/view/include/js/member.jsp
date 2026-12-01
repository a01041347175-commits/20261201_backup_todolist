<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<script>

	const idCheckForm = () => {
		console.log("idCheckForm() CALLED!!");

		let form = document.signup_form;
		if (form.memId.value === '') {
			alert('Input new member ID!!');
			form.memId.focus();

		} else {
			// 같은 폼을 아이디 중복 확인 URL 로 전송
			form.action = '${pageContext.request.contextPath}/id_check.mem';
			form.submit();

		}

	}

	const signupForm = () => {
		console.log("signupForm() CALLED!!");

		let form = document.signup_form;
		if (form.memId.value === '') {
			alert('Input new member ID!!');
			form.memId.focus();

		} else if (form.memPw.value === '') {
			alert('Input new member PW!!');
			form.memPw.focus();

		} else if (form.memPw.value.length < 4) {
			alert('PW must be at least 4 characters!!');
			form.memPw.focus();

		} else if (form.memPwAgain.value === '') {
			alert('Again Input new member PW!!');
			form.memPwAgain.focus();

		} else if (form.memPw.value !== form.memPwAgain.value) {
			alert('Check member password!!');
			form.memPw.value = '';
			form.memPwAgain.value = '';
			form.memPw.focus();

		} else {
			form.action = '${pageContext.request.contextPath}/signup_confirm.mem';
			form.submit();

		}

	}

	const signinForm = () => {
		console.log("signinForm() CALLED!!");

		let form = document.signin_form;
		if (form.memId.value === '') {
			alert('Input member ID!!');
			form.memId.focus();

		} else if (form.memPw.value === '') {
			alert('Input member PW!!');
			form.memPw.focus();

		} else {
			form.submit();

		}

	}

	const verifyForm = () => {
		console.log("verifyForm() CALLED!!");

		let form = document.verify_form;
		if (form.memPw.value === '') {
			alert('Input current PW!!');
			form.memPw.focus();

		} else {
			form.submit();

		}

	}

	const modifyForm = () => {
		console.log("modifyForm() CALLED!!");

		let form = document.modify_form;
		if (form.memPw.value !== '' && form.memPw.value.length < 4) {
			alert('PW must be at least 4 characters!!');
			form.memPw.focus();

		} else if (form.memPw.value !== form.memPwAgain.value) {
			alert('Check member password!!');
			form.memPw.value = '';
			form.memPwAgain.value = '';
			form.memPw.focus();

		} else {
			form.submit();

		}

	}

	const deleteForm = () => {
		console.log("deleteForm() CALLED!!");

		let form = document.delete_form;
		if (!form.agree.checked) {
			alert('Check the agreement!!');
			form.agree.focus();

		} else if (confirm('정말 탈퇴하시겠습니까?')) {
			form.submit();

		}

	}

</script>
