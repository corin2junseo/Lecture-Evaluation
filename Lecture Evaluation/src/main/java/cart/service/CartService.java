package cart.service;

import java.util.List;

import cart.CartDAO;
import cartList.CartListDTO;
import sugang.SugangDTO;

public class CartService {
	private static CartService cartService = new CartService();
	public static CartService getInstance() {
		return cartService;
	}
	
	//카트 리스트 불러오기
	public List<CartListDTO> getCartList(String userid) throws Exception{
		CartDAO cartDAO = new CartDAO();		
		return cartDAO.getCartList(userid);
	}
	
	//카트 삭제
	public void cartDelete(int cartID) throws Exception{
		CartDAO cartDAO = new CartDAO();
		cartDAO.cartDelete(cartID);
	}	
	//주문 하기
	public void orderCart(SugangDTO sugang) throws Exception{	
		CartDAO cartDAO = new CartDAO();
		cartDAO.SugangCart(sugang);
		//CartDao.getInstance().orderCart(order);
	}
	
}