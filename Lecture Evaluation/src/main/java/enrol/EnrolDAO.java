package enrol;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;

import cart.CartDTO;
import cartList.CartListDTO;
import sugang.SugangDTO;
import util.DatabaseUtil;

public class EnrolDAO {
	//강좌추가
	public int addEnrol(EnrolDTO enrolDTO) {	
		String SQL = "Insert into enrol Values (NULL,?,?,?,?,?,?,?,?,?,?,0,0,?,?,?)";
		Connection conn = null;
		PreparedStatement pstmt =null;
		ResultSet rs = null;
		
		try {			
			conn = DatabaseUtil.getConnection();
			pstmt = conn.prepareStatement(SQL);
			pstmt.setString(1, enrolDTO.getLectureName());
			pstmt.setString(2, enrolDTO.getProfessorName());
			pstmt.setInt(3, enrolDTO.getPrice());
			pstmt.setInt(4, enrolDTO.getProprice());
			pstmt.setString(5, enrolDTO.getPlace());
			pstmt.setString(6, enrolDTO.getLectureDivide());
			pstmt.setString(7, enrolDTO.getLectureDay());	        
	        pstmt.setString(8, enrolDTO.getLectureTime());			
			pstmt.setString(9, enrolDTO.getErContent());
			pstmt.setString(10, enrolDTO.getErImg());			
			pstmt.setInt(11, enrolDTO.getErStock());
			pstmt.setDate(12, enrolDTO.getStDate());
			pstmt.setDate(13, enrolDTO.getEdDate());
			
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
	//강좌 추가 끝
	
	public ArrayList<EnrolDTO> getEnrolList(String lectureDivide, String searchType, String search, int pageNumber) {
	    if (lectureDivide.equals("전체")) {
	        lectureDivide = "";
	    }
	    ArrayList<EnrolDTO> enrolList = null;
	    String SQL = "";
	    Connection conn = null;
	    PreparedStatement pstmt = null;
	    ResultSet rs = null;
	    try {
	        if (searchType.equals("최신순")) {
	            SQL = "SELECT * FROM Enrol WHERE lectureDivide LIKE ? AND CONCAT(lectureName, professorName) LIKE ? ORDER BY erID DESC LIMIT ?, ?";
	        } else if (searchType.equals("추천순")) {
	            SQL = "SELECT * FROM Enrol WHERE lectureDivide LIKE ? AND CONCAT(lectureName, professorName) LIKE ? ORDER BY enrol_likeCount DESC LIMIT ?, ?";
	        }
	        conn = DatabaseUtil.getConnection();
	        pstmt = conn.prepareStatement(SQL);
	        pstmt.setString(1, "%" + lectureDivide + "%");
	        pstmt.setString(2, "%" + search+ "%");
	        pstmt.setInt(3, pageNumber * 5);
	        pstmt.setInt(4, pageNumber * 5 + 6);
	        rs = pstmt.executeQuery();
	        enrolList = new ArrayList<EnrolDTO>();
	        while (rs.next()) {
                EnrolDTO enrol = new EnrolDTO();
                enrol.setErID(rs.getInt(1));
                enrol.setLectureName(rs.getString(2));
                enrol.setProfessorName(rs.getString(3));
                enrol.setPrice(rs.getInt(4));
                enrol.setProprice(rs.getInt(5));
                enrol.setPlace(rs.getString(6));
                enrol.setLectureDivide(rs.getString(7));
                enrol.setLectureDay(rs.getString(8));
                enrol.setLectureTime(rs.getString(9));
                enrol.setErContent(rs.getString(10));
                enrol.setErImg(rs.getString(11));
                enrol.setEnrol_likeCount(rs.getInt(12));
                enrol.setErFlag(rs.getInt(13));
                enrol.setErStock(rs.getInt(14));
                enrol.setStDate(rs.getDate(15));
                enrol.setEdDate(rs.getDate(16));
	            enrolList.add(enrol);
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
	            if (pstmt != null) pstmt.close();
	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	        try {
	            if (rs != null) rs.close();
	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	    }
	    return enrolList;
	}
	
	//추천하기
	public int like_enrol(String erID) {
		String SQL = "UPDATE ENROL SET enrol_likeCount = enrol_likeCount+1 where erID = ?";
		Connection conn = null;
		PreparedStatement pstmt =null;
		ResultSet rs = null;
		try {
			conn = DatabaseUtil.getConnection();
			pstmt = conn.prepareStatement(SQL);
			pstmt.setInt(1, Integer.parseInt(erID));			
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
	
	public int update_enrol(EnrolDTO enrolDTO) {
	    String SQL = "UPDATE ENROL SET lectureName = ?, professorName = ?, price = ?, proprice = ?, place = ?, "
	            + "lectureDivide = ?, lectureDay = ?, lectureTime = ?, erContent = ?, erImg = ?, "
	            + "erStock = ?, stDate = ?, edDate = ?,erFlag = 0 WHERE erID = ?";
	    Connection conn = null;
	    PreparedStatement pstmt = null;
	    ResultSet rs = null;
	    try {
	        conn = DatabaseUtil.getConnection();
	        pstmt = conn.prepareStatement(SQL);
	        pstmt.setString(1, enrolDTO.getLectureName());
	        pstmt.setString(2, enrolDTO.getProfessorName());
	        pstmt.setInt(3, enrolDTO.getPrice());
	        pstmt.setInt(4, enrolDTO.getProprice());
	        pstmt.setString(5, enrolDTO.getPlace());
	        pstmt.setString(6, enrolDTO.getLectureDivide());
	        pstmt.setString(7, enrolDTO.getLectureDay());
	        pstmt.setString(8, enrolDTO.getLectureTime());
	        pstmt.setString(9, enrolDTO.getErContent());
	        pstmt.setString(10, enrolDTO.getErImg());
	        pstmt.setInt(11, enrolDTO.getErStock());
	        pstmt.setDate(12, enrolDTO.getStDate());
	        pstmt.setDate(13, enrolDTO.getEdDate());	        
	        pstmt.setInt(14, enrolDTO.getErID());
	        return pstmt.executeUpdate();
	    } catch (Exception e) {
	        e.printStackTrace();
	    } finally {
	        try {if (conn != null) conn.close();} catch (Exception e) {e.printStackTrace();}
	        try {if (pstmt != null) pstmt.close();} catch (Exception e) {e.printStackTrace();}
	        try {if (rs != null) rs.close();} catch (Exception e) {e.printStackTrace();}
	    }
	    return -1; // DB 오류
	}

    
    public int delete_enrol(int erID)
    {
    	String SQL = "UPDATE ENROL SET erFlag = 1  WHERE erID = ?";
		Connection conn = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
        try {
			conn = DatabaseUtil.getConnection();
			pstmt = conn.prepareStatement(SQL);
            pstmt.setInt(1, erID);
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
    
    public EnrolDTO getEnrol(int erID) {
        String SQL = "SELECT * FROM ENROL WHERE erID = ?";
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        try {
            conn = DatabaseUtil.getConnection();
            pstmt = conn.prepareStatement(SQL);
            pstmt.setInt(1, erID);
            rs = pstmt.executeQuery();
            if (rs.next()) {
                EnrolDTO enrol = new EnrolDTO();
                enrol.setErID(rs.getInt(1));
                enrol.setLectureName(rs.getString(2));
                enrol.setProfessorName(rs.getString(3));
                enrol.setPrice(rs.getInt(4));
                enrol.setProprice(rs.getInt(5));
                enrol.setPlace(rs.getString(6));
                enrol.setLectureDivide(rs.getString(7));
                enrol.setLectureDay(rs.getString(8));
                enrol.setLectureTime(rs.getString(9));
                enrol.setErContent(rs.getString(10));
                enrol.setErImg(rs.getString(11));
                enrol.setEnrol_likeCount(rs.getInt(12));
                enrol.setErFlag(rs.getInt(13));
                enrol.setErStock(rs.getInt(14));
                enrol.setStDate(rs.getDate(15));
                enrol.setEdDate(rs.getDate(16));

                return enrol;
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
                if (pstmt != null) pstmt.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
            try {
                if (rs != null) rs.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        return null; // db오류
    }

    
    
	public void addCart(CartDTO cart) throws SQLException {
		// TODO Auto-generated method stub
		Connection conn = null;
		PreparedStatement pstmt = null;
		PreparedStatement pstmt2 = null;
		try {
			conn = DatabaseUtil.getConnection();
			pstmt =conn.prepareStatement("insert into cart values(?,?,?,?)");			
			
			pstmt.setInt(1, 0);
			pstmt.setString(2,cart.getUserid());
			pstmt.setInt(3, cart.getErID());
			pstmt.setInt(4, cart.getCartStock());
			pstmt.executeUpdate();
						
		}catch(Exception e) {
			e.printStackTrace();
		}finally {
			if(pstmt!=null) {
				pstmt.close();
				
			}
			if(pstmt2!=null) {
				pstmt2.close();
			}
			if(conn!=null) {
				conn.close();
			}
		}
	}  
	
	
	public String getLectureName(SugangDTO sugang) throws SQLException {
	    Connection conn = null;
	    PreparedStatement pstmt = null;
	    ResultSet rs = null;
	    try {
	        conn = DatabaseUtil.getConnection();
	        pstmt = conn.prepareStatement("select lectureName from enrol where erID = ?");
	        pstmt.setInt(1, sugang.getErID());
	        rs = pstmt.executeQuery();
	        
	        if (rs.next()) {
	            String lectureName = rs.getString("lectureName");
	            return lectureName;
	        }
	        
	    } catch (Exception e) {
	        e.printStackTrace();
	    } finally {
	        if (rs != null) {
	            rs.close();
	        }
	        if (pstmt != null) {
	            pstmt.close();
	        }
	        if (conn != null) {
	            conn.close();
	        }
	    }
	    
	    return null;
	}
	
	public String getErImg(SugangDTO sugang) throws SQLException {
	    Connection conn = null;
	    PreparedStatement pstmt = null;
	    ResultSet rs = null;
	    try {
	        conn = DatabaseUtil.getConnection();
	        pstmt = conn.prepareStatement("select erImg from enrol where erID = ?");
	        pstmt.setInt(1, sugang.getErID());
	        rs = pstmt.executeQuery();
	        
	        if (rs.next()) {
	            String erImg = rs.getString("erImg");
	            return erImg;
	        }
	        
	    } catch (Exception e) {
	        e.printStackTrace();
	    } finally {
	        if (rs != null) {
	            rs.close();
	        }
	        if (pstmt != null) {
	            pstmt.close();
	        }
	        if (conn != null) {
	            conn.close();
	        }
	    }
	    
	    return null;
	}
	
	public Date getStDate(SugangDTO sugang) throws SQLException {
	    Connection conn = null;
	    PreparedStatement pstmt = null;
	    ResultSet rs = null;
	    try {
	        conn = DatabaseUtil.getConnection();
	        pstmt = conn.prepareStatement("select stDate from enrol where erID = ?");
	        pstmt.setInt(1, sugang.getErID());
	        rs = pstmt.executeQuery();
	        
	        if (rs.next()) {
	            Date stDate = rs.getDate("stDate");
	            return stDate;
	        }
	        
	    } catch (Exception e) {
	        e.printStackTrace();
	    } finally {
	        if (rs != null) {
	            rs.close();
	        }
	        if (pstmt != null) {
	            pstmt.close();
	        }
	        if (conn != null) {
	            conn.close();
	        }
	    }
	    
	    return null;
	}

	
	
	
	public ArrayList<EnrolDTO> getEnrolAll(int pageNumber) {	   
	    ArrayList<EnrolDTO> enrolList = null;
	    String SQL = "";
	    Connection conn = null;
	    PreparedStatement pstmt = null;
	    ResultSet rs = null;
	    try {	        
	        	SQL = "SELECT * FROM Enrol ORDER BY erID DESC LIMIT ?, ?";	        
	        conn = DatabaseUtil.getConnection();
	        pstmt = conn.prepareStatement(SQL);	        
	        pstmt.setInt(1, pageNumber * 5);
	        pstmt.setInt(2, pageNumber * 5 + 6);
	        rs = pstmt.executeQuery();
	        enrolList = new ArrayList<EnrolDTO>();
	        while (rs.next()) {
                EnrolDTO enrol = new EnrolDTO();
                enrol.setErID(rs.getInt(1));
                enrol.setLectureName(rs.getString(2));
                enrol.setProfessorName(rs.getString(3));
                enrol.setPrice(rs.getInt(4));
                enrol.setProprice(rs.getInt(5));
                enrol.setPlace(rs.getString(6));
                enrol.setLectureDivide(rs.getString(7));
                enrol.setLectureDay(rs.getString(8));
                enrol.setLectureTime(rs.getString(9));
                enrol.setErContent(rs.getString(10));
                enrol.setErImg(rs.getString(11));
                enrol.setEnrol_likeCount(rs.getInt(12));
                enrol.setErFlag(rs.getInt(13));
                enrol.setErStock(rs.getInt(14));
                enrol.setStDate(rs.getDate(15));
                enrol.setEdDate(rs.getDate(16));
	            enrolList.add(enrol);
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
	            if (pstmt != null) pstmt.close();
	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	        try {
	            if (rs != null) rs.close();
	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	    }
	    return enrolList;
	}
	
	public ArrayList<EnrolDTO> getEnrolListAll() {	   
	    ArrayList<EnrolDTO> enrolList = null;
	    String SQL = "";
	    Connection conn = null;
	    PreparedStatement pstmt = null;
	    ResultSet rs = null;
	    try {	        
	        	SQL = "SELECT * FROM Enrol ORDER BY price DESC LIMIT 5";	        
	        conn = DatabaseUtil.getConnection();
	        pstmt = conn.prepareStatement(SQL);	        	        	       
	        rs = pstmt.executeQuery();
	        enrolList = new ArrayList<EnrolDTO>();
	        while (rs.next()) {
                EnrolDTO enrol = new EnrolDTO();
                enrol.setErID(rs.getInt(1));
                enrol.setLectureName(rs.getString(2));
                enrol.setProfessorName(rs.getString(3));
                enrol.setPrice(rs.getInt(4));
                enrol.setProprice(rs.getInt(5));
                enrol.setPlace(rs.getString(6));
                enrol.setLectureDivide(rs.getString(7));
                enrol.setLectureDay(rs.getString(8));
                enrol.setLectureTime(rs.getString(9));
                enrol.setErContent(rs.getString(10));
                enrol.setErImg(rs.getString(11));
                enrol.setEnrol_likeCount(rs.getInt(12));
                enrol.setErFlag(rs.getInt(13));
                enrol.setErStock(rs.getInt(14));
                enrol.setStDate(rs.getDate(15));
                enrol.setEdDate(rs.getDate(16));
	            enrolList.add(enrol);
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
	            if (pstmt != null) pstmt.close();
	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	        try {
	            if (rs != null) rs.close();
	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	    }
	    return enrolList;
	}
	
	public ArrayList<EnrolDTO> getEnrolListAllOrderByProPrice() {	   
	    ArrayList<EnrolDTO> enrolList = null;
	    String SQL = "";
	    Connection conn = null;
	    PreparedStatement pstmt = null;
	    ResultSet rs = null;
	    try {	        
	        	SQL = "SELECT * FROM Enrol ORDER BY proprice DESC LIMIT 5";	        
	        conn = DatabaseUtil.getConnection();
	        pstmt = conn.prepareStatement(SQL);	        	        	       
	        rs = pstmt.executeQuery();
	        enrolList = new ArrayList<EnrolDTO>();
	        while (rs.next()) {
                EnrolDTO enrol = new EnrolDTO();
                enrol.setErID(rs.getInt(1));
                enrol.setLectureName(rs.getString(2));
                enrol.setProfessorName(rs.getString(3));
                enrol.setPrice(rs.getInt(4));
                enrol.setProprice(rs.getInt(5));
                enrol.setPlace(rs.getString(6));
                enrol.setLectureDivide(rs.getString(7));
                enrol.setLectureDay(rs.getString(8));
                enrol.setLectureTime(rs.getString(9));
                enrol.setErContent(rs.getString(10));
                enrol.setErImg(rs.getString(11));
                enrol.setEnrol_likeCount(rs.getInt(12));
                enrol.setErFlag(rs.getInt(13));
                enrol.setErStock(rs.getInt(14));
                enrol.setStDate(rs.getDate(15));
                enrol.setEdDate(rs.getDate(16));
	            enrolList.add(enrol);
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
	            if (pstmt != null) pstmt.close();
	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	        try {
	            if (rs != null) rs.close();
	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	    }
	    return enrolList;
	}
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
}
