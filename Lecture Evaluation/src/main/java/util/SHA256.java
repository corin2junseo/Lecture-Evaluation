package util;

import java.security.MessageDigest;

public class SHA256 {
	public static String getSHA256(String input) {
		StringBuffer result = new StringBuffer();
		try {
			MessageDigest digest = MessageDigest.getInstance("SHA-256");
			//사용자가 입력한 값을 sha256 알고리즘 적용
			byte[] salt = "Hello! This is Salt.".getBytes();
			//salt는 단순히 sha256을 설정하면 해킹쉬움 = salt 적용해야함
			digest.reset();
			digest.update(salt);
			byte[] chars = digest.digest(input.getBytes("UTF-8"));
			//해쉬한것을 chars배열에 담아줌
			for(int i=0; i<chars.length; i++) {
				String hex = Integer.toHexString(0xff&chars[i]);				
				if(hex.length() == 1) result.append("0");				
				result.append(hex);
			} //hex값을 chars의 인덱스를 &연산해줌
		}catch(Exception e) {
			e.printStackTrace();
		}
		return result.toString();
	} 
	
}
