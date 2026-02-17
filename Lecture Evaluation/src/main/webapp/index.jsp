<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import ="java.io.PrintWriter" %>
<%@ page import ="user.UserDAO" %>   
<%@ page import ="evaluation.EvaluationDTO" %>
<%@ page import ="evaluation.EvaluationDAO" %>
<%@ page import ="java.util.ArrayList" %>
<%@ page import ="java.net.URLEncoder" %>   
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
<title>수강신청 웹 사이트</title>
</head>
<body>
<%
	request.setCharacterEncoding("UTF-8");
	String lectureDivide = "전체";
	String searchType = "최신순";
	String search = "";
	int pageNumber=0;
	if(request.getParameter("lectureDivide")!=null){
		lectureDivide = request.getParameter("lectureDivide");
	}
	if(request.getParameter("searchType")!=null){
		searchType = request.getParameter("searchType");
	}
	if(request.getParameter("search")!=null){
		search = request.getParameter("search");
	}
	if(request.getParameter("pageNumber")!=null){
		try{
			pageNumber = Integer.parseInt(request.getParameter("pageNumber"));
		} catch(Exception e){
			System.out.println("검색 페이지 오류");
		}
	}
	
	
	
String userid = null;
if(session.getAttribute("userid")!=null){
	userid = (String) session.getAttribute("userid");
}
if(userid == null){
	PrintWriter script = response.getWriter();
	script.println("<script>");
	script.println("alert('로그인을 해주세요.')");
	script.println("location.href = 'userLogin.jsp';");
	script.println("</script>");
	script.close();
	return;
}
	boolean emailChecked = new UserDAO().getUserEmailChecked(userid);
	if(emailChecked == false){
		PrintWriter script = response.getWriter();
		script.println("<script>");		
		script.println("location.href = 'emailSendConfirm.jsp';");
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
	<section class="container">
		<form method="get" action="./index.jsp" class="form-inline mt-3">
			<select name="lectureDivide" class="form-control mx-1 mt-2">
				<option value="전체">전체</option>
				<option value="유아" <% if(lectureDivide.equals("유아")) out.println("selected"); %>>유아</option>
				<option value="운동"<% if(lectureDivide.equals("운동")) out.println("selected"); %>>운동</option>
				<option value="요리"<% if(lectureDivide.equals("요리")) out.println("selected"); %>>요리</option>
				<option value="음악"<% if(lectureDivide.equals("음악")) out.println("selected"); %>>음악</option>
				<option value="미술"<% if(lectureDivide.equals("미술")) out.println("selected"); %>>미술</option>
			</select>		
			
			<select name="searchType" class="form-control mx-1 mt-2">
				<option value="최신순">최신순</option>
				<option value="추천순" <% if(searchType.equals("추천순")) out.println("selected"); %>>추천순</option>				
			</select>					
			<input type="text" name="search" class="form-control mx-1 mt-2" placeholder="내용을 입력하세요">
			<button type="submit" class="btn btn-primary mx-1 mt-2">검색</button>
			<a class="btn btn-primary mx-1 mt-2" data-toggle="modal" href="#registerModal">등록하기</a>
			<a class="btn btn-danger mx-1 mt-2" data-toggle="modal" href="#reportModal">신고</a>
		</form>
<%
	ArrayList<EvaluationDTO> evaluationList = new ArrayList<EvaluationDTO>();
	evaluationList = new EvaluationDAO().getList(lectureDivide, searchType, search, pageNumber);
	if(evaluationList != null)
		for(int i=0; i<evaluationList.size(); i++){
			if(i==5) break;//5개 까지만 출력
			EvaluationDTO evaluation = evaluationList.get(i);		
%>
		
		
	<div class="card bg-light mt-3">
		<div class="card-header bg-light">
			<div class="row">
				<div class="col-8 text-left"><span style="color:blue;"><%=evaluation.getUserid() %></span>&nbsp;<%=evaluation.getLectureName() %>강좌</div>
				<div class="col-4 text-right">
					<%=evaluation.getProfessorName() %>&nbsp;종합<span style="color:red;"><%=evaluation.getTotalScore() %></span>
				</div>
			</div>
		</div>
		<div class="card-body">
			<h5 class="card-title">
				<%=evaluation.getEvaluationTitle() %>&nbsp;<small>(<%=evaluation.getLectureYear()%>년 <%=evaluation.getSemesterDivide() %>)</small>
			</h5>
			<p class="card-text"><%=evaluation.getEvaluationContent() %></p>
			<div class="row">
				<div class="col-9 text-left">
					친절함 <span style="color: red;"><%=evaluation.getKindScore()%></span>
					진도 <span style="color: red;"><%=evaluation.getComfortableScore() %></span>
					강의력 <span style="color: red;"><%=evaluation.getLectureScore() %></span>
					추천수<span style="color:green;">(<%=evaluation.getLikeCount() %>)</span>					
				</div>
				<div class="col-3 text-right">
					<a onclick="return confirm('추천하시겠습니까?')" href="./likeAction.jsp?evID=<%=evaluation.getEvID()%>">추천</a>
					<%
						String userid2 = (String) session.getAttribute("userid");
						System.out.println("로그인한 아이디:"+userid2);
						if (userid2.equals(evaluation.getUserid())) {
					%>
					
					<a onclick="return confirm('삭제하시겠습니까?')" href="./deleteAction.jsp?evID=<%=evaluation.getEvID()%>">삭제</a>
					<%
						}
					%>
				</div>
			</div>
			
		</div>
	</div>
<%		
	}
%>				
	</section>
	<ul class = "pagination justify-content-center mt-3">
		<li class="page-item">
<%
	if(pageNumber <= 0){		
%>
	<a class="page-link disabled">이전</a>
<%
	} else{		
%>
	<a class="page-link" href="./index.jsp?
		lectureDivide=<%= URLEncoder.encode(lectureDivide, "UTF-8") %>
		&searchType=<%= URLEncoder.encode(searchType, "UTF-8") %>
		&search=<%= URLEncoder.encode(search, "UTF-8") %>
		&pageNumber=<%= pageNumber - 1%>">이전</a>
<%
	}
%>
		</li>		
		
		<li class="page-item">
<%
	if(evaluationList.size() < 6) {		
%>
	<a class="page-link disabled">다음</a>
<%
	} else {		
%>
	<a class="page-link" href="./index.jsp?
		lectureDivide=<%= URLEncoder.encode(lectureDivide, "UTF-8") %>
		&searchType=<%= URLEncoder.encode(searchType, "UTF-8") %>
		&search=<%= URLEncoder.encode(search, "UTF-8") %>
		&pageNumber=<%= pageNumber + 1 %>">다음</a>
<%
	}
%>

		</li>
		
	</ul>

	<div class="modal fade" id="registerModal" tabindex="-1" role="dialog" aria-labelledby="modal">
		<div class="modal-dialog">
			<div class="modal-content">
				<div class="modal-header">
					<h5 class="modal-title" id="modal">평가 등록</h5>
					<button type="button" class="close" data-dismiss="modal" aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
				</div>
				<div class="modal-body">
					<form action="./evaluationRegisterAction.jsp" method="post">
						<div class="form-row">
							<div class="form-group col-sm-6">
								<label>강좌명</label>
								<input type="text" name="lectureName" class="form-control" maxlength="20">
							</div>
							<div class="form-group col-sm-6">
								<label>강사명</label>
								<input type="text" name="professorName" class="form-control" maxlength="20">
							</div>
						</div>
						
						<div class="form-row">
							<div class="form-group col-sm-4">
								<label>수강 연도</label>
								<select name="lectureYear" class="form-control">
									<option value="2017">2017</option>
									<option value="2018">2018</option>
									<option value="2019">2019</option>
									<option value="2020">2020</option>
									<option value="2021">2021</option>
									<option value="2022">2022</option>
									<option value="2023">2023</option>
									<option value="2024" selected>2024</option>
								</select>
							</div>
							<div class="form-group col-sm-4">
								<label>수강 학기</label>
								<select name="semesterDivide" class="form-control">
									<option value="봄학기" selected>봄학기</option>
									<option value="여름학기">여름학기</option>
									<option value="가을학기">가을학기</option>
									<option value="겨울학기">겨울학기</option>
								</select>
							</div>				
							<div class="form-group col-sm-4">
								<label>강의 구분</label>
								<select name="lectureDivide" class="form-control">																		
									<option value="전체" selected>전체</option>
									<option value="유아">유아</option>
									<option value="운동">운동</option>
									<option value="요리">요리</option>
									<option value="음악">음악</option>
									<option value="미술">미술</option>									
								</select>
							</div>
						</div>
						<div class="form-group">
							<label>제목</label>
							<input type="text" name="evaluationTitle" class="form-control" maxlength="30">
						</div>
						<div class="form-group">
							<label>내용</label>
							<textarea name="evaluationContent" class="form-control" maxlength="2048" style="height:180px; text-align: left;"></textarea>										
						</div>
						<div class="form-row">
							<div class="form-group col-sm-3">
								<label>종합</label>
								<select name="totalScore" class="form-control">
									<option value="A" selected>A</option>
									<option value="B">B</option>
									<option value="C">C</option>
									<option value="D">D</option>
									<option value="F">F</option>									
								</select>
							</div>
							<div class="form-group col-sm-3">
								<label>친절함</label>
								<select name="kindScore" class="form-control">
									<option value="A" selected>A</option>
									<option value="B">B</option>
									<option value="C">C</option>
									<option value="D">D</option>
									<option value="F">F</option>									
								</select>
							</div>
							<div class="form-group col-sm-3">
								<label>진도</label>
								<select name="comfortableScore" class="form-control">
									<option value="A" selected>A</option>
									<option value="B">B</option>
									<option value="C">C</option>
									<option value="D">D</option>
									<option value="F">F</option>									
								</select>
							</div>
							
							<div class="form-group col-sm-3">
								<label>강의력</label>
								<select name="lectureScore" class="form-control">
									<option value="A" selected>A</option>
									<option value="B">B</option>
									<option value="C">C</option>
									<option value="D">D</option>
									<option value="F">F</option>									
								</select>
							</div>
							
							
						</div> 
						<div class="modal-footer">
							<button type="button" class="btn btn-secondary" data-dismiss="modal">취소</button>
							<button type="submit" class="btn btn-primary">등록하기</button>
						</div>
					</form>
				</div>
			</div>
		</div>
	</div>
	
	<div class="modal fade" id="reportModal" tabindex="-1" role="dialog" aria-labelledby="modal">
		<div class="modal-dialog">
			<div class="modal-content">
				<div class="modal-header">
					<h5 class="modal-title" id="modal">신고하기</h5>
					<button type="button" class="close" data-dismiss="modal" aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
				</div>
				<div class="modal-body">
					<form action="./reportAction.jsp" method="post">					
						<div class="form-group">
							<label>신고 제목</label>
							<input type="text" name="reportTitle" class="form-control" maxlength="30">
						</div>
						<div class="form-group">
							<label>신고 내용</label>
							<textarea name="reportContent" class="form-control" maxlength="2048" style="height:180px; text-align: left;" ></textarea>
						</div>				
						<div class="modal-footer">
							<button type="button" class="btn btn-secondary" data-dismiss="modal">취소</button>
							<button type="submit" class="btn btn-danger">신고하기</button>
						</div>
					</form>
				</div>
			</div>
		</div>
	</div>
	
<footer class="bg-dark p-5 text-center" style="color: #ffffff; bottom: 0; width: 100%;">
   &copy; 2024 함준서. All Rights Reserved.
</footer>
<!-- Bootstrap CSS -->
<link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">

<!-- jQuery -->
<script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>

<!-- Bootstrap JavaScript -->
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>

</body>
</html>