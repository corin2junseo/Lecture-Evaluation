<%@page import="sugang.SugangDAO"%>
<%@page import="cart.CartDAO"%>
<%@page import="sugang.SugangDTO"%>
<%@page import="cart.CartDTO"%>
<%@page import="enrol.EnrolDTO"%>
<%@page import="org.apache.tomcat.util.compat.JreVendor"%>
<%@page import="enrol.EnrolDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="user.UserDTO" %>
<%@ page import="user.UserDAO" %>
<%@ page import="util.SHA256" %>
<%@ page import="java.io.PrintWriter" %>    

<%
request.setCharacterEncoding("UTF-8");

String userid = null;
if(session.getAttribute("userid")!=null){
userid = (String) session.getAttribute("userid");
}

java.util.Date today = new java.util.Date();
	java.sql.Date currentDate = new java.sql.Date(today.getTime());
	
	
	if(request.getParameter("userid") != null){
		userid = request.getParameter("userid");
	}
	
	String erIDParam = request.getParameter("erID"); // erID 파라미터 값 받기

	if (erIDParam != null && !erIDParam.isEmpty()) {
	    String[] erIDs = erIDParam.split(","); // 쉼표로 구분된 문자열을 배열로 분할
	    
	    // erIDs 배열을 순회하여 각각의 erID 값 처리
	    for (String erID : erIDs) {
	        int id = Integer.parseInt(erID);
	        SugangDAO sugangDAO = new SugangDAO();
	        if(sugangDAO.getSugangErID(userid,id)>0 && sugangDAO.getSugangSuFlag(userid, id)==0) {
	        	PrintWriter script = response.getWriter();
	    		script.println("<script>");
	    		script.println("alert('이미 수강신청된 강좌입니다.')");
	    		script.println("history.back()");
	    		script.println("</script>");
	    		script.close();
	    		return;    	
	        }
	        else{
	        	SugangDTO sugang = new SugangDTO(0,userid,id,currentDate,0);
		        //시간되면 수강 리스트를 봅아 이미 수강한 과목이면 script 이미 수강한 과목이빈다 추가하기	        	        	        
		    	CartDAO cartDAO = new CartDAO();	    	
		    	cartDAO.SugangCart(sugang);	
	        }	        	        	
	    }
	
	
		PrintWriter script = response.getWriter();
		script.println("<script>");
		script.println("alert('수강신청이 신청됐습니다.')");
		script.println("history.back()");
		script.println("</script>");
		script.close();
		return;
	}
%>








