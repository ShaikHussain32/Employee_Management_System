<%@page import="com.EmployeeManagement.Model.Employee"%>
<%@page import="com.EmployeeManagement.dao.EmployeeDao"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="com.EmployeeManagement.utils.Constants"%>
<%@page import="java.io.Console"%>
<%@page import="java.sql.Connection"%>
<%@page import="com.EmployeeManagement.utils.DbConnection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import ="java.util.*" %>
<%@ page import ="com.EmployeeManagement.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Employee - Ember's Office</title>
<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(to right, #a8edea, #fed6e3);
        margin: 0;
        padding: 0;
        display: flex;
        height: 100vh;
        justify-content: center;
        align-items: center;
    }
    .form-container {
        background-color: #ffffff;
        padding: 30px 40px;
        border-radius: 12px;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
        width: 420px;
    }
    h1 {
        text-align: center;
        color: #2c3e50;
        margin-bottom: 25px;
    }
    label {
        font-weight: bold;
        display: block;
        margin-top: 12px;
        color: #34495e;
    }
    input[type="text"],
    input[type="number"],
    input[type="email"] {
        width: 100%;
        padding: 10px;
        margin-top: 6px;
        border: 1px solid #ccc;
        border-radius: 8px;
        box-sizing: border-box;
    }
    .readonly-value {
        display: inline-block;
        padding: 10px;
        background-color: #f1f1f1;
        border-radius: 6px;
        font-weight: bold;
        margin-left: 10px;
    }
    input[type="submit"] {
        width: 100%;
        padding: 12px;
        margin-top: 25px;
        background-color: #2980b9;
        color: white;
        font-weight: bold;
        border: none;
        border-radius: 8px;
        cursor: pointer;
    }
    input[type="submit"]:hover {
        background-color: #3498db;
    }
</style>
</head>
<body>

<%
    int empid = Integer.parseInt(request.getParameter("empid"));
    EmployeeDao employeeDao = new EmployeeDao();
    Employee employee = employeeDao.getEmployee(empid);
%>

<div class="form-container">
    <h1>Update Employee</h1>
    <form action="UpdateServlet" method="post">
        <input type="hidden" name="empid" value="<%= employee.getEmpid() %>">
        <label>Employee ID</label>
        <div class="readonly-value"><%= employee.getEmpid() %></div>

        <label for="name">Name</label>
        <input type="text" name="name" value="<%= employee.getName() %>" required>

        <label for="age">Age</label>
        <input type="number" name="age" value="<%= employee.getAge() %>" required>

        <label for="email">Email</label>
        <input type="text" name="email" value="<%= employee.getEmail() %>" required>

        <label for="phone_number">Phone Number</label>
        <input type="text" name="phone_number" value="<%= employee.getPhone_number() %>" required>

        <label for="salary">Salary</label>
        <input type="number" name="salary" value="<%= employee.getSalary() %>" required>

        <input type="submit" value="Update Details">
    </form>
</div>

</body>
</html>
