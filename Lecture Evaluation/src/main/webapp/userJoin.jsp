<%@page import="user.UserDAO"%>
<%@page import="java.io.PrintWriter"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
<title>수강신청 웹 사이트</title>
<style>
footer {
   position: fixed;
   bottom: 0;
   left: 0;
   width: 100%;
   background-color: #343a40;
   color: #ffffff;
   padding: 1rem;
}
</style>
</head>
<body>
<%
	String userid = null;
if(session.getAttribute("userid")!=null){
	userid = (String) session.getAttribute("userid");
}
if(userid != null){
	PrintWriter script = response.getWriter();
	script.println("<script>");
	script.println("alert('로그인이 된 상태입니다.')");
	script.println("location.href = 'index.jsp';");
	script.println("</script>");
	script.close();
	return;
}
 %>
	<nav class="navbar navbar-expand-lg navbar-light bg-light">
		<a class = "navbar-brand" href="enrol.jsp">인하 문화센터</a>
		<img src="img/Maple.jpg" alt="Maple" width="50" height="50">
		<button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbar">
			<span class="navbar-toggler-icon"></span>
		</button>
		<div id="navbar" class="collapse navbar-collapse">
			<ul class="navbar-nav mr-auto">
				<li class="nav-item active">
					<a class="nav-link" href="enrol.jsp">메인</a>
				</li>
				<li class="nav-item active">
					<a class="nav-link" href="enrol.jsp">강좌 목록</a>
				</li>
				<li class="nav-item active">
					<a class="nav-link" href="index.jsp">강사 평가</a>
				</li>

				<li class="nav-item dropdown">
					<a class="nav-link dropdown-toggle" id="dropdown" data-toggle="dropdown">
						회원 관리
					</a>
					<div class="dropdown-menu" aria-labelledby="dropdown">
					<%
						if(userid == null){
					%>
						<a class="dropdown-item" href="userLogin.jsp">로그인</a>
						<a class="dropdown-item" href="userJoin.jsp">회원가입</a>
					<%
						} else{
					%>											
						<a class="dropdown-item" href="cartList.jsp">장바구니</a>
						<a class="dropdown-item" href="sugangList.jsp">수강목록</a>
						<a class="dropdown-item" href="userLogout.jsp">로그아웃</a>
					<%
						}
					%>
					
					</div>
				</li>
			</ul>
			<form action = "./index.jsp" method="get" class="form-inline my-2 my-lg-0">
				<input type = "text" name="search" class="form-control mr-sm-2" type="search" placeholder="내용을 입력하세요." aria-label="Search">
				<button class="btn btn-outline-success my-2 my-sm-0" type="submit">검색</button>
			</form>
		</div>
	</nav>
	
	<section class="container mt-3" style="max-width: 560px;">
		<form method="post" action="./userRegisterAction.jsp">
			<div class="form-group">
				<label>아이디</label>
				<input type="text" name="userid" class="form-control">					
			</div>
			<div class="form-group">
				<label>비밀번호</label>
				<input type="password" name="userpw" class="form-control">
			</div>
			<div class="form-group">
				<label>이메일</label>
				<input type="email" name="useremail" class="form-control">
			</div>			
			<button type="submit" class="btn btn-primary">회원가입</button>
		</form>
	</section>
	
	
	
	
	
<footer class="bg-dark p-5 text-center">
   &copy; 2023 함준서. All Rights Reserved.
</footer>
<!-- Bootstrap CSS -->
<link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
<!-- jQuery -->
<script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>

<!-- Bootstrap JavaScript -->
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>

</body>
</html>