package enrol;

import java.sql.Date;
import java.text.SimpleDateFormat;

public class EnrolDTO {
	//윈도우 코파일럿 합치는 것 6/14마지막 발표
	int erID;
	String lectureName; 
	String professorName;
	int price;		
	int proprice;
	String place;
	String lectureDivide;
	String lectureDay;
	String lectureTime;
	//LocalDateTime lectureTime;
	String erContent;		
	String erImg;			
	int erStock;
	int enrol_likeCount;
	int erFlag;	
	Date stDate;
	Date edDate;
	


	public int getErID() {
		return erID;
	}




	public void setErID(int erID) {
		this.erID = erID;
	}




	public String getLectureName() {
		return lectureName;
	}




	public void setLectureName(String lectureName) {
		this.lectureName = lectureName;
	}




	public String getProfessorName() {
		return professorName;
	}




	public void setProfessorName(String professorName) {
		this.professorName = professorName;
	}




	public int getPrice() {
		return price;
	}




	public void setPrice(int price) {
		this.price = price;
	}




	public int getProprice() {
		return proprice;
	}




	public void setProprice(int proprice) {
		this.proprice = proprice;
	}




	public String getPlace() {
		return place;
	}




	public void setPlace(String place) {
		this.place = place;
	}




	public String getLectureDivide() {
		return lectureDivide;
	}




	public void setLectureDivide(String lectureDivide) {
		this.lectureDivide = lectureDivide;
	}




	public String getLectureDay() {
		return lectureDay;
	}




	public void setLectureDay(String lectureDay) {
		this.lectureDay = lectureDay;
	}




	public String getLectureTime() {
		return lectureTime;
	}




	public void setLectureTime(String lectureTime) {
		this.lectureTime = lectureTime;
	}




	public String getErContent() {
		return erContent;
	}




	public void setErContent(String erContent) {
		this.erContent = erContent;
	}




	public String getErImg() {
		return erImg;
	}




	public void setErImg(String erImg) {
		this.erImg = erImg;
	}




	public Date getStDate() {
		return stDate;
	}




	public void setStDate(Date stDate) {		
	    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
	    String strDate = sdf.format(stDate);
	    this.stDate = Date.valueOf(strDate);
		//문자열을 연-월-일로 받을 수 있는 방법
	    //String strDate = "2013-01-03"; java.sql.Date date = java.sql.Date.valueOf(strDate);

	}




	public Date getEdDate() {
		return edDate;
	}




	public void setEdDate(Date edDate) {
	    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
	    String strDate = sdf.format(edDate);
	    this.edDate = Date.valueOf(strDate);
		//문자열을 연-월-일로 받을 수 있는 방법
	}




	public int getErStock() {
		return erStock;
	}




	public void setErStock(int erStock) {
		this.erStock = erStock;
	}




	public int getEnrol_likeCount() {
		return enrol_likeCount;
	}




	public void setEnrol_likeCount(int enrol_likeCount) {
		this.enrol_likeCount = enrol_likeCount;
	}




	public int getErFlag() {
		return erFlag;
	}




	public void setErFlag(int erFlag) {
		this.erFlag = erFlag;
	}









	public EnrolDTO(int erID, String lectureName, String professorName, int price, int proprice, String place,
			String lectureDivide, String lectureDay, String lectureTime, String erContent, String erImg, int erStock,
			int enrol_likeCount, int erFlag, Date stDate, Date edDate) {
		super();
		this.erID = erID;
		this.lectureName = lectureName;
		this.professorName = professorName;
		this.price = price;
		this.proprice = proprice;
		this.place = place;
		this.lectureDivide = lectureDivide;
		this.lectureDay = lectureDay;
		this.lectureTime = lectureTime;
		this.erContent = erContent;
		this.erImg = erImg;
		this.erStock = erStock;
		this.enrol_likeCount = enrol_likeCount;
		this.erFlag = erFlag;
		this.stDate = stDate;
		this.edDate = edDate;
	}




	public EnrolDTO() {
		
	}
	
}
