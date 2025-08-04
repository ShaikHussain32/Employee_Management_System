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

/**
 * Servlet implementation class EmployeeServlet
 */
@WebServlet("/EmployeeServlet")
public class EmployeeServlet extends HttpServlet {
	
	@Override
		protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
			// TODO Auto-generated method stub
			doPost(req, resp);
		}
    
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		EmployeeDao employeeDao=new EmployeeDao();
		
		List<Employee>allemployees=employeeDao.getAllEmployees();
		request.setAttribute("empList", allemployees);
		
		RequestDispatcher requestDispatcher = request.getRequestDispatcher("employee.jsp");
		requestDispatcher.forward(request, response);
	
	}

	
	

}
