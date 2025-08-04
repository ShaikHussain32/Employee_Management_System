<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Employee - Ember's Office</title>
<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: #f4f6f8;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
    }
    .form-container {
        background-color: #fff;
        padding: 30px 40px;
        border-radius: 12px;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
        width: 400px;
    }
    h3 {
        text-align: center;
        color: #2c3e50;
        margin-bottom: 25px;
    }
    label {
        font-weight: bold;
        color: #34495e;
        display: block;
        margin-top: 10px;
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
    input[type="submit"] {
        width: 100%;
        padding: 12px;
        margin-top: 20px;
        background-color: #27ae60;
        color: white;
        font-weight: bold;
        border: none;
        border-radius: 8px;
        cursor: pointer;
    }
    input[type="submit"]:hover {
        background-color: #2ecc71;
    }
</style>
</head>
<body>
    <div class="form-container">
        <h3>Add Employee Details</h3>
        <form action="addemployeeservlet" method="post">
            <label for="name">Name</label>
            <input type="text" name="name" placeholder="Enter full name" required>

            <label for="age">Age</label>
            <input type="number" name="age" placeholder="Enter age" required>

            <label for="email">Email</label>
            <input type="email" name="email" placeholder="Enter email address" required>

            <label for="phone_number">Phone Number</label>
            <input type="text" name="phone_number" placeholder="Enter phone number" required>

            <label for="salary">Salary</label>
            <input type="number" name="salary" placeholder="Enter salary" required>

            <input type="submit" value="Add Employee">
        </form>
    </div>
</body>
</html>
