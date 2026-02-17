package sugang;

import java.sql.Date;

public class SugangDTO {
	int suID;
	String userid;
	int erID;	
	Date suDate;
	int suFlag;
	public int getSuID() {
		return suID;
	}
	public void setSuID(int suID) {
		this.suID = suID;
	}
	public String getUserid() {
		return userid;
	}
	public void setUserid(String userid) {
		this.userid = userid;
	}
	public int getErID() {
		return erID;
	}
	public void setErID(int erID) {
		this.erID = erID;
	}
	public Date getSuDate() {
		return suDate;
	}
	public void setSuDate(Date suDate) {
		this.suDate = suDate;
	}
	public int getSuFlag() {
		return suFlag;
	}
	public void setSuFlag(int suFlag) {
		this.suFlag = suFlag;
	}
	public SugangDTO(int suID, String userid, int erID, Date suDate, int suFlag) {
		super();
		this.suID = suID;
		this.userid = userid;
		this.erID = erID;
		this.suDate = suDate;
		this.suFlag = suFlag;
	}
	
	public SugangDTO() {
		
	}
	
}
