<%@page import="enrol.EnrolDTO"%>
<%@page import="java.text.SimpleDateFormat"%>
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
	int erID = 0;
	if(request.getParameter("erID")!=null){
		erID = Integer.parseInt(request.getParameter("erID"));		
	}	
	
    String lectureName = request.getParameter("lectureName");
    String professorName = request.getParameter("professorName");
    int price = Integer.parseInt(request.getParameter("price"));
    int proprice = Integer.parseInt(request.getParameter("proprice"));
    String place = request.getParameter("place");
    String lectureDivide = request.getParameter("lectureDivide");
    String lectureDay = request.getParameter("lectureDay");
    String lectureTime = request.getParameter("lectureTime");
    String erContent = request.getParameter("erContent");
    String erImg = request.getParameter("erImg");
    int erStock = Integer.parseInt(request.getParameter("erStock"));
    String stDate = request.getParameter("stDate");
    String edDate = request.getParameter("edDate");

    SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd");
    java.util.Date startDate = dateFormat.parse(stDate);
    java.util.Date endDate = dateFormat.parse(edDate);
    java.sql.Date stDateSQL = new java.sql.Date(startDate.getTime());
    java.sql.Date edDateSQL = new java.sql.Date(endDate.getTime());

    EnrolDAO enrolDAO = new EnrolDAO();
    EnrolDTO enrolDTO = new EnrolDTO();
    enrolDTO.setErID(erID);
    enrolDTO.setLectureName(lectureName);
    enrolDTO.setProfessorName(professorName);
    enrolDTO.setPrice(price);
    enrolDTO.setProprice(proprice);
    enrolDTO.setPlace(place);
    enrolDTO.setLectureDivide(lectureDivide);
    enrolDTO.setLectureDay(lectureDay);
    enrolDTO.setLectureTime(lectureTime);
    enrolDTO.setErContent(erContent);
    enrolDTO.setErImg(erImg);
    enrolDTO.setErStock(erStock);
    enrolDTO.setStDate(stDateSQL);
    enrolDTO.setEdDate(edDateSQL);
    int result = enrolDAO.update_enrol(enrolDTO);
	if(result == 1){
		PrintWriter script  = response.getWriter();
		script.println("<script>");
		script.println("alert('수정이 완료되었습니다.')");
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






