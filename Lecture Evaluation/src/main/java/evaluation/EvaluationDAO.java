package evaluation;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import util.DatabaseUtil;

public class EvaluationDAO {
	//로그인
	public int write(EvaluationDTO evaluationDTO) {
		//String SQL = "INSERT INTO evaluation VALUES (NULL, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 0)";
		String SQL = "Insert into evaluation Values (NULL,?,?,?,?,?,?,?,?,?,?,?,?,0)";
		Connection conn = null;
		PreparedStatement pstmt =null;
		ResultSet rs = null;
		try {
			conn = DatabaseUtil.getConnection();
			pstmt = conn.prepareStatement(SQL);
			pstmt.setString(1, evaluationDTO.getUserid().replaceAll("<","&lt").replaceAll(">", "&gt").replaceAll("\r\n","<br>"));
			pstmt.setString(2, evaluationDTO.getLectureName().replaceAll("<","&lt").replaceAll(">", "&gt").replaceAll("\r\n","<br>"));
			pstmt.setString(3, evaluationDTO.getProfessorName().replaceAll("<","&lt").replaceAll(">", "&gt").replaceAll("\r\n","<br>"));
			pstmt.setInt(4, evaluationDTO.getLectureYear());
			pstmt.setString(5, evaluationDTO.getSemesterDivide().replaceAll("<","&lt").replaceAll(">", "&gt").replaceAll("\r\n","<br>"));
			pstmt.setString(6, evaluationDTO.getLectureDivide().replaceAll("<","&lt").replaceAll(">", "&gt").replaceAll("\r\n","<br>"));
			pstmt.setString(7, evaluationDTO.getEvaluationTitle().replaceAll("<","&lt").replaceAll(">", "&gt").replaceAll("\r\n","<br>"));
			pstmt.setString(8, evaluationDTO.getEvaluationContent().replaceAll("<","&lt").replaceAll(">", "&gt").replaceAll("\r\n","<br>"));
			pstmt.setString(9, evaluationDTO.getTotalScore().replaceAll("<","&lt").replaceAll(">", "&gt").replaceAll("\r\n","<br>"));
			pstmt.setString(10, evaluationDTO.getKindScore().replaceAll("<","&lt").replaceAll(">", "&gt").replaceAll("\r\n","<br>"));
			pstmt.setString(11, evaluationDTO.getComfortableScore().replaceAll("<","&lt").replaceAll(">", "&gt").replaceAll("\r\n","<br>"));
			pstmt.setString(12, evaluationDTO.getLectureScore().replaceAll("<","&lt").replaceAll(">", "&gt").replaceAll("\r\n","<br>"));
			return pstmt.executeUpdate(); //실행 결과
		} catch(Exception e) {
			e.printStackTrace();
		} finally {
			try {if(conn != null) conn.close();} catch(Exception e) {e.printStackTrace();}
			try {if(pstmt != null) conn.close();} catch(Exception e) {e.printStackTrace();}
			try {if(rs != null) conn.close();} catch(Exception e) {e.printStackTrace();}
		}
		return -1; //db오류
	}
	//로그인 끝
	
