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

		
	int erID = 0;
	
	if(request.getParameter("userid") != null){
		userid = request.getParameter("userid");
	}
	if(request.getParameter("erID") != null){
		erID = Integer.parseInt(request.getParameter("erID"));
	}
	System.out.println(userid);
	System.out.println(erID);	
	
	CartDTO cart = new CartDTO(0,userid,erID,1);
	EnrolDAO enrolDAO = new EnrolDAO();
	enrolDAO.addCart(cart);
			
		PrintWriter script = response.getWriter();
		script.println("<script>");
		script.println("alert('장바구니에 등록됐습니다.')");
		script.println("history.back()");
		script.println("</script>");
		script.close();
		return;
%>