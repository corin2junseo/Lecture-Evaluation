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
					
						<ul>
	
		
	
					
	<%		
		int sum = 0;					
		ArrayList<CartListDTO> cartList = new ArrayList<CartListDTO>();
	    ArrayList<Integer> erIDlist = new ArrayList<Integer>();
	    
		cartList = new CartDAO().getCartList(userid);
	    
	    if(cartList != null){				
	    	
	        for(int i=0; i<cartList.size(); i++){
	            CartListDTO cart = cartList.get(i);
	            CartDAO cartDAO = new CartDAO();	                     	            
	            erIDlist.add(cart.getErID());	            
	%>			
											
					<li>						
						<div class="thumb">
							<img src="${pageContext.request.contextPath }/images/<%=cart.getErImg() %>">								
						</div>
						<div class="gdsInfo">
							<p>							
								<span>상품명</span><%=cart.getLectureName() %><br/>
								<span>개당 가격</span><fmt:formatNumber pattern="###,###,###" value="<%=cart.getPrice()%>" /> 원<br />
								<span>구입 수량</span><%=cart.getCartStock() %> 개<br />						
								<span>최종 가격</span><fmt:formatNumber pattern="###,###,###" value="<%=cart.getPrice() * cart.getCartStock()%>" /> 원
								
								<input type="hidden" name="erID" value="<%=cart.getErID()%>">	
							</p>
								
							<div class="delete">
								<button type="button" class="delete_<%=cart.getCartID()%>_btn" data-cartID="<%=cart.getCartID()%>">삭제</button>								
								<script>
								$(document).on("click", ".delete_<%=cart.getCartID()%>_btn", function(){
								    var confirm_val = confirm("정말 삭제하시겠습니까?");
								    
								    if(confirm_val) {
								        var cartID = $(this).attr("data-cartID");
								        console.log(cartID);
								        
								        $.ajax({
								            url : "CartDeleteAjax",
								            type : "post",
								            dataType: "json",
								            async: false,
								            data : { cartID : cartID },
								            success : function(result){
								                if(result == 1) {                                                
								                    location.href = "cartList.jsp";
								                } else {
								                    alert("삭제 실패");
								                }
								            },
								            error: function(){
								                alert("삭제를 할 수 없습니다.");
								            }
								        });
								    }   
								});

								</script> 
							</div>
						</div>			
					</li>
					
					<%-- 반복할 때마다 sum에 상품 가격(gdsPrice)*상품 갯수(cartStock)만큼을 더함 --%>										
					<%sum = sum+(cart.getPrice()*cart.getCartStock());
	        		}	 
	        StringBuilder sb = new StringBuilder();
	        for (int id : erIDlist) {
	            sb.append(id).append(",");
	        }
	        String ids = sb.toString();
	        if (ids.endsWith(",")) {
	            ids = ids.substring(0, ids.length() - 1); // 마지막 쉼표 제거
	        }
	        String link = "sugangAction.jsp?erID=" + ids;
					%>
	
				</ul>
				<div class="listResult">
					<div class="sum">
						총 합계: <fmt:formatNumber pattern="###,###,###" value="<%=sum %>"/>
					</div>
				</div>
				<a class="btn btn-dark mt-2 w-100" href="<%= link %>" role="button">수강</a>
				<form action = "sugangAction.jsp">
						<div class="orderInfo">					
												 
						<div class="inputArea">														
						    <button type="submit" class="order_btn">수강</button>							    
						    <button type="button" class="cancel_btn">취소</button> 
						 </div>

					</form>
					<%
	    }
					%>
				</div>
				</section>
			</div>
		</section>
	</div>
</body>
<script>
$(document).on('scroll', function() {

	if ($(this).scrollTop() > 1) {
		$('header').addClass('stivky');
	}

	else {
		$('header').removeClass('stivky');
	}
});

/*top botton Scroll to top animatioon change JQuery code below*/

$(document).on('click', '#scrollToTop', function() {
	$('html,body').animate({
		scrollTop : 0
	}, 500);
	return false;
});

/*top botton show/hide animatioon change JQuery code below*/

$(document).scroll(function(e) {
	var scrollpos = $(this).scrollTop();

	if (scrollpos < 500) {
		$('#scrollToTop').addClass('hide');
	} else {
		$('#scrollToTop').removeClass('hide');

	}

});
</script>
</html>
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