<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<jsp:include page="../layout/header.jsp" />
	<div class="container-sm p-5">
		<h3>Modify Page</h3>
		
		<c:set value="${boardFileDTO.board }" var="board" />
		
		<form action="/board/update" method="post" enctype="multipart/form-data">
		<!-- CSRF 토큰 추가 -->
			<input type="hidden" name="${_csrf.parameterName }" value="${_csrf.token }">
			<div class="mb-3">
				<label for="b" class="form-label">No</label>
				<input type="text" class="form-control" id="b" name="bno" value="${board.bno }" readonly>
			</div>
			<div class="mb-3">
				<label for="t" class="form-label">Title</label>
				<input type="text" class="form-control" id="t" name="title" value="${board.title }">
			</div>
			<div class="mb-3">
				<label for="w" class="form-label">Writer</label>
				<input type="text" class="form-control" id="w" name="writer" value="${board.writer }" readonly>
			</div>
			<div class="mb-3">
				<label for="r" class="form-label">regDate</label>
				<input type="text" class="form-control" id="r" name="regDate" value="${board.regDate }" readonly>
			</div>
			<div class="mb-3">
				<label for="rc" class="form-label">readCount</label>
				<input type="text" class="form-control" id="rc" name="readCount" value="${board.readCount }" readonly>
			</div>
			<div class="mb-3">
				<label for="c" class="form-label">Content</label>
				<textarea class="form-control" id="c" name="content" rows="3">${board.content } </textarea>
			</div>
			
			<!-- file 출력 -->
		<div class="mb-3">
		  <ul class="list-group list-group-flush">
			<!-- 파일의 갯수만큼 li가 반복 type = 1 이면 그림을 표시, 아니면 파일모양(다운로드 가능)으로 표시 -->
			<c:forEach items="${boardFileDTO.flist }" var="fvo">
			  <li class="list-group-item">
			  	<c:choose>
			  	  <c:when test="${fvo.fileType > 0 }">
			  	  	<!-- 그림 파일 -->
			  	  	<div>
			  	  		<img alt="" src="/upload/${fvo.saveDir }/${fvo.uuid}_${fvo.fileName}">
			  	  	</div>
			  	  </c:when>
			  	  <c:otherwise>
			  	  	<!-- 일반 파일 : 다운로드 가능 -->
			  	  	<a href="/upload/${fvo.saveDir }/${fvo.uuid}_${fvo.fileName}" download="${fvo.fileName} }">
			  	  	  <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" fill="currentColor" class="bi bi-box-arrow-down" viewBox="0 0 16 16">
					    <path fill-rule="evenodd" d="M3.5 10a.5.5 0 0 1-.5-.5v-8a.5.5 0 0 1 .5-.5h9a.5.5 0 0 1 .5.5v8a.5.5 0 0 1-.5.5h-2a.5.5 0 0 0 0 1h2A1.5 1.5 0 0 0 14 9.5v-8A1.5 1.5 0 0 0 12.5 0h-9A1.5 1.5 0 0 0 2 1.5v8A1.5 1.5 0 0 0 3.5 11h2a.5.5 0 0 0 0-1z"/>
					    <path fill-rule="evenodd" d="M7.646 15.854a.5.5 0 0 0 .708 0l3-3a.5.5 0 0 0-.708-.708L8.5 14.293V5.5a.5.5 0 0 0-1 0v8.793l-2.146-2.147a.5.5 0 0 0-.708.708z"/>
					  </svg>
			  	  	</a>
			  	  </c:otherwise>
			  	</c:choose>
			  	<div class="mb-3">
			  		<div class="fw-bold">${fvo.fileName }</div>
			  	</div>
			  	<span class="badge text-bg-primary">${fvo.regDate } / ${fvo.fileSize }Bytes</span>
			  	<button type="button" data-uuid="${fvo.uuid }" class="btn btn-danger btn-sm file-x"> X </button>
			  </li>
			</c:forEach>
		  </ul>
		</div>
		
		<!-- 첨부파일 업로드 라인 -->
		<div class="mb-3">
			<label for="file" class="form-label"></label>
			<!-- multiple : 한번에 여러개 선택 가능 -->
			<input type="file" class="form-control" id="file" name="files" multiple="multiple" style="display: none">
			<button type="button" class="btn btn-outline-dark" id="trigger">파일 첨부</button>
		</div>
		
		<!-- 파일 목록 라인 -->
		<div class="mb-3" id="fileZone"></div>
		
		<button type="submit" class="btn btn-success" id="regBtn">update</button>
		<a href="/board/detail?bno=${board.bno }"><button type="button" class="btn btn-primary">cancel</button></a>
		</form>
		<script type="text/javascript" src="/resources/js/boardRegisterFile.js"></script>
		<script type="text/javascript" src="/resources/js/boardModify.js"></script>
	</div>
<jsp:include page="../layout/footer.jsp" />