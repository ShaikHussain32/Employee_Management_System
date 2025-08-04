package com.EmployeeManagement;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import com.EmployeeManagement.Model.Employee;
import com.EmployeeManagement.dao.EmployeeDao;


@WebServlet("/addemployeeservlet")
public class addemployeeservlet extends HttpServlet {
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		//int empid=Integer.parseInt("empid");
		String name = request.getParameter("name");
		int age = Integer.parseInt(request.getParameter("age"));
		String email = request.getParameter("email");
		String phone_number = request.getParameter("phone_number");
		double salary = Double.parseDouble(request.getParameter("salary"));
	
		Employee employee=new Employee(name,age,email,phone_number,salary);
			EmployeeDao employeeDao=new EmployeeDao();
			employeeDao.add_employee(employee);
			
			 

			RequestDispatcher requestDispatcher = request.getRequestDispatcher("EmployeeServlet");
			requestDispatcher.forward(request, response);		
	}
		

}

