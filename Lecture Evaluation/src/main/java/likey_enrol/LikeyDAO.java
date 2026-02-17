package likey_enrol;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import util.DatabaseUtil;

public class LikeyDAO {
	
	public int like_enrol(String userid,String erID,String userIP) {
		String SQL = "INSERT into Likey_ENROL values (?,?,?)";
		Connection conn = null;
		PreparedStatement pstmt =null;
		ResultSet rs = null;
		try {
			conn = DatabaseUtil.getConnection();
			pstmt = conn.prepareStatement(SQL);
			pstmt.setString(1, userid);
			pstmt.setString(2, erID);
			pstmt.setString(3, userIP);			
			return pstmt.executeUpdate(); //update,insert,delete =			
		} catch(Exception e) {
			e.printStackTrace();
		} finally {
			try {if(conn != null) conn.close();} catch(Exception e) {e.printStackTrace();}
			try {if(pstmt != null) conn.close();} catch(Exception e) {e.printStackTrace();}
			try {if(rs != null) conn.close();} catch(Exception e) {e.printStackTrace();}
		}
		return -1; //추천 중복
	}
	
}
