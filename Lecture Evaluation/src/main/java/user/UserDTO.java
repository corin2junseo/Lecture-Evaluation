package user;

public class UserDTO {	
	private String userid;
	private String userpw;
	private String useremail;
	private String useremailhash;
	private boolean useremailchecked;
	public String getUserid() {
		return userid;
	}
	public void setUserid(String userid) {
		this.userid = userid;
	}
	public String getUserpw() {
		return userpw;
	}
	public void setUserpw(String userpw) {
		this.userpw = userpw;
	}
	public String getUseremail() {
		return useremail;
	}
	public void setUseremail(String useremail) {
		this.useremail = useremail;
	}
	public String getUseremailhash() {
		return useremailhash;
	}
	public void setUseremailhash(String useremailhash) {
		this.useremailhash = useremailhash;
	}
	public boolean isUseremailchecked() {
		return useremailchecked;
	}
	public void setUseremailchecked(boolean useremailchecked) {
		this.useremailchecked = useremailchecked;
	}
	public UserDTO(String userid, String userpw, String useremail, String useremailhash, boolean useremailchecked) {
		super();
		this.userid = userid;
		this.userpw = userpw;
		this.useremail = useremail;
		this.useremailhash = useremailhash;
		this.useremailchecked = useremailchecked;
	}
	
	
}
