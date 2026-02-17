<%@page import="java.net.URLEncoder"%>
<%@page import="enrol.EnrolDAO"%>
<%@page import="enrol.EnrolDTO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.*" %>

<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <title>관리자페이지</title>
    <link rel="stylesheet" href="https://fonts.googleapis.com/css?family=Roboto:400,700">
    <!-- https://fonts.google.com/specimen/Roboto -->
    <link rel="stylesheet" href="../css/fontawesome.min.css">
    <!-- https://fontawesome.com/ -->
    <link rel="stylesheet" href="../css/bootstrap.min.css">
    <!-- https://getbootstrap.com/ -->
    <link rel="stylesheet" href="../css/templatemo-style.css">
   	<script src="../js/jquery-3.3.1.min.js"></script>
   	
<%
int pageNumber = 0;
if(request.getParameter("pageNumber")!=null){
	try{
		pageNumber = Integer.parseInt(request.getParameter("pageNumber"));
	} catch(Exception e){
		System.out.println("검색 페이지 오류");
	}
}
%>  
</head>
<body id="reportsPage">
    <div class="" id="home">
            <nav class="navbar navbar-expand-xl">
      <div class="container h-100">
        <a class="navbar-brand" href="../admin/admin.jsp">
          <h1 class="tm-site-title mb-0">인하 문화센터</h1>
        </a>
        <button
          class="navbar-toggler ml-auto mr-0"
          type="button"
          data-toggle="collapse"
          data-target="#navbarSupportedContent"
          aria-controls="navbarSupportedContent"
          aria-expanded="false"
          aria-label="Toggle navigation"
        >
          <i class="fas fa-bars tm-nav-icon"></i>
        </button>

                        <div class="collapse navbar-collapse" id="navbarSupportedContent">
                    <ul class="navbar-nav mx-auto h-100">
                        <li class="nav-item">
                            <a class="nav-link" href="../admin/admin.jsp">
                               	강좌관리
                            </a>
                        </li>
                       
                        
                        <li class="nav-item">
                            <a class="nav-link" href="../admin/bootgoodsWrite.jsp">
                              	 강좌추가                               
                            </a>
                        </li>                 
                        
                         <li class="nav-item">
                            <a class="nav-link" href="./bootSugangList.jsp">
                              	  수강관리
                            </a>
                        </li>
                                         
                        <li class = "nav-item">
                             <a class="nav-link" href="../admin/bootGraph.jsp">
                              	  수익현황
                            </a>
                        </li>                       	
                      
                    </ul>
                    <ul class="navbar-nav">
                        <li class="nav-item">
                            <a class="nav-link d-block" href="../userLogout.jsp">
                               	 관리자, <b>로그아웃</b>
                            </a>
                        </li>
                    </ul>
                </div>
            </div>

        </nav>
        <div class="container">
            <div class="row">
                <div class="col">
                    <p class="text-white mt-5 mb-5">환영합니다. <b>관리자님</b></p>
                </div>
            </div>
            <!-- row -->
            <div class="row tm-content-row">                
    <div class="col-12 tm-block-col">
        <div class="tm-bg-primary-dark tm-block tm-block-taller tm-block-scroll">
            <h2 class="tm-block-title">Enrol List</h2>
            <table style="width: 100%;">
 	<colgroup>
        <col style="width: 10%;">
        <col style="width: 10%;">
        <col style="width: 10%;">
        <col style="width: 10%;">
        <col style="width: 10%;">
        <col style="width: 10%;">
        <col style="width: 10%;">
        <col style="width: 10%;">
        <col style="width: 10%;">
        <col style="width: 20%;">
        <col style="width: 5%;">
        <col style="width: 5%;">
    </colgroup>
    <thead>
    <tr>
        <th scope="col" style="text-align: center;">강좌명</th>
        <th scope="col" style="text-align: center;">강사명</th>
        <th scope="col" style="text-align: center;">강의료</th>
        <th scope="col" style="text-align: center;">강사료</th>
        <th scope="col" style="text-align: center;">강의실</th>
        <th scope="col" style="text-align: center;">카테고리</th>
        <th scope="col" style="text-align: center;">추천</th>
        <th scope="col" style="text-align: center;">개강일</th>
        <th scope="col" style="text-align: center;">종강일</th>
        <th scope="col" style="text-align: center;">강좌상태</th>
        <th scope="col" style="text-align: center;">수정</th>
        <th scope="col" style="text-align: center;">삭제</th>
        

    </tr>
