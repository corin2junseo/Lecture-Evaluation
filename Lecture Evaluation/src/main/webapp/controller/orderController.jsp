<%@page import="com.google.gson.Gson"%>
<%@page import="java.util.Date"%>
<%@page import="sugang.SugangDAO"%>
<%@page import="cart.service.CartService"%>
<%@page import="sugang.SugangDTO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="java.text.DecimalFormat" %>
<%@ page import="cart.service.CartService" %>
<%
	request.setCharacterEncoding("UTF-8");
%>
<%	
	//사용자 아이디
	String userid = (String) session.getAttribute("userid");	
	String sugangDTOArrayJson = request.getParameter("sugangDTOArray");
	SugangDTO[] sugangDTOArray = new Gson().fromJson(sugangDTOArrayJson, SugangDTO[].class);	
	SugangDAO sugangDAO = new SugangDAO();	
	for (SugangDTO sugangDTO : sugangDTOArray) {
	//주문 서비스 호출
		CartService cartService = CartService.getInstance();
		cartService.orderCart(sugangDTO);													
	}
	
%>
<script>
	alert("주문 완료!");
	location.href="../enrol.jsp";
</script>
<!-- 	int erID = Integer.parseInt(request.getParameter("erID"));
	Date suDate = new Date(); // 현재 날짜와 시간을 생성
	
	// 현재 날짜로부터 시간 정보를 제외하고 날짜 정보만을 가지는 java.sql.Date로 변환
	Date sqlDate = new Date(suDate.getYear(), suDate.getMonth(), suDate.getDate());

	SugangDTO sugangDTO = new SugangDTO();
	
		
	sugangDTO.setUserid(userid);
	sugangDTO.setErID(erID);
	sugangDTO.setSuDate(new java.sql.Date(sqlDate.getTime())); // java.util.Date를 java.sql.Date로 변환하여 설정
	sugangDTO.setSuFlag(0);
	
	
	sugangDTO.setUserid(userid); -->