package com.EmployeeManagement.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.EmployeeManagement.Model.Employee;
import com.EmployeeManagement.utils.Constants;
import com.EmployeeManagement.utils.DbConnection;

public class EmployeeDao {

	List<Employee>employees=new ArrayList<>();
	
	
	
	public List<Employee> getAllEmployees() {
		Connection connection;
		
		try {
			connection = DbConnection.getConnection();
			PreparedStatement statement = connection.prepareStatement(Constants.get_all_employess);
			ResultSet resultSet = statement.executeQuery();
			
			while(resultSet.next())
			{
				 int empid=Integer.parseInt(resultSet.getString(1));
				 String name=resultSet.getString(2);
				 int age=resultSet.getInt(3);
				 String email=resultSet.getString(4);
				 String phone_number=resultSet.getString(5);
			 double  salary=resultSet.getDouble(6);
			 
			 Employee emp=new Employee(empid,name,age,email,phone_number,salary);
			 employees.add(emp);
			}
			return employees;
			
		} catch (ClassNotFoundException | SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return employees;
		
		
	}
	
	public void add_employee(Employee employee)
	{
		try {
			Connection connection = DbConnection.getConnection();
			PreparedStatement statement = connection.prepareStatement(Constants.add_employee);
			statement.setString(1, employee.getName());
			statement.setInt(2, employee.getAge());
			statement.setString(3, employee.getEmail());
			statement.setString(4, employee.getPhone_number());
			statement.setDouble(5, employee.getSalary());
			statement.executeUpdate();
			
			
		} catch (ClassNotFoundException | SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}
	
	public void delete_employee(int empid)
	{
		try {
			Connection connection = DbConnection.getConnection();
			PreparedStatement statement = connection.prepareStatement(Constants.delete_employee);
			statement.setInt(1, empid);
			statement.executeUpdate();
		} catch (ClassNotFoundException | SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}
	
	public Employee getEmployee(int empid)
	{
		Employee employee=null;
	
		try {
			Connection connection = DbConnection.getConnection();
			PreparedStatement statement = connection.prepareStatement(Constants.get_single_employee);
			statement.setInt(1, empid);
			ResultSet resultSet = statement.executeQuery();
		
			while(resultSet.next())
			{
				String name = resultSet.getString(2);
				int age = resultSet.getInt(3);
				 String email=resultSet.getString(4);
				 String phone_number=resultSet.getString(5);
				 double  salary=resultSet.getDouble(6);
				 
				 employee=new Employee(empid,name,age,email,phone_number,salary);
			
			}
		} catch (ClassNotFoundException | SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return employee;
		
	
}
	
	
	public void Updateemployee(Employee employee)
	{
		
		try {
			Connection connection = DbConnection.getConnection();
			PreparedStatement statement = connection.prepareStatement(Constants.update_employe);
			statement.setString(1, employee.getName());
			statement.setInt(2, employee.getAge());
			statement.setString(3, employee.getEmail());
			statement.setString(4, employee.getPhone_number());
			statement.setDouble(5, employee.getSalary());
			statement.setInt(6, employee.getEmpid());
			statement.executeUpdate();
			
		} catch (ClassNotFoundException | SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}
}
