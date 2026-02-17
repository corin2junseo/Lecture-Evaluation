<%@page import="sugang.SugangDAO"%>
<%@page import="enrol.EnrolDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="user.UserDTO" %>
<%@ page import="user.UserDAO" %>
<%@ page import="evaluation.EvaluationDAO" %>
<%@ page import="evaluation.EvaluationDTO" %>
<%@ page import="likey.LikeyDTO" %>
<%@ page import="likey.LikeyDAO" %>
<%@ page import="util.SHA256" %>
<%@ page import="java.io.PrintWriter" %>    

<%
	request.setCharacterEncoding("UTF-8");
	UserDAO userDAO = new UserDAO();
	String userid = null;
	if(session.getAttribute("userid") != null){
		userid = (String)session.getAttribute("userid");
	}
	if(userid == null){
		PrintWriter script  = response.getWriter();
		script.println("<script>");
		script.println("alert('로그인을 해주세요.')");
		script.println("location.href= 'userLogin.jsp';");
		script.println("</script>");
		script.close();
		return;
	}
	int suID = 0;
	if(request.getParameter("suID")!=null){
		suID = Integer.parseInt(request.getParameter("suID"));		
	}	
	
	SugangDAO sugangDAO = new SugangDAO();
	int result = sugangDAO.delete_sugang(suID);
	if(result == 1){
		PrintWriter script  = response.getWriter();
		script.println("<script>");
		script.println("alert('환불이 완료되었습니다.')");
		script.println("location.href='admin.jsp'");
		script.println("</script>");
		script.close();		
	} else{
		PrintWriter script  = response.getWriter();
		script.println("<script>");
		script.println("alert('db오류 발생했습니다.')");
		script.println("history.back();");
		script.println("</script>");
		script.close();		
	}	
	
%>






