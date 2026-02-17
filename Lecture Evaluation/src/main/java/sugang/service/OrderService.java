package sugang.service;

import java.util.ArrayList;

import sugang.SugangDAO;
import sugang.SugangDTO;

public class OrderService {
	private static OrderService orderService = new OrderService();
	public static OrderService getInstance() {
		return orderService;
	}
	
	//해당 아이디의 수강 목록
	public ArrayList<SugangDTO> getSugangList(String userid) throws Exception{
		SugangDAO sugangDAO = new SugangDAO();
		return  sugangDAO.getSugangList(userid);
	}
	
	//주문 전체 목록
	public ArrayList<SugangDTO> getSugangAllList() throws Exception{
		SugangDAO sugangDAO = new SugangDAO();
		return  sugangDAO.getSugangAllList();
	}
	/*
	//주문 확정
	public void orderConfirm(String orderId) throws Exception{
		OrderDao.getInstance().orderConfirm(orderId);
	}
	//매출 조회
	public int orderAmount(String Date) throws Exception {
		return OrderDao.getInstance().orderAmount(Date);		
	}*/
}