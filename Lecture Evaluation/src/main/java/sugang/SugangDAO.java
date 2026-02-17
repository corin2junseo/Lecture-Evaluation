package sugang;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.Map;

import cart.CartDTO;
import cartList.CartListDTO;
import enrol.EnrolDTO;
import util.DatabaseUtil;

public class SugangDAO {
	//수강 목록 해당하는 아이디의
		public ArrayList<SugangDTO> getSugangList(String userid) {
		    ArrayList<SugangDTO> sugangList = null;
		    String SQL = "";
		    Connection conn = null;
		    PreparedStatement pstmt = null;
		    ResultSet rs = null;
		    try {
		    	SQL = "select * from sugang where userid = ? order by suFlag asc,suID asc";
		        conn = DatabaseUtil.getConnection();
		        pstmt = conn.prepareStatement(SQL);
		        pstmt.setString(1, userid);	        
		        rs = pstmt.executeQuery();
		        sugangList = new ArrayList<SugangDTO>(); // cartList 초기화 추가
		        while (rs.next()) {
		        	SugangDTO sugang = new SugangDTO(
		        		    rs.getInt(1),
		        		    rs.getString(2),	        		    
		        		    rs.getInt(3),
		        		    rs.getDate(4),
		        		    rs.getInt(5)	        		   
		        		);
		        	sugangList.add(sugang); // cartList에 데이터 추가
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
		    return sugangList; // cartList 반환
		}
		
	//
		public ArrayList<SugangDTO> getSugangAllList() {
		    ArrayList<SugangDTO> sugangList = null;
		    String SQL = "";
		    Connection conn = null;
		    PreparedStatement pstmt = null;
		    ResultSet rs = null;
		    try {
		    	SQL = "select * from sugang";
		        conn = DatabaseUtil.getConnection();
		        pstmt = conn.prepareStatement(SQL);		           
		        rs = pstmt.executeQuery();
		        sugangList = new ArrayList<SugangDTO>(); // cartList 초기화 추가
		        while (rs.next()) {
		        	SugangDTO sugang = new SugangDTO(
		        		    rs.getInt(1),
		        		    rs.getString(2),	        		    
		        		    rs.getInt(3),
		        		    rs.getDate(4),
		        		    rs.getInt(5)	        		   
		        		);
		        	sugangList.add(sugang); // cartList에 데이터 추가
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
		    return sugangList; // cartList 반환
		}			
		
		public void addCart(CartDTO cart) throws SQLException {
			// TODO Auto-generated method stub
			Connection conn = null;
			PreparedStatement pstmt = null;
			PreparedStatement pstmt2 = null;
			try {
				conn = DatabaseUtil.getConnection();
				pstmt =conn.prepareStatement("insert into cart values(?,?,?,?)");
				pstmt2 = conn.prepareStatement("update enrol set erStock = erStock - ? where erID = ?");
				
				pstmt.setInt(1, 0);
				pstmt.setString(2,cart.getUserid());
				pstmt.setInt(3, cart.getErID());
				pstmt.setInt(4, cart.getCartStock());
				pstmt.executeUpdate();
				
				pstmt2.setInt(1, cart.getCartStock());
				pstmt2.setInt(2, cart.getErID());
				pstmt2.executeUpdate();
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
		//강좌번호로 enrol객체 가져오기
		public ArrayList<EnrolDTO> getEnrolList(int erID) {
		    ArrayList<EnrolDTO> enrolList = null;
		    String SQL = "";
		    Connection conn = null;
		    PreparedStatement pstmt = null;
		    ResultSet rs = null;
		    try {
		    	SQL = "select * from enrol where erID = ?";
		        conn = DatabaseUtil.getConnection();
		        pstmt = conn.prepareStatement(SQL);
		        pstmt.setInt(1, erID);	        
		        rs = pstmt.executeQuery();
		        enrolList = new ArrayList<EnrolDTO>(); // cartList 초기화 추가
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
		        	enrolList.add(enrol); // cartList에 데이터 추가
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
		    return enrolList; // enrolList 반환
		}
		
		public ArrayList<SugangDTO> getSugangAll(int pageNumber) {	   
		    ArrayList<SugangDTO> sugangList = null;
		    String SQL = "";
		    Connection conn = null;
		    PreparedStatement pstmt = null;
		    ResultSet rs = null;
		    try {	        
		        	SQL = "SELECT * FROM Sugang ORDER BY suID DESC LIMIT ?, ?";	        
		        conn = DatabaseUtil.getConnection();
		        pstmt = conn.prepareStatement(SQL);	        
		        pstmt.setInt(1, pageNumber * 5);
		        pstmt.setInt(2, pageNumber * 5 + 6);
		        rs = pstmt.executeQuery();
		        sugangList = new ArrayList<SugangDTO>();
		        while (rs.next()) {
		        	SugangDTO sugang = new SugangDTO();
	                sugang.setSuID(rs.getInt(1));
	                sugang.setUserid(rs.getString(2));
	                sugang.setErID(rs.getInt(3));
	                sugang.setSuDate(rs.getDate(4));
	                sugang.setSuFlag(rs.getInt(5));		        			        
	                sugangList.add(sugang);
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
		    return sugangList;
		}
				
		//userid와 erid로 suid 가져오기
		public int getSugangErID(String userid,int erID) throws SQLException {
	    	String SQL = "SELECT suID from SUGANG where userid = ? and erID = ?";
			Connection conn = null;
			PreparedStatement pstmt = null;
			ResultSet rs = null;
	        try {
				conn = DatabaseUtil.getConnection();
				pstmt = conn.prepareStatement(SQL);
				pstmt.setString(1, userid);
	            pstmt.setInt(2, erID);
	            rs = pstmt.executeQuery();
	            
	            if (rs.next()) {
	            	 return rs.getInt("suID");
	            }
			} catch(Exception e) {
				e.printStackTrace();
			} finally {
				try {if(conn != null) conn.close();} catch(Exception e) {e.printStackTrace();}
				try {if(pstmt != null) conn.close();} catch(Exception e) {e.printStackTrace();}
				try {if(rs != null) conn.close();} catch(Exception e) {e.printStackTrace();}
			}
			return -1; //db오류   
		}
		
		public int getSugangSuFlag(String userid,int erID) throws SQLException {
	    	String SQL = "SELECT suFlag from SUGANG where userid = ? and erID = ?";
			Connection conn = null;
			PreparedStatement pstmt = null;
			ResultSet rs = null;
	        try {
				conn = DatabaseUtil.getConnection();
				pstmt = conn.prepareStatement(SQL);
				pstmt.setString(1, userid);
	            pstmt.setInt(2, erID);
	            rs = pstmt.executeQuery();
	            
	            if (rs.next()) {
	            	 return rs.getInt("suFlag");
	            }
			} catch(Exception e) {
				e.printStackTrace();
			} finally {
				try {if(conn != null) conn.close();} catch(Exception e) {e.printStackTrace();}
				try {if(pstmt != null) conn.close();} catch(Exception e) {e.printStackTrace();}
				try {if(rs != null) conn.close();} catch(Exception e) {e.printStackTrace();}
			}
			return -1; //db오류   
		}
		
		//차트를 위한 쿼리문들
		//EnrolDTO getEnrol(int erID)를 사용해 <%=sugang.getErID()%>를 사용하여 해당 enrolDTO를 가져와서 사용할 예정
		//강좌번호로 enrol객체 가져오기
				public EnrolDTO getEnrol(int erID) {
				    EnrolDTO enrol = null;
				    String SQL = "";
				    Connection conn = null;
				    PreparedStatement pstmt = null;
				    ResultSet rs = null;
				    try {
				    	SQL = "select * from enrol where erID = ?";
				        conn = DatabaseUtil.getConnection();
				        pstmt = conn.prepareStatement(SQL);
				        pstmt.setInt(1, erID);	        
				        rs = pstmt.executeQuery();
				        enrol = new EnrolDTO(); // cartList 초기화 추가
				        while (rs.next()) {			                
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
				    return enrol; // enrolList 반환
				}
				
				//전체 수강 목록 가져오기 단, Flag == 0 == 환불x
				public ArrayList<SugangDTO> getSugangFlag0() {	   
				    ArrayList<SugangDTO> sugangList = null;
				    String SQL = "";
				    Connection conn = null;
				    PreparedStatement pstmt = null;
				    ResultSet rs = null;
				    try {	        
				        	SQL = "SELECT * FROM Sugang WHERE suFlag = 0 ORDER BY suID DESC";	        
				        conn = DatabaseUtil.getConnection();
				        pstmt = conn.prepareStatement(SQL);	        	        	       
				        rs = pstmt.executeQuery();
				        sugangList = new ArrayList<SugangDTO>();
				        while (rs.next()) {
			                SugangDTO sugang = new SugangDTO();
			                sugang.setSuID(rs.getInt(1));
			                sugang.setUserid(rs.getString(2));
			                sugang.setErID(rs.getInt(3));
			                sugang.setSuDate(rs.getDate(4));
			                sugang.setSuFlag(rs.getInt(5));			                
				            sugangList.add(sugang);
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
				    return sugangList;
				}
				
				
				//전체 수강 목록 가져오기 단, Flag == 1 == 환불
				public ArrayList<SugangDTO> getSugangFlag1() {	   
				    ArrayList<SugangDTO> sugangList = null;
				    String SQL = "";
				    Connection conn = null;
				    PreparedStatement pstmt = null;
				    PreparedStatement pstmt2 = null;
				    ResultSet rs = null;
				    try {	        
				        	SQL = "SELECT * FROM Sugang WHERE suFlag = 1 ORDER BY suID DESC";
				        conn = DatabaseUtil.getConnection();
				        pstmt = conn.prepareStatement(SQL);	        	        	       
				        rs = pstmt.executeQuery();
				        sugangList = new ArrayList<SugangDTO>();
				        while (rs.next()) {
			                SugangDTO sugang = new SugangDTO();
			                sugang.setSuID(rs.getInt(1));
			                sugang.setUserid(rs.getString(2));
			                sugang.setErID(rs.getInt(3));
			                sugang.setSuDate(rs.getDate(4));
			                sugang.setSuFlag(rs.getInt(5));			                
				            sugangList.add(sugang);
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
				            if (pstmt2 != null) pstmt.close();
				        } catch (Exception e) {
				            e.printStackTrace();
				        }
				        try {
				            if (rs != null) rs.close();
				        } catch (Exception e) {
				            e.printStackTrace();
				        }
				    }
				    return sugangList;
				}
				
				
				
				//수강한 강좌 이름, 그에 대한 sum강좌료
				public Map<String, Integer> sumSugang() throws SQLException {
					String SQL = "SELECT ENROL.lectureName, SUM(ENROL.Price) AS TotalPrice"
					           + " FROM SUGANG"
					           + " JOIN ENROL ON SUGANG.erID = ENROL.erID"
					           + " WHERE SUGANG.suFlag = 0"
					           + " GROUP BY ENROL.lectureName"
					           + " ORDER BY TotalPrice DESC"
					           + " LIMIT 5";
					
				    Connection conn = null;
				    PreparedStatement pstmt = null;
				    ResultSet rs = null;
				    Map<String, Integer> sumMap = new LinkedHashMap<>();				    

				    try {
				        conn = DatabaseUtil.getConnection();
				        pstmt = conn.prepareStatement(SQL);
				        rs = pstmt.executeQuery();

				        while (rs.next()) {
				            String lectureName = rs.getString(1);
				            int sum = rs.getInt(2);
				            sumMap.put(lectureName, sum);
				        }
				    } catch (SQLException e) {
				        e.printStackTrace();
				    } finally {
				        try { if (rs != null) rs.close(); } catch (SQLException e) { e.printStackTrace(); }
				        try { if (pstmt != null) pstmt.close(); } catch (SQLException e) { e.printStackTrace(); }
				        try { if (conn != null) conn.close(); } catch (SQLException e) { e.printStackTrace(); }
				    }

				    return sumMap;
				}

				//수강 환불한 강좌 이름, 그에 대한 sum강좌료
				public Map<String, Integer> sumSugangRefund() throws SQLException {
					String SQL = "SELECT ENROL.lectureName, SUM(ENROL.Price) AS TotalPrice"
					           + " FROM SUGANG"
					           + " JOIN ENROL ON SUGANG.erID = ENROL.erID"
					           + " WHERE SUGANG.suFlag = 1"
					           + " GROUP BY ENROL.lectureName"
					           + " ORDER BY TotalPrice DESC"
					           + " LIMIT 5";
					
				    Connection conn = null;
				    PreparedStatement pstmt = null;
				    ResultSet rs = null;
				    Map<String, Integer> sumMap = new LinkedHashMap<>();				    

				    try {
				        conn = DatabaseUtil.getConnection();
				        pstmt = conn.prepareStatement(SQL);
				        rs = pstmt.executeQuery();

				        while (rs.next()) {
				            String lectureName = rs.getString(1);
				            int sum = rs.getInt(2);
				            sumMap.put(lectureName, sum);
				        }
				    } catch (SQLException e) {
				        e.printStackTrace();
				    } finally {
				        try { if (rs != null) rs.close(); } catch (SQLException e) { e.printStackTrace(); }
				        try { if (pstmt != null) pstmt.close(); } catch (SQLException e) { e.printStackTrace(); }
				        try { if (conn != null) conn.close(); } catch (SQLException e) { e.printStackTrace(); }
				    }

				    return sumMap;
				}
				
				//수강 강좌 이름, 수강한 횟수 
				public Map<String, Integer> sumSugangCount() throws SQLException {
					String SQL = "SELECT ENROL.lectureName, COUNT(*) AS TotalCount"
					           + " FROM SUGANG"
					           + " JOIN ENROL ON SUGANG.erID = ENROL.erID"
					           + " WHERE SUGANG.suFlag = 0"
					           + " GROUP BY ENROL.lectureName"
					           + " ORDER BY TotalCount DESC"
					           + " LIMIT 5";
					
				    Connection conn = null;
				    PreparedStatement pstmt = null;
				    ResultSet rs = null;
				    Map<String, Integer> sumMap = new LinkedHashMap<>();				    

				    try {
				        conn = DatabaseUtil.getConnection();
				        pstmt = conn.prepareStatement(SQL);
				        rs = pstmt.executeQuery();

				        while (rs.next()) {
				            String lectureName = rs.getString(1);
				            int sum = rs.getInt(2);
				            sumMap.put(lectureName, sum);
				        }
				    } catch (SQLException e) {
				        e.printStackTrace();
				    } finally {
				        try { if (rs != null) rs.close(); } catch (SQLException e) { e.printStackTrace(); }
				        try { if (pstmt != null) pstmt.close(); } catch (SQLException e) { e.printStackTrace(); }
				        try { if (conn != null) conn.close(); } catch (SQLException e) { e.printStackTrace(); }
				    }

				    return sumMap;
				}
				//끝

				
				
				
				//수강 전체 수익 기간 x SELECT lectureName,sum(enrol.Price) FROM Sugang,Enrol WHERE suFlag = 0 and sugang.erID = enrol.erID;
				public int sumSugangAll() throws SQLException {
				    String SQL = "SELECT SUM(Price) FROM SUGANG, ENROL WHERE suFlag = 0 and SUGANG.erID = ENROL.erID";
				    Connection conn = null;
				    PreparedStatement pstmt = null;
				    ResultSet rs = null;
				    int sum = -1;

				    try {
				        conn = DatabaseUtil.getConnection();
				        pstmt = conn.prepareStatement(SQL);
				        rs = pstmt.executeQuery();

				        if (rs.next()) {
				            sum = rs.getInt(1);
				        }
				    } catch (SQLException e) {
				        e.printStackTrace();
				    } finally {
				        try { if (rs != null) rs.close(); } catch (SQLException e) { e.printStackTrace(); }
				        try { if (pstmt != null) pstmt.close(); } catch (SQLException e) { e.printStackTrace(); }
				        try { if (conn != null) conn.close(); } catch (SQLException e) { e.printStackTrace(); }
				    }

				    return sum;
				}				
				
				
				
				//환불 전체 수익 기간x SELECT sum(enrol.Price) FROM Sugang,Enrol WHERE suFlag = 1 and sugang.erID = enrol.erID;
				public int sumSugangRefundAll() throws SQLException {
				    String SQL = "SELECT SUM(Price) FROM SUGANG, ENROL WHERE suFlag = 1 and SUGANG.erID = ENROL.erID";
				    Connection conn = null;
				    PreparedStatement pstmt = null;
				    ResultSet rs = null;
				    int sum = -1;

				    try {
				        conn = DatabaseUtil.getConnection();
				        pstmt = conn.prepareStatement(SQL);
				        rs = pstmt.executeQuery();

				        if (rs.next()) {
				            sum = rs.getInt(1);
				        }
				    } catch (SQLException e) {
				        e.printStackTrace();
				    } finally {
				        try { if (rs != null) rs.close(); } catch (SQLException e) { e.printStackTrace(); }
				        try { if (pstmt != null) pstmt.close(); } catch (SQLException e) { e.printStackTrace(); }
				        try { if (conn != null) conn.close(); } catch (SQLException e) { e.printStackTrace(); }
				    }

				    return sum;
				}
				
				//수강 순수익
				public int getProfit() throws SQLException {
				    String SQL = "SELECT SUM(Price)-SUM(proprice) FROM SUGANG, ENROL WHERE suFlag = 0 and SUGANG.erID = ENROL.erID";
				    Connection conn = null;
				    PreparedStatement pstmt = null;
				    ResultSet rs = null;
				    int sum = -1;

				    try {
				        conn = DatabaseUtil.getConnection();
				        pstmt = conn.prepareStatement(SQL);
				        rs = pstmt.executeQuery();

				        if (rs.next()) {
				            sum = rs.getInt(1);
				        }
				    } catch (SQLException e) {
				        e.printStackTrace();
				    } finally {
				        try { if (rs != null) rs.close(); } catch (SQLException e) { e.printStackTrace(); }
				        try { if (pstmt != null) pstmt.close(); } catch (SQLException e) { e.printStackTrace(); }
				        try { if (conn != null) conn.close(); } catch (SQLException e) { e.printStackTrace(); }
				    }

				    return sum;
				}
				
				//수강삭제시 enrol 강좌 정원 +1
				public int delete_sugang(int suID) {
				    String SQL = "UPDATE SUGANG SET suFlag = 1 WHERE suID = ?";
				    String SQL2 = "UPDATE ENROL SET erStock = erStock + 1 WHERE erID = (SELECT erID FROM sugang WHERE suID = ?)";
				    Connection conn = null;
				    PreparedStatement pstmt = null;
				    PreparedStatement pstmt2 = null;
				    ResultSet rs = null;
				    try {
				        conn = DatabaseUtil.getConnection();
				        pstmt = conn.prepareStatement(SQL);
				        pstmt.setInt(1, suID);
				        int result = pstmt.executeUpdate();

				        // erStock 값 증가
				        pstmt2 = conn.prepareStatement(SQL2);
				        pstmt2.setInt(1, suID);
				        pstmt2.executeUpdate();

				        return result;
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
				            if (pstmt2 != null) pstmt2.close();
				        } catch (Exception e) {
				            e.printStackTrace();
				        }
				        try {
				            if (rs != null) rs.close();
				        } catch (Exception e) {
				            e.printStackTrace();
				        }
				    }
				    return -1; // DB 오류
				}
				
				
				//수강한 강좌 이름, 그에 대한 sum강좌료 매개변수에 날짜 추가
				public Map<String, Integer> sumSugang(Date stDate, Date edDate) throws SQLException {
				    String SQL = "SELECT ENROL.lectureName, SUM(ENROL.Price) AS TotalPrice"
				            + " FROM SUGANG"
				            + " JOIN ENROL ON SUGANG.erID = ENROL.erID"
				            + " WHERE SUGANG.suFlag = 0"
				            + " AND suDate BETWEEN ? AND ?"
				            + " GROUP BY ENROL.lectureName"
				            + " ORDER BY TotalPrice DESC"
				            + " LIMIT 5";

				    Connection conn = null;
				    PreparedStatement pstmt = null;
				    ResultSet rs = null;
				    Map<String, Integer> sumMap = new LinkedHashMap<>();

				    try {
				        conn = DatabaseUtil.getConnection();
				        pstmt = conn.prepareStatement(SQL);
				        pstmt.setDate(1, new java.sql.Date(stDate.getTime())); // 시작일 설정
				        pstmt.setDate(2, new java.sql.Date(edDate.getTime())); // 종료일 설정
				        rs = pstmt.executeQuery();

				        while (rs.next()) {
				            String lectureName = rs.getString(1);
				            int sum = rs.getInt(2);
				            sumMap.put(lectureName, sum);
				        }
				    } catch (SQLException e) {
				        e.printStackTrace();
				    } finally {
				        try {
				            if (rs != null) rs.close();
				        } catch (SQLException e) {
				            e.printStackTrace();
				        }
				        try {
				            if (pstmt != null) pstmt.close();
				        } catch (SQLException e) {
				            e.printStackTrace();
				        }
				        try {
				            if (conn != null) conn.close();
				        } catch (SQLException e) {
				            e.printStackTrace();
				        }
				    }

				    return sumMap;
				}
				//날짜 종료
				
				//날짜 수강환불금액 시작
				//수강 환불한 강좌 이름, 그에 대한 sum강좌료
				public Map<String, Integer> sumSugangRefund(Date stDate, Date edDate) throws SQLException {
				    String SQL = "SELECT ENROL.lectureName, SUM(ENROL.Price) AS TotalPrice"
				            + " FROM SUGANG"
				            + " JOIN ENROL ON SUGANG.erID = ENROL.erID"
				            + " WHERE SUGANG.suFlag = 1"
				            + " AND suDate BETWEEN ? AND ?"
				            + " GROUP BY ENROL.lectureName"
				            + " ORDER BY TotalPrice DESC"
				            + " LIMIT 5";
					
				    Connection conn = null;
				    PreparedStatement pstmt = null;
				    ResultSet rs = null;
				    Map<String, Integer> sumMap = new LinkedHashMap<>();				    

				    try {
				        conn = DatabaseUtil.getConnection();				        
				        pstmt = conn.prepareStatement(SQL);
				        pstmt.setDate(1, new java.sql.Date(stDate.getTime())); // 시작일 설정
				        pstmt.setDate(2, new java.sql.Date(edDate.getTime())); // 종료일 설정
				        rs = pstmt.executeQuery();

				        while (rs.next()) {
				            String lectureName = rs.getString(1);
				            int sum = rs.getInt(2);
				            sumMap.put(lectureName, sum);
				        }
				    } catch (SQLException e) {
				        e.printStackTrace();
				    } finally {
				        try { if (rs != null) rs.close(); } catch (SQLException e) { e.printStackTrace(); }
				        try { if (pstmt != null) pstmt.close(); } catch (SQLException e) { e.printStackTrace(); }
				        try { if (conn != null) conn.close(); } catch (SQLException e) { e.printStackTrace(); }
				    }

				    return sumMap;
				}
				//수강 수익 SELECT lectureName,sum(enrol.Price) FROM Sugang,Enrol WHERE suFlag = 0 and sugang.erID = enrol.erID;
				public int sumSugangAll(Date stDate, Date edDate) throws SQLException {
				    String SQL = "SELECT SUM(Price) FROM SUGANG, ENROL WHERE suFlag = 0 and SUGANG.erID = ENROL.erID and suDate BETWEEN ? AND ?";
				    Connection conn = null;
				    PreparedStatement pstmt = null;
				    ResultSet rs = null;
				    int sum = -1;

				    try {
				        conn = DatabaseUtil.getConnection();
				        pstmt = conn.prepareStatement(SQL);
				        pstmt.setDate(1, new java.sql.Date(stDate.getTime())); // 시작일 설정
				        pstmt.setDate(2, new java.sql.Date(edDate.getTime())); // 종료일 설정
				        rs = pstmt.executeQuery();

				        if (rs.next()) {
				            sum = rs.getInt(1);
				        }
				    } catch (SQLException e) {
				        e.printStackTrace();
				    } finally {
				        try { if (rs != null) rs.close(); } catch (SQLException e) { e.printStackTrace(); }
				        try { if (pstmt != null) pstmt.close(); } catch (SQLException e) { e.printStackTrace(); }
				        try { if (conn != null) conn.close(); } catch (SQLException e) { e.printStackTrace(); }
				    }

				    return sum;
				}				
				
				
				
				//환불 수익 SELECT sum(enrol.Price) FROM Sugang,Enrol WHERE suFlag = 1 and sugang.erID = enrol.erID;
				public int sumSugangRefundAll(Date stDate, Date edDate) throws SQLException {
				    String SQL = "SELECT SUM(Price) FROM SUGANG, ENROL WHERE suFlag = 1 and SUGANG.erID = ENROL.erID and suDate BETWEEN ? AND ?";
				    Connection conn = null;
				    PreparedStatement pstmt = null;
				    ResultSet rs = null;
				    int sum = -1;

				    try {
				        conn = DatabaseUtil.getConnection();
				        pstmt = conn.prepareStatement(SQL);
				        pstmt.setDate(1, new java.sql.Date(stDate.getTime())); // 시작일 설정
				        pstmt.setDate(2, new java.sql.Date(edDate.getTime())); // 종료일 설정
				        rs = pstmt.executeQuery();

				        if (rs.next()) {
				            sum = rs.getInt(1);
				        }
				    } catch (SQLException e) {
				        e.printStackTrace();
				    } finally {
				        try { if (rs != null) rs.close(); } catch (SQLException e) { e.printStackTrace(); }
				        try { if (pstmt != null) pstmt.close(); } catch (SQLException e) { e.printStackTrace(); }
				        try { if (conn != null) conn.close(); } catch (SQLException e) { e.printStackTrace(); }
				    }

				    return sum;
				}
				
				//수강 순수익
				public int getProfit(Date stDate, Date edDate) throws SQLException {
				    String SQL = "SELECT SUM(Price)-SUM(proprice) FROM SUGANG, ENROL WHERE suFlag = 0 and SUGANG.erID = ENROL.erID and suDate BETWEEN ? AND ?";
				    Connection conn = null;
				    PreparedStatement pstmt = null;
				    ResultSet rs = null;
				    int sum = -1;

				    try {
				        conn = DatabaseUtil.getConnection();
				        pstmt = conn.prepareStatement(SQL);
				        pstmt.setDate(1, new java.sql.Date(stDate.getTime())); // 시작일 설정
				        pstmt.setDate(2, new java.sql.Date(edDate.getTime())); // 종료일 설정
				        rs = pstmt.executeQuery();

				        if (rs.next()) {
				            sum = rs.getInt(1);
				        }
				    } catch (SQLException e) {
				        e.printStackTrace();
				    } finally {
				        try { if (rs != null) rs.close(); } catch (SQLException e) { e.printStackTrace(); }
				        try { if (pstmt != null) pstmt.close(); } catch (SQLException e) { e.printStackTrace(); }
				        try { if (conn != null) conn.close(); } catch (SQLException e) { e.printStackTrace(); }
				    }

				    return sum;
				}
		}
