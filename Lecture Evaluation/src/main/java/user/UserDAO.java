package user;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import util.DatabaseUtil;

public class UserDAO {
	//로그인
	public int login(String userid,String userpw) {
		String SQL = "SELECT userpw from user where userid = ?";
		Connection conn = null;
		PreparedStatement pstmt =null;
		ResultSet rs = null;
		try {
			conn = DatabaseUtil.getConnection();
			pstmt = conn.prepareStatement(SQL);
			pstmt.setString(1, userid);
			rs = pstmt.executeQuery(); //실행 결과
			if(rs.next()) { //실행될 경우
				if(rs.getString(1).equals(userpw)) {
					return 1; //로그인 성공
				}
				else {
					return 0; //비번 틀림
				}
			}
			return -1; //아이디없음
		} catch(Exception e) {
			e.printStackTrace();
		} finally {
			try {if(conn != null) conn.close();} catch(Exception e) {e.printStackTrace();}
			try {if(pstmt != null) conn.close();} catch(Exception e) {e.printStackTrace();}
			try {if(rs != null) conn.close();} catch(Exception e) {e.printStackTrace();}
		}
		return -2; //db오류
	}
	//로그인 끝
	//회원가입
	public int join(UserDTO user) {
		String SQL = "INSERT into user values (?,?,?,?,false)";
		Connection conn = null;
		PreparedStatement pstmt =null;
		ResultSet rs = null;
		try {
			conn = DatabaseUtil.getConnection();
			pstmt = conn.prepareStatement(SQL);
			pstmt.setString(1, user.getUserid());
			pstmt.setString(2, user.getUserpw());
			pstmt.setString(3, user.getUseremail());
			pstmt.setString(4, user.getUseremailhash());
			return pstmt.executeUpdate(); //update,insert,delete =			
		} catch(Exception e) {
			e.printStackTrace();
		} finally {
			try {if(conn != null) conn.close();} catch(Exception e) {e.printStackTrace();}
			try {if(pstmt != null) conn.close();} catch(Exception e) {e.printStackTrace();}
			try {if(rs != null) conn.close();} catch(Exception e) {e.printStackTrace();}
		}
		return -1; //회원가입 실패
	}
	//회원가입 끝
	
	//이메일확인
	public boolean getUserEmailChecked(String userid) {
		String SQL = "SELECT useremailchecked from user where userid = ?";
		Connection conn = null;
		PreparedStatement pstmt =null;
		ResultSet rs = null;
		try {
			conn = DatabaseUtil.getConnection();
			pstmt = conn.prepareStatement(SQL);
			pstmt.setString(1, userid);		
			rs = pstmt.executeQuery();
			if(rs.next()) { 
				return rs.getBoolean(1);
			}
		} catch(Exception e) {
			e.printStackTrace();
		} finally {
			try {if(conn != null) conn.close();} catch(Exception e) {e.printStackTrace();}
			try {if(pstmt != null) conn.close();} catch(Exception e) {e.printStackTrace();}
			try {if(rs != null) conn.close();} catch(Exception e) {e.printStackTrace();}
		}
		return false; //db오류 
	}
	//이메일 확인 끝
	
	//이메일 확인 설정
	public boolean setUserEmailChecked(String userid) {
		String SQL = "UPDATE USER SET useremailchecked = true where userid = ?";
		Connection conn = null;
		PreparedStatement pstmt =null;
		ResultSet rs = null;
		try {
			conn = DatabaseUtil.getConnection();
			pstmt = conn.prepareStatement(SQL);
			pstmt.setString(1, userid);		
			pstmt.executeUpdate();
			return true;
		} catch(Exception e) {
			e.printStackTrace();
		} finally {
			try {if(conn != null) conn.close();} catch(Exception e) {e.printStackTrace();}
			try {if(pstmt != null) conn.close();} catch(Exception e) {e.printStackTrace();}
			try {if(rs != null) conn.close();} catch(Exception e) {e.printStackTrace();}
		}
		return false; //db오류 
	}
	//이메일 확인 설정 끝
	
	//사용자 이메일 주소 받기
	public String getUserEmail(String userid) {
		String SQL = "SELECT useremail from user where userid = ?";
		Connection conn = null;
		PreparedStatement pstmt =null;
		ResultSet rs = null;
		try {
			conn = DatabaseUtil.getConnection();
			pstmt = conn.prepareStatement(SQL);
			pstmt.setString(1, userid);		
			rs = pstmt.executeQuery();
			if(rs.next()) {
				return rs.getString(1);
			}
		} catch(Exception e) {
			e.printStackTrace();
		} finally {
			try {if(conn != null) conn.close();} catch(Exception e) {e.printStackTrace();}
			try {if(pstmt != null) conn.close();} catch(Exception e) {e.printStackTrace();}
			try {if(rs != null) conn.close();} catch(Exception e) {e.printStackTrace();}
		}
		return null; //db오류 
	}
	//사용자 이메일 주소 받기 끝
}
