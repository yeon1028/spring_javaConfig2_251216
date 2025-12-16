<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<link href="/resources/css/bootstrap.min.css" rel="stylesheet">
<script src="/resources/js/bootstrap.bundle.min.js"></script>
<jsp:include page="../layout/header.jsp" />
	<div class="container-sm p-5">
		<h3>User Join Page</h3>
		<form action="/user/insert" method="post" id="joinForm">
		<!-- CSRF 토큰 추가 -->
			<input type="hidden" name="${_csrf.parameterName }" value="${_csrf.token }">
			
			<div class="mb-3">
				<label for="e" class="form-label">Email</label>
				<div class="input-group">
				  <input type="text" class="form-control" id="e" name="email" placeholder="id@example.com" required>
				  <button type="button" class="btn btn-outline-secondary" id="eb">중복 확인</button>
				</div>
				<span id="idCheck" class="form-text text-danger"></span>
			</div>
			
			<div class="mb-3">
				<label for="p" class="form-label">Password</label>
				<input type="password" class="form-control" id="p" name="pw" placeholder="영어, 숫자 포함 6자 이상" required>
				<span id="pwCheck" class="form-text text-danger"></span>			
			</div>
			
			<div class="mb-3">
				<label for="n" class="form-label">NickName</label>
				<input type="text" class="form-control" id="n" name="nickName" placeholder="Nickname.." required>
			</div>
			
			<button type="submit" class="btn btn-primary">Join</button>
		</form>
	</div>
	
<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
<script>
$(document).ready(function() {
	let emailChecked = false;
	let emailAvailable = false;

	const csrfHeader = $("meta[name='_csrf_header']").attr('content');
    const csrfToken = $("meta[name='_csrf']").attr('content');
	
	$('#e').on('change', function(){
		emailChecked = false;
		emailAvailable = false;
		$('idCheck').text('').removeClass('text-success text-danger');
	});

	$('#eb').on('click', function(){
		let email = $('#e').val();
		if(email === ''){
			$('#idCheck').text('Email을 입력해주세요.').addClass('text-danger');
			return;
		}

		$.ajax({
			type: 'POST',
			url: '/user/checkEmail',
			contentType: 'text/plain; charset=UTF-8',
			data: email,
			beforeSend: function(xhr) {
				xhr.setRequestHeader(csrfHeader, csrfToken);
			},
			success: function(result) {
				emailChecked = true;
				$('#idCheck').removeClass('text-success text-danger');
				if(result === 'duplicated') {
					$('#idCheck').text('이미 사용 중인 Email입니다.').addClass('text-danger');
					emailAvailable = false;
				} else if(result === 'available') {
					$('#idCheck').text('사용 가능한 Email입니다.').addClass('text-success');
					emailAvailable = true;
				}
			}
		});
	});



})









</script>

