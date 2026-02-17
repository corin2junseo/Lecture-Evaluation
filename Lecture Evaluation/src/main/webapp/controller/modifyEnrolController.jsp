<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="enrol.EnrolDTO" %>
<%@ page import="enrol.EnrolDAO" %>
<%@ page import="java.sql.Date" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.util.*" %>
<%@ page import="com.oreilly.servlet.*"%>
<%@ page import="com.oreilly.servlet.multipart.*"%>

<%
    request.setCharacterEncoding("UTF-8");

    String realPath = request.getServletContext().getRealPath("images");
    String realFolder = "C:\\upload";
    String encodingType = "UTF-8";
    int maxSize = 5 * 1024 * 1024;

    int erID = 0;
    if (request.getParameter("erID") != null) {
        erID = Integer.parseInt(request.getParameter("erID"));
    }

    MultipartRequest multi = new MultipartRequest(request, realPath, maxSize, encodingType, new DefaultFileRenamePolicy());
    String lectureName = multi.getParameter("lectureName");
    String professorName = multi.getParameter("professorName");
    int price = Integer.parseInt(multi.getParameter("price"));
    int proprice = Integer.parseInt(multi.getParameter("proprice"));
    String place = multi.getParameter("place");
    String lectureDivide = multi.getParameter("lectureDivide");
    String lectureDay = multi.getParameter("lectureDay");
    String lectureTime = multi.getParameter("lectureTime");
    String erContent = multi.getParameter("erContent");
    int erStock = Integer.parseInt(multi.getParameter("erStock"));

    String strDate1 = multi.getParameter("stDate");
    Date stDate = Date.valueOf(strDate1);

    String strDate2 = multi.getParameter("edDate");
    Date edDate = Date.valueOf(strDate2);

    Enumeration files = multi.getFileNames();
    String fname = (String) files.nextElement();
    String fileName = multi.getFilesystemName(fname);

    EnrolDTO enrolDTO = new EnrolDTO();
    enrolDTO.setErID(erID);
    enrolDTO.setLectureName(lectureName);
    enrolDTO.setProfessorName(professorName);
    enrolDTO.setPrice(price);
    enrolDTO.setProprice(proprice);
    enrolDTO.setPlace(place);
    enrolDTO.setErImg(fileName);
    enrolDTO.setLectureDivide(lectureDivide);
    enrolDTO.setLectureDay(lectureDay);
    enrolDTO.setLectureTime(lectureTime);
    enrolDTO.setErContent(erContent);
    enrolDTO.setErStock(erStock);
    enrolDTO.setStDate(stDate);
    enrolDTO.setEdDate(edDate);

    EnrolDAO enrolDAO = new EnrolDAO();
    enrolDAO.update_enrol(enrolDTO);
%>

<script type="text/javascript" lang="javascript">
    alert("강좌가 등록되었습니다.");
    location.href = "../admin/admin.jsp";
</script>
