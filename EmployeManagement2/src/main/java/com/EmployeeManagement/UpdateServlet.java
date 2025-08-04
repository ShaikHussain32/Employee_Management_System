package com.EmployeeManagement;

import java.io.IOException;

import com.EmployeeManagement.Model.Employee;
import com.EmployeeManagement.dao.EmployeeDao;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@WebServlet("/UpdateServlet")
public class UpdateServlet extends HttpServlet {
	
 @Override
protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
	// TODO Auto-generated method stub
	doPost(req, resp);
}
 
 @Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
	 	int empid=Integer.parseInt(request.getParameter("empid"));
	 	String name = request.getParameter("name");
		int age = Integer.parseInt(request.getParameter("age"));
		String email = request.getParameter("email");
		String phone_number = request.getParameter("phone_number");
		double salary = Double.parseDouble(request.getParameter("salary"));
		Employee employee=new Employee(empid,name,age,email,phone_number,salary);
		
		EmployeeDao employeeDao=new EmployeeDao();
		employeeDao.Updateemployee(employee);
		
		response.sendRedirect("EmployeeServlet");
	}
}
