package util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DatabaseUtil {
	public static Connection getConnection() {
		Connection conn = null;
		
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/LectureEvaluation?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC&useUnicode=true&characterEncoding=EUC_KR","root","inhatc!@34");
			System.out.println("DB연결 성공!!");
		}catch(Exception e) {
			System.out.println("DB연결 실패!!");

			e.printStackTrace();
		}finally {
			
		}
		return conn;
	}
}
