<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="likey_enrol.LikeyDAO"%>
<%@ page import="likey_enrol.LikeyDTO"%>
<%@ page import="enrol.EnrolDAO"%>    
<%@ page import="enrol.EnrolDTO"%>    
<%@ page import="user.UserDTO" %>
<%@ page import="user.UserDAO" %>
<%@ page import="util.SHA256" %>
<%@ page import="java.io.PrintWriter" %>    

<%!
	public static String getClientIP(HttpServletRequest request){
	String ip = request.getHeader("X-FORWARDED-FOR");
	if(ip == null || ip.length() == 0){
		ip = request.getHeader("Proxy-Client-IP");
	}
	if(ip == null || ip.length() == 0){
		ip = request.getHeader("WL-Proxy-Client-IP");
	}
	if(ip == null || ip.length() == 0){
		ip = request.getRemoteAddr();
	}
	
	return ip;
}
%>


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
		
	String erID = null;	
	if(request.getParameter("erID")!=null){
		erID = request.getParameter("erID");		
	}
	
	EnrolDAO enrolDAO = new EnrolDAO();
	LikeyDAO likeDAO_enrol = new LikeyDAO();
	int result =  likeDAO_enrol.like_enrol(userid,erID,getClientIP(request));  
		if(result == 1){
			result = enrolDAO.like_enrol(erID);
			if(result == 1){
				PrintWriter script  = response.getWriter();
				script.println("<script>");
				script.println("alert('추천이 완료되었습니다.')");
				script.println("location.href='enrol.jsp'");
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
		}else{
			PrintWriter script  = response.getWriter();
			script.println("<script>");
			script.println("alert('이미 추천을 누르셨습니다.')");
			script.println("history.back();");
			script.println("</script>");
			script.close();		
		}

%>






