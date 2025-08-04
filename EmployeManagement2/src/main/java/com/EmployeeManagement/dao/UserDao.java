package com.EmployeeManagement.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.EmployeeManagement.Model.User;
import com.EmployeeManagement.utils.Constants;
import com.EmployeeManagement.utils.DbConnection;

public class UserDao {
	 Constants constants=new Constants();
	public void saveUser(User user) throws SQLException, ClassNotFoundException
	{
		Connection connection;
		try {
			 connection = DbConnection.getConnection();
			PreparedStatement statement = connection.prepareStatement(Constants.user_insert_query);
			statement.setString(1, user.getEmail());
			statement.setString(2, user.getPassword());
			statement.executeUpdate();
			
		} catch (SQLException | ClassNotFoundException e) {
			// TODO: handle exception
			e.printStackTrace();
		}
		
	}
	
	
	public boolean validateUser(User user) 
	{
		Connection connection;
		try {
			connection = DbConnection.getConnection();
			PreparedStatement statement = connection.prepareStatement(constants.user_get_query);
			statement.setString(1, user.getEmail());
			ResultSet resultSet = statement.executeQuery();
			
			String email=null;
			String password=null;
			
			while(resultSet.next())
			{
				 email = resultSet.getString(1);
				 password=resultSet.getString(2);
			}
			return user.getEmail().equals(email) &&user.getPassword().equals(password);
			
		} catch (ClassNotFoundException | SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return false;
		
		
		
		
	}
}
