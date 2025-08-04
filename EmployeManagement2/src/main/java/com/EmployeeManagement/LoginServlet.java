package com.EmployeeManagement;

import java.io.IOException;
import java.sql.SQLException;

import com.EmployeeManagement.Model.User;
import com.EmployeeManagement.dao.UserDao;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
	UserDao userDao=new UserDao();
	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		String email = request.getParameter("email");
		String password = request.getParameter("password");
		
		
		User user=new User(email,password);
		boolean validateUser = userDao.validateUser(user);
		
		if(validateUser)
		{
			HttpSession session = request.getSession();
			session.setAttribute("email",user.getEmail());
			RequestDispatcher requestDispatcher = request.getRequestDispatcher("/EmployeeServlet");
			requestDispatcher.forward(request, response);
		}
		else {
			
		
			
			    response.sendRedirect("login.jsp?error=true");

//			RequestDispatcher requestDispatcher = request.getRequestDispatcher("index.html");
//			requestDispatcher.forward(request, response);
		
		
		}
	}
}
