<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Login | Ember's Office</title>
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(to right, #dbeafe, #e0f7fa);
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: flex-start;
            min-height: 100vh;
        }

        header {
            width: 100%;
            background-color: #4f46e5;
            color: white;
            padding: 20px 0;
            text-align: center;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
        }

        marquee {
            color: #348ec9;
            font-size: 1.2rem;
            font-weight: bold;
            margin: 10px 0;
        }

        .login-container {
            background-color: white;
            margin-top: 40px;
            padding: 30px 40px;
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0, 0, 0, 0.1);
            width: 350px;
        }

        h2 {
            color: #333;
            text-align: center;
            margin-bottom: 25px;
        }

        label {
            display: block;
            margin-top: 15px;
            margin-bottom: 5px;
            color: #444;
            font-weight: bold;
        }

        input[type="email"],
        input[type="text"] {
            width: 100%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 6px;
            box-sizing: border-box;
            font-size: 14px;
        }

        input[type="submit"] {
            width: 100%;
            padding: 12px;
            margin-top: 25px;
            background-color: #4f46e5;
            color: white;
            font-size: 16px;
            font-weight: bold;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        input[type="submit"]:hover {
            background-color: #3730a3;
        }

        p {
            margin-top: 20px;
            text-align: center;
            font-size: 14px;
            color: #555;
        }

        a {
            color: #4f46e5;
            text-decoration: none;
            font-weight: bold;
        }

        a:hover {
            text-decoration: underline;
        }

        .error-message {
            color: red;
            text-align: center;
            font-weight: bold;
            margin-bottom: 15px;
        }
    </style>
</head>
<body>

    <header>
        <h1>Welcome to Ember's Office</h1>
    </header>

    <marquee behavior="scroll" direction="left">
    Simplify HR, boost performance | your ultimate Employee Management Solution | easy to use, powerful results! @Created by Shaik Hussain
</marquee>

    <div class="login-container">
        <h2>Login</h2>

        <%-- Show error message if "error=true" in URL --%>
        <%
            String error = request.getParameter("error");
            if ("true".equals(error)) {
        %>
            <div class="error-message">Invalid email or password. Please try again.</div>
        <% } %>

        <form action="login" method="post">
            <label for="email">Email</label>
            <input type="email" name="email" placeholder="Enter your email" required>

            <label for="password">Password</label>
            <input type="text" name="password" placeholder="Enter your password" required>

            <input type="submit" value="Login">
        </form>

        <p>Are you a new user? <a href="signup.jsp">Signup</a></p>
    </div>

</body>
</html>
