<%@page import="enrol.EnrolDAO"%>
<%@page import="com.google.gson.Gson"%>
<%@page import="sugang.SugangDAO"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.sql.Date"%>
<%@page import="sugang.SugangDTO"%>
<%@page import="cart.CartDAO"%>
<%@page import="java.util.ArrayList"%>
<%@page import="cartList.CartListDTO"%>
<%@page import="java.util.List"%>
<%@page import="cart.CartDTO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import ="java.io.PrintWriter" %>
<%@ page import ="user.UserDAO" %>   
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
<title>수강신청 웹 사이트</title>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<link rel="stylesheet" href="css/main.css">
<link rel="stylesheet" href="css/newMain.css?ver=1">

<script src="js/jquery-3.3.1.min.js"></script> 
</head>
<body>
<%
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
        <a class="navbar-brand" href="enrol.jsp">
            <img src="img/Maple.jpg" alt="Maple">
            인하 문화센터
        </a>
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
                    <a class="nav-link dropdown-toggle" id="dropdown" data-toggle="dropdown">회원 관리</a>
                    <div class="dropdown-menu" aria-labelledby="dropdown">
                        <% if (userid == null) { %>
                            <a class="dropdown-item" href="userLogin.jsp">로그인</a>
                            <a class="dropdown-item" href="userJoin.jsp">회원가입</a>
                        <% } else { %>
                            <a class="dropdown-item" href="cartList.jsp">장바구니</a>
                            <a class="dropdown-item" href="sugangList.jsp">수강목록</a>
                            <a class="dropdown-item" href="userLogout.jsp">로그아웃</a>
                        <% } %>
                    </div>
                </li>
            </ul>
            <form action="./index.jsp" method="get" class="form-inline my-2 my-lg-0">
                <input type="text" name="search" class="form-control mr-sm-2" placeholder="내용을 입력하세요."
                    aria-label="Search">
                <button class="btn btn-outline-success my-2 my-sm-0" type="submit">검색</button>
            </form>
        </div>
    </nav>


<style>
  /* 전체적인 스타일 */
        body {
            margin: 0;
            padding: 0;
        }

        /* nav 요소 스타일 */
        nav.navbar {
            background-color: #f8f9fa;
            padding: 10px;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            z-index: 100;
        }

        nav.navbar .navbar-brand {
            font-size: 20px;
            font-weight: bold;
            color: #333;
        }

        nav.navbar img {
            width: 50px;
            height: 50px;
            margin-right: 10px;
        }

        nav.navbar .navbar-toggler {
            border: none;
            outline: none;
        }

        nav.navbar .navbar-toggler-icon {
            background-color: #333;
            width: 20px;
            height: 2px;
        }

        nav.navbar ul.navbar-nav li.nav-item {
            margin-right: 10px;
        }

        nav.navbar form.form-inline input[type="search"] {
            width: 200px;
            padding: 5px;
        }

        nav.navbar form.form-inline button[type="submit"] {
            padding: 5px 10px;
            background-color: #333;
            color: #fff;
            border: none;
            cursor: pointer;
        }

        /* content 섹션 스타일 */
        section#content {
            margin-top: 80px;
            padding: 20px;
        }

        section#content ul li {
            margin: 100px 0;
            padding: 10px 0;
            border-bottom: 1px solid #999;
        }

        section#content ul li img {
            width: 250px;
            height: 250px;
        }

        section#content ul li::after {
            content: "";
            display: block;
            clear: both;
        }

        section#content div.thumb {
            float: left;
            width: 250px;
            position: relative; /* Add position: relative to the container */
        }

		div.thumb img {
		width: 100%; /* Make the image fill the container */
		}
		
		div.sticker {
		  position: absolute;
		  top: 10px;
		  right: 10px;
		  background-color: red;
		  color: white;
		  padding: 5px 10px;
		  font-weight: bold;
		  font-size: 14px;
		}

        section#content div.gdsInfo {
            float: right;
            width: calc(100% - 320px);
            font-size: 20px;
            line-height: 2;
        }

        section#content div.gdsInfo span {
            display: inline-block;
            width: 100px;
            font-weight: bold;
            margin-right: 10px;
        }

        section#content div.gdsInfo .delete {
            text-align: right;
        }

        section#content div.gdsInfo .delete button {
            font-size: 18px;
            padding: 5px 10px;
            border: 1px solid #eee;
            background: #eee;
        }
    section#content ul li {
        margin: 100px 0;
        padding: 10px 0;
        border-bottom: 1px solid #999;
    }

    section#content ul li img {
        width: 250px;
        height: 250px;
    }

    section#content ul li::after {
        content: "";
        display: block;
        clear: both;
    }

    section#content div.thumb {
        float: left;
        width: 250px;
    }

    section#content div.gdsInfo {
        float: right;
        width: calc(100% - 320px);
    }

    section#content div.gdsInfo {
        font-size: 20px;
        line-height: 2;
    }

    section#content div.gdsInfo span {
        display: inline-block;
        width: 100px;
        font-weight: bold;
        margin-right: 10px;
    }

    section#content div.gdsInfo .delete {
        text-align: right;
    }

    section#content div.gdsInfo .delete button {
        font-size: 18px;
        padding: 5px 10px;
        border: 1px solid #eee;
        background: #eee;
    }

    .allCheck {
        float: left;
        width: 200px;
    }

    .allCheck input {
        width: 16px;
        height: 16px;
    }

    .allCheck label {
        margin-left: 10px;
    }

    .delBtn {
        float: right;
        width: 300px;
        text-align: right;
    }

    .delBtn button {
        font-size: 18px;
        padding: 5px 10px;
        border: 1px solid #eee;
        background: #eee;
    }

    .checkBox {
        float: left;
        width: 30px;
    }

    .checkBox input {
        width: 16px;
        height: 16px;
    }

    .listResult {
        padding: 20px;
        background: #eee;
    }

    .listResult .sum {
        float: left;
        width: 45%;
        font-size: 22px;
    }

    .listResult .orderOpne {
        float: right;
        width: 45%;
        text-align: right;
    }

    .listResult .orderOpne button {
        font-size: 18px;
        padding: 5px 10px;
        border: 1px solid #999;
        background: #fff;
    }

    .listResult::after {
        content: "";
        display: block;
        clear: both;
    }

    .orderInfo {
        border: 5px solid #eee;
        padding: 20px;
        display: none;
    }

    .orderInfo .inputArea {
        margin: 10px 0;
    }

    .orderInfo .inputArea label {
        display: inline-block;
        width: 120px;
        margin-right: 10px;
    }

    .orderInfo .inputArea input {
        font-size: 14px;
        padding: 5px;
    }

    #userAddr2,
    #userAddr3 {
        width: 250px;
    }

    .orderInfo .inputArea:last-child {
        margin-top: 30px;
    }

    .orderInfo .inputArea button {
        font-size: 20px;
        border: 2px solid #ccc;
        padding: 5px 10px;
        background: #fff;
        margin-right: 20px;
    }

    .orderInfo .inputArea #sample2_address {
        width: 230px;
    }

    .orderInfo .inputArea #sample2_detailAddress {
        width: 280px;
    }

    .orderInfo .inputArea #sample2_extraAddress {
        display: none;
    }
    
    
