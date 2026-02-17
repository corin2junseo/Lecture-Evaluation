package likey;

public class LikeyDTO {
	String userid;
	int evID;
	int erID;
	String userIP;
	public String getUserid() {
		return userid;
	}
	public void setUserid(String userid) {
		this.userid = userid;
	}
	public int getEvID() {
		return evID;
	}
	public void setEvID(int evID) {
		this.evID = evID;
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
	public LikeyDTO(String userid, int evID, String userIP) {
		super();
		this.userid = userid;
		this.evID = evID;
		this.userIP = userIP;
	}
	
}
