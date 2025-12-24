package com.db;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {
	private static final String URL = "jdbc:mysql://localhost:3306/fgt";
    private static final String USER = "root";
    private static final String PASSWORD = "root";
    private static Connection conn = null;
    
    public static Connection getConnection() {
    	try {
        	Class.forName("com.mysql.cj.jdbc.Driver");
        	conn = DriverManager.getConnection(URL,USER,PASSWORD);
        }
        catch(Exception e){
        	e.printStackTrace();
        }
    	return conn;
    }
    
}
