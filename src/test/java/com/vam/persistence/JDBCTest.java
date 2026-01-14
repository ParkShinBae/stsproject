package com.vam.persistence;

import java.sql.Connection;
import java.sql.DriverManager;

import org.junit.Test;

import static org.junit.Assert.fail;


public class JDBCTest {

	static {
		try {
			Class.forName("oracle.jdbc.driver.OracleDriver");
		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	@Test
	public void testConnection() {
		try (Connection con = DriverManager.getConnection("jdbc:oracle:thin:@stsdb_medium?TNS_ADMIN=C:/sts/Wallet_stsdb", "stsproject", "Oraclejot12!")) {
			System.out.println(con);
		} catch (Exception e) {
			fail(e.getMessage());
		}

	}

}
