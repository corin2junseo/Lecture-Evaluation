<%@page import="enrol.EnrolDAO"%>
<%@page import="sugang.SugangDAO"%>
<%@page import="sugang.SugangDTO"%>
<%@page import="enrol.EnrolDTO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>

<!DOCTYPE html>
<html>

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
            <h2 class="tm-block-title">Sugang List</h2>
            <table class="table">
                <thead>
                    <tr>
                        <th scope="col" style="text-align: center; white-space: nowrap;">수강번호</th>
                        <th scope="col" style="text-align: center; white-space: nowrap;">수강인</th>
                        <th scope="col" style="text-align: center; white-space: nowrap;">강좌번호</th>
                        <th scope="col" style="text-align: center; white-space: nowrap;">수강일</th>
                        <th scope="col" style="text-align: center; white-space: nowrap;">강좌료</th>
                        <th scope="col" style="text-align: center; white-space: nowrap;">강사료</th>
                        <th scope="col" style="text-align: center; white-space: nowrap;">순수익</th>
                        <th scope="col" style="text-align: center; white-space: nowrap;">강좌상태</th>
                        <th scope="col" style="text-align: center; white-space: nowrap;">수강상태</th>
                        <th scope="col" style="text-align: center; white-space: nowrap;">삭제</th>                                                       
                    </tr>
                </thead>
                <%                              	
                    ArrayList<SugangDTO> sugangList = new ArrayList<SugangDTO>();    	
                    EnrolDAO enrolDAO = new EnrolDAO();	
                    EnrolDTO enrol = new EnrolDTO();
                    
                    sugangList = new SugangDAO().getSugangAll(pageNumber);    
                    if (sugangList != null) {
                        for (SugangDTO sugang : sugangList) {            	
                            enrol = enrolDAO.getEnrol(sugang.getErID());
                            
                %>                         
                <tbody>                                            
                    <tr>
                        <th scope="row" style="text-align: center;"><b><%=sugang.getSuID()%></b></th>
                        <td style="text-align: center; white-space: nowrap;"><b><%=sugang.getUserid()%></b></td>
                        <td style="text-align: center; white-space: nowrap;"><b><%=sugang.getErID() %></b></td>
                        <td style="text-align: center; white-space: nowrap;"><%=sugang.getSuDate() %></td>
                        <td style="text-align: center; white-space: nowrap;"><%=enrol.getPrice() %>원</td>
                        <td style="text-align: center; white-space: nowrap;"><%=enrol.getProprice() %>원</td>
                        <td style="text-align: center; white-space: nowrap;"><%=enrol.getPrice()-enrol.getProprice() %>원</td>
                        
                        <% if(enrol.getErFlag() == 0) { %>
                        <td style="text-align: center; color: blue; white-space: nowrap;">진행</td>
                        <% } else { %>
                        <td style="text-align: center; color: red; white-space: nowrap;">종료</td>
                        <% } %>
                        
                        <% if (sugang.getSuFlag() == 0) { %> 
                        <td style="text-align: center; color: blue; white-space: nowrap;">수강중</td>                           		
                        <% } else { %>
                        <td style="text-align: center; color: red; white-space: nowrap;">환불완료</td>
                        <% } %>
                        
                        <td style="text-align: center; white-space: nowrap;"><a href="./deleteSugangAction.jsp?suID=<%= sugang.getSuID() %>" class="btn btn-info btn-sm">환불</a></td>                                                                      
                    </tr>															                            	
                </tbody>
                <%
                        }
                    }
                %>
            </table>
        </div>
    </div>
    <% if (pageNumber <= 0) { %>
    <a class="page-link disabled">이전</a>
    <% } else { %>
    <a class="page-link" href="./bootSugangList.jsp?pageNumber=<%= pageNumber - 1 %>">이전</a>
    <% } %>

    <% if (sugangList != null && sugangList.size() < 6) { %>
    <a class="page-link disabled">다음</a>
    <% } else { %>
    <a class="page-link" href="./bootSugangList.jsp?pageNumber=<%= pageNumber + 1 %>">다음</a>
    <% } %>
</div>
</div>	


<footer class="tm-footer row tm-mt-small">
    <div class="col-12 font-weight-light">
        <p class="text-center text-white mb-0 px-4 small">
            Copyright &copy; 
            <b>2023</b> All rights reserved. 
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