	public ArrayList<EvaluationDTO> getList(String lectureDivide, String searchType, String search, int pageNumber) {
	    if (lectureDivide.equals("전체")) {
	        lectureDivide = "";
	    }
	    ArrayList<EvaluationDTO> evaluationList = null;
	    String SQL = "";
	    Connection conn = null;
	    PreparedStatement pstmt = null;
	    ResultSet rs = null;
	    try {
	        if (searchType.equals("최신순")) {
	            //SQL = "SELECT * FROM EVALUATION WHERE lectureDivide LIKE ? And CONCAT(lectureName,professorName,evaluationTitle,evaluationContent) Like ? ORDER BY evID DESC LIMIT ";
	            SQL = "SELECT * FROM EVALUATION WHERE lectureDivide LIKE ? AND CONCAT(lectureName, professorName, evaluationTitle, evaluationContent) LIKE ? ORDER BY evID DESC LIMIT " + pageNumber * 5 + "," + pageNumber * 5 + 6;

	        } else if (searchType.equals("추천순")) {
	            SQL = "SELECT * FROM EVALUATION WHERE lectureDivide LIKE ? And CONCAT(lectureName,professorName,evaluationTitle,evaluationContent) Like ? ORDER BY likeCount DESC LIMIT " + pageNumber * 5 + "," + pageNumber * 5 + 6;
	        }
	        conn = DatabaseUtil.getConnection();
	        pstmt = conn.prepareStatement(SQL);
	        pstmt.setString(1, "%" + lectureDivide + "%");
	        pstmt.setString(2, "%" + search+ "%");
	        rs = pstmt.executeQuery();
	        evaluationList = new ArrayList<EvaluationDTO>(); // evaluationList 초기화 추가
	        while (rs.next()) {
	            EvaluationDTO evaluation = new EvaluationDTO(
	                rs.getInt(1),
	                rs.getString(2),
	                rs.getString(3),
	                rs.getString(4),
	                rs.getInt(5),
	                rs.getString(6),
	                rs.getString(7),
	                rs.getString(8),
	                rs.getString(9),
	                rs.getString(10),
	                rs.getString(11),
	                rs.getString(12),
	                rs.getString(13),
	                rs.getInt(14)
	            );
	            evaluationList.add(evaluation); // evaluationList에 데이터 추가
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    } finally {
	        try {
	            if (conn != null) conn.close();
	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	        try {
	            if (pstmt != null) conn.close();
	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	        try {
	            if (rs != null) conn.close();
	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	    }
	    return evaluationList; // evaluationList 반환
	}
	//추천하기
	public int like(String evID) {
		String SQL = "UPDATE EVALUATION SET likeCount = likeCount+1 where evID = ?";
		Connection conn = null;
		PreparedStatement pstmt =null;
		ResultSet rs = null;
		try {
			conn = DatabaseUtil.getConnection();
			pstmt = conn.prepareStatement(SQL);
			pstmt.setInt(1, Integer.parseInt(evID));			
			return pstmt.executeUpdate();
		} catch(Exception e) {
			e.printStackTrace();
		} finally {
			try {if(conn != null) conn.close();} catch(Exception e) {e.printStackTrace();}
			try {if(pstmt != null) conn.close();} catch(Exception e) {e.printStackTrace();}
			try {if(rs != null) conn.close();} catch(Exception e) {e.printStackTrace();}
		}
		return -1; //db오류 
	}
	//추천하기 끝
	
	//평가 삭제
	public int delete(String evID) {
		String SQL = "DELETE FROM EVALUATION WHERE evID = ?";
		Connection conn = null;
		PreparedStatement pstmt =null;
		ResultSet rs = null;
		try {
			conn = DatabaseUtil.getConnection();
			pstmt = conn.prepareStatement(SQL);
			pstmt.setInt(1, Integer.parseInt(evID));					
			return pstmt.executeUpdate();
		} catch(Exception e) {
			e.printStackTrace();
		} finally {
			try {if(conn != null) conn.close();} catch(Exception e) {e.printStackTrace();}
			try {if(pstmt != null) conn.close();} catch(Exception e) {e.printStackTrace();}
			try {if(rs != null) conn.close();} catch(Exception e) {e.printStackTrace();}
		}
		return -1; //db오류 
	}
	//평가 삭제
	
	//평가 삭제
	public String getUserID(String evID) {
		String SQL = "SELECT userID from EVALUATION where evID = ?";
		Connection conn = null;
		PreparedStatement pstmt =null;
		ResultSet rs = null;
		try {
			conn = DatabaseUtil.getConnection();
			pstmt = conn.prepareStatement(SQL);
			pstmt.setInt(1, Integer.parseInt(evID));		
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
	//평가 삭제
	
		
	
		
}
