<%@page import="enrol.EnrolDAO"%>
<%@page import="enrol.EnrolDTO"%>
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
		<form method="get" action="./enrol.jsp" class="form-inline mt-3">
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
		</form>
	<br>
	
<%
    ArrayList<EnrolDTO> enrolList = new ArrayList<EnrolDTO>();

    enrolList = new EnrolDAO().getEnrolList(lectureDivide, searchType, search, pageNumber);
    if (enrolList != null) {
        int count = 0; // 표시된 카드 수를 추적하는 카운터 변수
%>

<div class="container">
    <div class="d-flex flex-row justify-content-center">
        <% for (int i = 0; i < enrolList.size() && count < 5; i++, count++) {
            EnrolDTO enrol = enrolList.get(i); 
        	if(enrol.getErFlag() == 1){
        		count--;
        	}
        	else{
        		        	
        %>
            <div class="col-sm-4 mb-5">
                <div class="card-wrapper h-100">
                    <div class="card h-100" style="width: 100%;">
                        <a href="enrolView.jsp?erID=<%=enrol.getErID() %>">
                            <div style="position: relative;">
                                <img src="${pageContext.request.contextPath }/images/<%=enrol.getErImg() %>"style="width:100%; height:350px;">
								
                                <div class="sticker">
                                    <p class="card-content text-left" style="color: yellow; font-family: 'Arial', sans-serif;">
                                        <%=enrol.getLectureDivide() %></p>
                                </div>
                            </div>
                            <div class="card-body h-100">	
                                <h5 class="card-title text-center"
                                    style="color: black; font-family: 'Arial', sans-serif; font-weight: bold;">
                                    <%=enrol.getLectureName() %></h5>
                                <p class="card-title text-center"
                                    style="color: black; font-family: 'Arial', sans-serif;  font-weight: bold;">
                                    <%=enrol.getProfessorName() %></p>
                                <p class="card-content text-left"
                                    style="color: black; font-family: 'Arial', sans-serif;">
                                    <%=enrol.getLectureDay() %>&nbsp;<%=enrol.getLectureTime()%>&nbsp;</p>
                                <p class="card-content text-left"
                                    style="color: black; font-family: 'Arial', sans-serif; font-weight: bold;">
                                    <%=enrol.getPrice() %>원</p>
                                <p class="card-content text-right" style="color: black; font-family: 'Arial', sans-serif; font-weight: bold;">                                
                                추천수<span style="color:green;">(<%= enrol.getEnrol_likeCount() %>)</span>
                                <% System.out.println(enrol.getEnrol_likeCount()); %>                                
                                <a onclick="return confirm('추천하시겠습니까?')" href="./likeAction_enrol.jsp?erID=<%=enrol.getErID()%>">추천</a>                                
                            </div>
                        </a>
                    </div>
                </div>
            </div>
        <% } 
       }
       %>
    </div>
</div>

<style>
    .card-wrapper {
        margin-right: 10px; /* 카드 사이의 간격을 조정할 마진 값을 지정합니다. */        
    }
    
    .card {
        width: 100%;
        margin-right: 10px; /* 카드 사이의 간격을 조정할 마진 값을 지정합니다. */
        margin-: 10px; /* 카드 사이의 간격을 조정할 마진 값을 지정합니다. */
    }
</style>

<%
    }
%>




<style>
  .sticker {
    position: absolute;
    top: 10px;
    left: 10px;
    background-color: #ffc0cb;
    padding: 5px;
    border-radius: 5px;
  }
a:hover {
  text-decoration: none;
}


  .card-content {
    margin-bottom: 0;
  }
  
  
  
</style>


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
	<a class="page-link" href="./enrol.jsp?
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
	if(enrolList != null && enrolList.size() < 6) {		
%>
	<a class="page-link disabled">다음</a>
<%
	} else {		
%>
	<a class="page-link" href="./enrol.jsp?
		lectureDivide=<%= URLEncoder.encode(lectureDivide, "UTF-8") %>
		&searchType=<%= URLEncoder.encode(searchType, "UTF-8") %>
		&search=<%= URLEncoder.encode(search, "UTF-8") %>
		&pageNumber=<%= pageNumber + 1 %>">다음</a>
<%
	}
%>

		</li>
		
	</ul>	
		
	
<style>

  body {
    margin-bottom: 120px; /* footer 높이만큼 body 하단 여백을 추가합니다 */
  }
  
  .footer {
    position: fixed;
    left: 0;
    bottom: 0;
    width: 100%;
    background-color: #343a40;
    color: #ffffff;
    padding: 40px 20px; /* 위아래 여백을 40px로 조정합니다 */
    text-align: center;
    z-index: 9999; /* 다른 요소 위에 보이도록 z-index 값을 설정합니다 */
  }
</style>

<body>
  <!-- 페이지 내용 -->
  
  <footer class="footer">
    &copy; 2024 함준서. All Rights Reserved.
  </footer>
</body>

<!-- Bootstrap CSS -->
<link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">

<!-- jQuery -->
<script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>

<!-- Bootstrap JavaScript -->
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>

</body>
</html>