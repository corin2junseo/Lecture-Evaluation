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
if(userid != null){
PrintWriter script = response.getWriter();
script.println("<script>");
script.println("alert('로그인이 된 상태입니다.')");
script.println("location.href = 'index.jsp';");
script.println("</script>");
script.close();
return;
}

	
	String userpw = null;
	String useremail = null;
	
	if(request.getParameter("userid") != null){
		userid = request.getParameter("userid");
	}
	if(request.getParameter("userpw") != null){
		userpw = request.getParameter("userpw");
	}
	if(request.getParameter("useremail") != null){
		useremail = request.getParameter("useremail");
	}
	System.out.println(userid);
	System.out.println(userpw);
	System.out.println(useremail);
	
	if(userid == null || userpw == null || useremail == null){
		PrintWriter script  = response.getWriter();
		script.println("<script>");
		script.println("alert('입력이 안된 사항이 있습니다.')");
		script.println("history.back()");
		script.println("</script>");
		script.close();
		return;
	}
	
	UserDAO userDAO = new UserDAO();
	int result= userDAO.join(new UserDTO(userid, userpw, useremail, SHA256.getSHA256(useremail),false));
	//회원가입
	if(result == -1){
		PrintWriter script = response.getWriter();
		script.println("<script>");
		script.println("alert('이미 존재하는 아이디 입니다.')");
		script.println("history.back()");
		script.println("</script>");
		script.close();
		return;
	} else{
		session.setAttribute("userid", userid);
		PrintWriter script = response.getWriter();
		script.println("<script>");		
		script.println("location.href = 'emailSendAction.jsp'");
		//이메일인증
		script.println("</script>");
		script.close();
		return;
	}
%>