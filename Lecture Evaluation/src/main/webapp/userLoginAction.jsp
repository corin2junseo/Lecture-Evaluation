<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="user.UserDTO" %>
<%@ page import="user.UserDAO" %>
<%@ page import="util.SHA256" %>
<%@ page import="java.io.PrintWriter" %>    

<%
	request.setCharacterEncoding("UTF-8");
	String userid = null;
	String userpw = null;
	
	if(request.getParameter("userid") != null){
		userid = request.getParameter("userid");
	}
	if(request.getParameter("userpw") != null){
		userpw = request.getParameter("userpw");
	}
	System.out.println(userid);
	System.out.println(userpw);		
	if(userid == null || userpw == null){
		PrintWriter script  = response.getWriter();
		script.println("<script>");
		script.println("alert('입력이 안된 사항이 있습니다.')");
		script.println("history.back()");
		script.println("</script>");
		script.close();
		return;
	}
	
	UserDAO userDAO = new UserDAO();
	int result= userDAO.login(userid, userpw);
	//로그인
	if(result == 1){
		session.setAttribute("userid", userid);
		if(userid.equals("admin")){
			PrintWriter script = response.getWriter();
			script = response.getWriter();
			script.println("<script>");		
			script.println("location.href='admin/admin.jsp'");
			script.println("</script>");
			script.close();
			return;
		}
		PrintWriter script = response.getWriter();
		script = response.getWriter();
		script.println("<script>");		
		script.println("location.href='enrol.jsp'");
		script.println("</script>");
		script.close();
		return;
	} else if(result == 0){		
		PrintWriter script = response.getWriter();
		script.println("<script>");
		script.println("alert('비밀번호가 틀립니다.')");
		script.println("history.back()");		
		script.println("</script>");
		script.close();
		return;
	} else if(result == -1){		
		PrintWriter script = response.getWriter();
		script.println("<script>");
		script.println("alert('존재하지 않는 아이디 입니다.')");
		script.println("history.back()");		
		script.println("</script>");
		script.close();
		return;
	} else if(result == -2){		
		PrintWriter script = response.getWriter();
		script.println("<script>");
		script.println("alert('db오류 발생.')");
		script.println("history.back()");		
		script.println("</script>");
		script.close();
		return;
	}
%>