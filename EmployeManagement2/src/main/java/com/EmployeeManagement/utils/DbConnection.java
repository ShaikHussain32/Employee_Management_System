package com.EmployeeManagement.utils;

import java.awt.Container;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class DbConnection {

	private static  Connection connection =null;
	
	
	public static Connection getConnection() throws SQLException, ClassNotFoundException {
		
		
		Class.forName("com.mysql.cj.jdbc.Driver");
		
			if(connection==null)
			{
				 connection = DriverManager.getConnection(Constants.URL,Constants.username,Constants.password);
				 
				
			}
			
			return connection;
		
		
	}
}