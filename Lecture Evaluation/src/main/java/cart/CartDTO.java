package cart;

public class CartDTO {
	int cartID;
	String userid;
	int erID;
	int cartStock;
	
	public int getCartID() {
		return cartID;
	}
	public void setCartID(int cartID) {
		this.cartID = cartID;
	}
	public String getUserid() {
		return userid;
	}
	public void setUserid(String userid) {
		this.userid = userid;
	}
	public int getErID() {
		return erID;
	}
	public void setErID(int erID) {
		this.erID = erID;
	}
	public int getCartStock() {
		return cartStock;
	}
	public void setCartStock(int cartStock) {
		this.cartStock = cartStock;
	}
	
	
	
	public CartDTO(int cartID, String userid, int erID, int cartStock) {
		super();
		this.cartID = cartID;
		this.userid = userid;
		this.erID = erID;
		this.cartStock = cartStock;
	}
	public CartDTO() {
		
	}
}
