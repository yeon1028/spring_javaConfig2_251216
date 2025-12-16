<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    <%@ taglib uri="http://www.springframework.org/security/tags" prefix="sec" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<sec:csrfMetaTags/>
<meta name="_csrf" content="CSRF_TOKEN_VALUE">
<meta name="_csrf_header" content="X-CSRF-TOKEN">
<title>Insert title here</title>
<link href="/resources/css/headerStyle.css" rel="stylesheet">
<!-- <script src="/resources/js/bootstrap.bundle.min.js"></script> -->
</head>
<body>
 <div class="header-container">
 	<div class="navbar-left">
   		<ul class="header-list">
     	  <li class="header-item">
       		<a class="header-link" href="/board/register">Board Register</a>
     	  </li>
     	  <li class="header-item">
       		<a class="header-link" href="/board/list">Board List</a>
     	  </li>
   		</ul>
 	</div>
     	  
	<a class="header-logo" href="/">Spring</a>
    
    <div class="navbar-right">
      <ul class="header-list">
        <sec:authorize access="isAnonymous()">
	      <li class="header-item">
	        <a class="header-link" href="/user/register">Join</a>
	      </li>
	      <li class="header-item">
	        <a class="header-link" href="/user/login">Login</a>
	      </li>
        </sec:authorize>
     
	    <sec:authorize access="isAuthenticated()">
	    <!-- access="isAuthenticated()" : 인증이 되어야만 허용 -->
	    <!-- 인증 후 (인증객체가 있는 상황) 객체 가져오기 => 현재 로그인 정보 : principal -->
	    <sec:authentication property="principal" var="pri"/>
		  <li class="header-item">
		    <form action="/user/logout" method="post" id="logoutForm">
		    <!-- CSRF 토큰 추가 -->
			  <input type="hidden" name="${_csrf.parameterName }" value="${_csrf.token }">
		      <a class="header-link" id="logoutLink" href="">Logout</a>	      
		    </form>
		  </li>
		  
		  <li class="header-item">
		    <a class="header-link" href="/user/modify">(${pri.username }) Modify</a>
		  </li>
		  
		  <c:if test="${pri.userVO.authList.stream().anyMatch(authVO -> authVO.auth.equals('ROLE_ADMIN')).get() }">
		    <li class="header-item">
		      <a class="header-link" href="/user/list">UserList(ADMIN)</a>
		    </li>      
		  </c:if>
		  
	    </sec:authorize>
      </ul>
    </div>
     
</div>

<script type="text/javascript">
document.getElementById('logoutLink').addEventListener('click', (e)=>{
    e.preventDefault()  // 기존 a태그의 링크를 없애는 역할
    document.getElementById('logoutForm').submit();
});
</script>
</body>
