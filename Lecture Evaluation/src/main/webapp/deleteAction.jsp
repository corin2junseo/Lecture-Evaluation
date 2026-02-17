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
		
	String evID = null;	
	if(request.getParameter("evID")!=null){
		evID = request.getParameter("evID");		
	}
	
	EvaluationDAO evaluationDAO = new EvaluationDAO();
	if(userid.equals(evaluationDAO.getUserID(evID))){
		int result = new EvaluationDAO().delete(evID);
		if(result == 1){
			PrintWriter script  = response.getWriter();
			script.println("<script>");
			script.println("alert('삭제가 완료되었습니다.')");
			script.println("location.href='index.jsp'");
			script.println("</script>");
			script.close();
			return;
		} else{
			PrintWriter script  = response.getWriter();
			script.println("<script>");
			script.println("alert('db오류 발생했습니다.')");
			script.println("history.back();");
			script.println("</script>");
			script.close();
			return;
		}
	}
	else{		
			PrintWriter script  = response.getWriter();
			script.println("<script>");
			script.println("alert('자신이 쓴 글만 삭제할 수 있습니다.')");
			script.println("history.back();");
			script.println("</script>");
			script.close();			
	}
	
%>






