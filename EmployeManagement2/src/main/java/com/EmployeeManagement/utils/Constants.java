package com.EmployeeManagement.utils;

import com.mysql.cj.x.protobuf.MysqlxCrud.Update;

public class Constants {

	public static final String  URL="jdbc:mysql://localhost:3306/webprojects";
	public static final String username="root";
	public static final String password="root";
	
	public static final String user_insert_query="INSERT INTO users (email, password) VALUES (?, ?)";
	public static final String user_get_query="select * from users where email=?";
	public static final String get_all_employess="select * from employees";
	
	public static final String add_employee="INSERT INTO employees (name, age, email, phone_number, salary) VALUES (?, ?, ?, ?, ?)";
	
	public static final String delete_employee="delete from employees where empid=?";
	
	public static final String get_single_employee="select * from employees where empid=?";
	
	public static final String update_employe="update employees set name=?,age=?,email=?,phone_number=?,salary=? where empid=?";
}
