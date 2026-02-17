package cartList;

public class CartListDTO {
	int cartID;
	String userid;
	int erID;
	int cartStock;
	String lectureName;
	String erImg;
	int price;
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
	public String getLectureName() {
		return lectureName;
	}
	public void setLectureName(String lectureName) {
		this.lectureName = lectureName;
	}
	public String getErImg() {
		return erImg;
	}
	public void setErImg(String erImg) {
		this.erImg = erImg;
	}
	public int getPrice() {
		return price;
	}
	public void setPrice(int price) {
		this.price = price;
	}
	public CartListDTO(int cartID, String userid, int erID, int cartStock, String lectureName, String erImg,
			int price) {
		super();
		this.cartID = cartID;
		this.userid = userid;
		this.erID = erID;
		this.cartStock = cartStock;
		this.lectureName = lectureName;
		this.erImg = erImg;
		this.price = price;
	}
	
	public CartListDTO() {
		
	}
}
