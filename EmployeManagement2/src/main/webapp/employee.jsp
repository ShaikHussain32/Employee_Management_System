<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="com.EmployeeManagement.Model.Employee" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Employee Dashboard</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 20px;
            background: #f4f6f8;
        }

        h1 {
            color: #2c3e50;
            text-align: center;
        }

        .nav {
            text-align: center;
            margin-bottom: 20px;
        }

        .nav a {
            text-decoration: none;
            color: white;
            background-color: #3498db;
            padding: 10px 20px;
            border-radius: 5px;
            margin: 0 10px;
            font-weight: bold;
            transition: 0.3s ease;
        }

        .nav a:hover {
            background-color: #2980b9;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background-color: white;
            box-shadow: 0 4px 8px rgba(0,0,0,0.05);
        }

        th, td {
            padding: 12px;
            text-align: center;
            border-bottom: 1px solid #e0e0e0;
        }

        th {
            background-color: #34495e;
            color: white;
        }

        tr:hover {
            background-color: #f2f2f2;
        }

        .action-links a {
            text-decoration: none;
            padding: 6px 12px;
            border-radius: 4px;
            margin: 0 3px;
            font-size: 14px;
        }

        .update {
            background-color: #27ae60;
            color: white;
        }

        .delete {
            background-color: #e74c3c;
            color: white;
        }

        .footer {
            text-align: center;
            margin-top: 40px;
            font-size: 14px;
            color: #888;
        }
    </style>
</head>
<body>

<h1 style="text-align: center; color: #2c3e50;">
    Welcome, <%= session.getAttribute("email") != null ? ((String)session.getAttribute("email")).split("@")[0] : "Guest" %> to Ember's Office.
</h1>


<div class="nav">
    <a href="addEmployee.jsp"> Add Employee</a>
    <a href="index.html"> Logout</a>
</div>



<h2 style="text-align:center; color:#2c3e50;"> Employee Records</h2>

<table>
    <tr>
        <th>Emp ID</th>
        <th>Name</th>
        <th>Age</th>
        <th>Email</th>
        <th>Phone Number</th>
        <th>Salary (₹)</th>
        <th>Update</th>
        <th>Delete</th>
       
    </tr>

    <%
        List<Employee> emplist = (List<Employee>) request.getAttribute("empList");
        if (emplist != null && !emplist.isEmpty()) {
            for (Employee emp : emplist) {
    %>
    <tr>
        <td><%= emp.getEmpid() %></td>
        <td><%= emp.getName() %></td>
        <td><%= emp.getAge() %></td>
        <td><%= emp.getEmail() %></td>
        <td><%= emp.getPhone_number() %></td>
        <td>₹ <%= emp.getSalary() %></td>
        <td class="action-links">
            <a class="update" href="updateemp.jsp?empid=<%= emp.getEmpid() %>">Update</a>
        </td>
        <td class="action-links">
            <a class="delete" href="delete?id=<%= emp.getEmpid() %>">Delete</a>
        </td>
    </tr>
    <%
            }
        } else {
    %>
    <tr>
        <td colspan="8" style="color: #888;">No employee data available.</td>
    </tr>
    <%
        }
    %>
</table>

<div class="footer">
    © 2025 Ember's Office | All rights reserved @shaik hussain .
</div>

</body>
</html>
