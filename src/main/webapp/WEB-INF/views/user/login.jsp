<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!-- <link href="/resources/css/loginStyle.css" rel="stylesheet"> -->
<link href="/resources/css/bootstrap.min.css" rel="stylesheet">
<script src="/resources/js/bootstrap.bundle.min.js"></script>
<jsp:include page="../layout/header.jsp" />
	<div class="container-sm p-5">
		<form action="/user/login" method="post">
		<!-- CSRF 토큰 추가 -->
		<input type="hidden" name="${_csrf.parameterName }" value="${_csrf.token }">
			<div class="mb-3">
				<label for="e" class="form-label">Email</label>
				<input type="text" class="form-control" id="e" name="email" placeholder="id@eample.com">
			</div>
			<div class="mb-3">
				<label for="p" class="form-label">Password</label>
				<input type="password" class="form-control" id="p" name="pw" placeholder="passowrd..">
			</div>
			<!-- 로그인 실패시 에러 메시지 출력 -->
			<c:if test="${errMsg ne null }">
				<div class="text-danger p-2">${errMsg } | ${failEmail }</div>
			</c:if>
			
			<button type="submit" class="btn btn-primary">Login</button>
		</form>
	</div>
	
	
<%-- <div class="wrapper">
  <div class="container">
    <div class="sign-in-container">
      <form action="/user/login" method="post">
      <input type="hidden" name="${_csrf.parameterName }" value="${_csrf.token }">
        <h1>Sign In</h1>
        <div class="mb-3">
			<label for="e" class="form-label">Email</label>
			<input type="text" class="form-control" id="e" name="email" placeholder="id@eample.com">
		</div>
		<div class="mb-3">
			<label for="p" class="form-label">Password</label>
			<input type="password" class="form-control" id="p" name="pw" placeholder="passowrd..">
		</div>
        
        <c:if test="${errMsg ne null }">
			<div class="text-danger p-2">${errMsg } | ${failEmail }</div>
		</c:if>
		
        <button type="submit" class="form_btn">Sign In</button>
      </form>
    </div>
  </div>
</div> --%>