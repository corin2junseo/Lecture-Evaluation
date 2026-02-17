package likey_enrol;

public class LikeyDTO {
	String userid;
	int erID;
	String userIP;
	public String getUserid() {
		return userid;
	}
	public void setUserid(String userid) {
		this.userid = userid;
	}
	public String getUserIP() {
		return userIP;
	}
	public void setUserIP(String userIP) {
		this.userIP = userIP;
	}
	
	public int getErID() {
		return erID;
	}
	public void setErID(int erID) {
		this.erID = erID;
	}
	public LikeyDTO() {
		
	}
	public LikeyDTO(String userid, int erID, String userIP) {
		super();
		this.userid = userid;
		this.erID = erID;
		this.userIP = userIP;
	}
	
}