</style>

</head>
<body>


	<div class="root">
		


		<section id="container">
			<div id="container_box">

				<section id="content">
					<h1>수강목록</h1>
						<ul>
					
					
						<% 
	
	
	
	int sum = 0;
    ArrayList<SugangDTO> sugangList = new ArrayList<SugangDTO>(); 					
    sugangList = new SugangDAO().getSugangList(userid);
    EnrolDAO enrol = new EnrolDAO();    
    if(sugangList != null){						
        for(int i=0; i<sugangList.size(); i++){        	         	
        	SugangDTO sugang = sugangList.get(i);
        	if(sugang.getSuFlag()==0){
        	       	
        	
	%>	
					<li>
						
						<div class="thumb">
							<img src="${pageContext.request.contextPath }/images/<%=enrol.getErImg(sugang) %>">
											
						</div>
						
						<div class="gdsInfo">
							<p>
								<span >수강자 : </span><h3 style="color:blue; "><%=sugang.getUserid() %></h3><br />
								<span>강좌명 : </span><%=enrol.getLectureName(sugang) %><br />								
								<span>수강일 : </span><%=sugang.getSuDate() %> <br />					
								<span>시작일 : </span><%=enrol.getStDate(sugang) %><br/>																
							</p>							
						</div>			
					</li>
					<%
        	} else{        		        	
					%>
					<li>
						
						<div class="thumb">
							<img src="${pageContext.request.contextPath }/images/<%=enrol.getErImg(sugang) %>">
							 <div class="sticker">환불완료</div>											
						</div>
						
						<div class="gdsInfo">
							<p>
								<span >수강자 : </span><h3 style="color:blue; "><%=sugang.getUserid() %></h3><br />
								<span>강좌명 : </span><%=enrol.getLectureName(sugang) %><br />								
								<span>수강일 : </span><%=sugang.getSuDate() %> <br />					
								<span>시작일 : </span><%=enrol.getStDate(sugang) %><br/>																
							</p>							
						</div>			
					</li>
					<%
        	}
					pageContext.setAttribute("sugangList", sugangList);			
        }
    }
					%>
				
					
					
				</ul>
			
				</section>
			</div>
		</section>
	</div>
</body>
</html>
	<style>
footer {
   
   bottom: 0;
   left: 0;
   width: 100%;
   background-color: #343a40;
   color: #ffffff;
   padding: 1rem;
}

</style>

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