</thead>

<tbody style="vertical-align: middle;">
    <%                               	
        ArrayList<EnrolDTO> enrolList = new ArrayList<EnrolDTO>();
        enrolList = new EnrolDAO().getEnrolAll(pageNumber);
        if (enrolList != null) {
            for (EnrolDTO enrol : enrolList) {
    %>
                    <tr>    	
                        <td style="text-align: center; color: white;"><b><%= enrol.getLectureName() %></b></td>
                        <td style="text-align: center; color: white;"><b><%= enrol.getProfessorName() %></b></td>
                        <td style="text-align: center; color: white;"><b><%= enrol.getPrice() %></b></td>
                        <td style="text-align: center; color: white;"><%= enrol.getProprice() %></td>
                        <td style="text-align: center; color: white;"><%= enrol.getPlace() %></td>
                        <td style="text-align: center; color: white;"><%= enrol.getLectureDivide() %></td>
                        <td style="text-align: center; color: white;"><%= enrol.getEnrol_likeCount() %></td>
                        <td style="text-align: center; color: white;"><%= enrol.getStDate() %></td>
                        <td style="text-align: center; color: white;"><%= enrol.getEdDate() %></td>
                        <td style="text-align: center; color: white;">
                            <% if (enrol.getErStock() > 0) { %>
                                <p style="text-align: center; color: blue;">모집중</p>
                            <% } else { %>
                                <p style="text-align: center; color: red;">정원마감</p>
                            <% } %>
                        </td>
                        <td style="text-align: center;"><a href="./modifyEnrol.jsp?erID=<%= enrol.getErID() %>" class="btn btn-info btn-sm">수정</a></td>	
                        <td style="text-align: center;"><a href="./deleteEnrolAction.jsp?erID=<%= enrol.getErID() %>" class="btn btn-info btn-sm">삭제</a></td>                                                                                                            																																			
                    </tr>					
    <% 
            }
        }
    %>
</tbody>

            </table>
        </div>        
    </div>
                        <%
                    if (pageNumber <= 0) {
                    %>
                    <a class="page-link disabled">이전</a>
                    <%
                    } else {
                    %>
                    <a class="page-link" href="./admin.jsp?pageNumber=<%= pageNumber - 1 %>">이전</a>
                    <%
                    }
                    %>
                    <%
                    if (enrolList != null && enrolList.size() < 6) {
                    %>
                    <a class="page-link disabled">다음</a>
                    <%
                    } else {
                    %>
                    <a class="page-link" href="./admin.jsp?pageNumber=<%= pageNumber + 1 %>">다음</a>
                    <%
                    }
                    %>
</div>
<!-- 이전 및 다음 페이지 링크 -->

                </div>
            </div>

	


    <footer class="tm-footer row tm-mt-small">
        <div class="col-12 font-weight-light">
          <p class="text-center text-white mb-0 px-4 small">
            Copyright &copy; <b>2023</b> All rights reserved. 
            
            Design: <a rel="nofollow noopener" href="https://templatemo.com" class="tm-footer-link">Template Mo</a>
        </p>
        </div>
    </footer> 
    </div>

    <script src="js/jquery-3.3.1.min.js"></script>
    <!-- https://jquery.com/download/ -->
    <script src="js/moment.min.js"></script>
    <!-- https://momentjs.com/ -->
    <script src="js/Chart.min.js"></script>
    <!-- http://www.chartjs.org/docs/latest/ -->
    <script src="js/bootstrap.min.js"></script>
    <!-- https://getbootstrap.com/ -->
    <script src="js/tooplate-scripts.js"></script>
    
</body>

</html>