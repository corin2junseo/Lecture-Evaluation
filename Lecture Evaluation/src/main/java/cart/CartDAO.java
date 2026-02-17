package cart;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import cartList.CartListDTO;
import enrol.EnrolDTO;
import sugang.SugangDTO;
import util.DatabaseUtil;

public class CartDAO {
	//카트 불러오기
	public ArrayList<CartListDTO> getCartList(String userid) {
	    ArrayList<CartListDTO> cartList = null;
	    String SQL = "";
	    Connection conn = null;
	    PreparedStatement pstmt = null;
	    ResultSet rs = null;
	    try {
	    	SQL = "select c.cartID, c.userid, c.erID, c.cartStock, e.lectureName, e.erImg, e.price from cart c , enrol e where c.erID = e.erID and userid = ?";
	        conn = DatabaseUtil.getConnection();
	        pstmt = conn.prepareStatement(SQL);
	        pstmt.setString(1, userid);	        
	        rs = pstmt.executeQuery();
	        cartList = new ArrayList<CartListDTO>(); // cartList 초기화 추가
	        while (rs.next()) {
	        	CartListDTO cart = new CartListDTO(
	        		    rs.getInt(1),
	        		    rs.getString(2),	        		    
	        		    rs.getInt(3),
	        		    rs.getInt(4),
	        		    rs.getString(5),
	        		    rs.getString(6),
	        		    rs.getInt(7)	        		   
	        		);
	        	cartList.add(cart); // cartList에 데이터 추가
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
	    return cartList; // cartList 반환
	}
	
	
	
		
	
	
	public CartListDTO makeCartFromResultSet(ResultSet rs) throws SQLException {
		CartListDTO cartList = new CartListDTO();
		cartList.setCartID(rs.getInt("cartID"));
		cartList.setUserid(rs.getString("userid"));
		cartList.setErID(rs.getInt("erID"));
		cartList.setCartStock(rs.getInt("cartStock"));
		cartList.setLectureName(rs.getString("lectureName"));
		cartList.setErImg(rs.getString("erImg"));
		cartList.setPrice(rs.getInt("price"));
		return cartList;
	}
	
	//카트 삭제
	public void cartDelete(int cartID) throws SQLException{
		// TODO Auto-generated method stub
		Connection conn = null;
		PreparedStatement pstmt = null;
		System.out.println("erID delete: "+cartID);
		try {
			conn = DatabaseUtil.getConnection();
			pstmt = conn.prepareStatement("delete from cart where cartID = ?");
			pstmt.setInt(1, cartID);
			pstmt.executeUpdate();
			
		}catch(Exception e) {
			e.printStackTrace();
		}finally {
			if(pstmt!=null) {
				pstmt.close();
			}
			if(conn!=null) {
				conn.close();
			}
		}
	}
	
	//카트에 있는 거 주문하기 주문 후 카트 내용 삭제
	public void SugangCart(SugangDTO sugang) throws SQLException{
		// TODO Auto-generated method stub
		Connection conn = null;
		PreparedStatement pstmt = null;
		//카트 내용 전체 삭제하기
		PreparedStatement pstmt2 = null;
		//강좌 정원 -1 
		PreparedStatement pstmt3 = null;
		try {
			String sql = "insert into sugang values(?,?,?,?,0)";
			System.out.println("sugang: "+"userId: "+sugang.getUserid()+"suDate:"+sugang.getSuDate());
			
			conn = DatabaseUtil.getConnection();
			pstmt = conn.prepareStatement(sql);
			pstmt.setInt(1, sugang.getSuID());
			pstmt.setString(2, sugang.getUserid());
			pstmt.setInt(3, sugang.getErID());
			pstmt.setDate(4, sugang.getSuDate());					
			pstmt.executeUpdate();
			
			//카트 내용 삭제하기
			pstmt2 = conn.prepareStatement("delete from cart");
			pstmt2.executeUpdate();
			
			//강좌수량 -1
			pstmt3 = conn.prepareStatement("update enrol set erStock = erStock - 1 where erID = ?");						
			
			pstmt3.setInt(1,sugang.getErID());						
			pstmt3.executeUpdate();
		}catch(Exception e) {
			e.printStackTrace();
		}finally {
			if(pstmt!=null) {
				pstmt.close();
			}
			if(pstmt2!=null) {
				pstmt2.close();
			}
			if(pstmt3!=null) {
				pstmt3.close();
			}
			if(conn!=null) {
				conn.close();
			}
		}
	}
}

