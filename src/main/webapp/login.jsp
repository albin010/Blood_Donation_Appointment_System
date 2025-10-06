<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="com.mvc.beanclass.Login"%>
<%@ page import="com.mvc.dao.BloodDonationDAO"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Login - Blood Donation</title>
<style>
    body {
        margin: 0;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background-color: #f5f5f5;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
         background-color:#FF5C5C;
    }

    .login-container {
        background-color: #fff;
        padding: 40px 35px;
        border-radius: 12px;
        box-shadow: 0 6px 20px rgba(0,0,0,0.15);
        width: 350px;
        text-align: center;
    }

    .login-container h2 {
        color: #d32f2f;
        margin-bottom: 25px;
        font-size: 26px;
    }

    .login-container input[type="text"],
    .login-container input[type="password"] {
        width: 100%;
        padding: 12px 15px;
        margin: 10px 0 15px 0;
        border: 1px solid #ccc;
        border-radius: 6px;
        font-size: 16px;
    }

    .login-container input[type="submit"] {
        width: 100%;
        padding: 12px;
        border: none;
        border-radius: 6px;
        background-color: #d32f2f;
        color: white;
        font-size: 18px;
        font-weight: bold;
        cursor: pointer;
        transition: background-color 0.3s;
    }

    .login-container input[type="submit"]:hover {
        background-color: #b71c1c;
    }

    .login-container a {
        color: #d32f2f;
        text-decoration: none;
        display: block;
        margin-top: 15px;
    }

    .login-container a:hover {
        text-decoration: underline;
    }

    .error-msg {
        color: #d32f2f;
        margin-bottom: 15px;
        font-weight: bold;
        font-size: 14px;
    }
</style>
</head>
<body>
    <div class="login-container">
        <h2>Login</h2>

        <% 
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String errorMessage = null;

        if (email != null && password != null) {
            Login login = new Login();
            login.setEmail(email);
            login.setPassword(password);
            BloodDonationDAO.checklogin(login);
            String role = login.getRole();

            if ("Admin".equalsIgnoreCase(role)) {
                response.sendRedirect("admindashboard.jsp");
            } else if ("User".equalsIgnoreCase(role)) {
                response.sendRedirect("userdashboard.jsp");
            } else {
                errorMessage = "Invalid Email or Password!";
            }
        }

        if (errorMessage != null) {
        %>
            <div class="error-msg"><%= errorMessage %></div>
        <% } %>

        <form method="post" action="login.jsp">
            <input type="text" name="email" placeholder="Enter Your Email" required />
            <input type="password" name="password" placeholder="Enter Your Password" required />
            <input type="submit" value="Login" />
        </form>
        <a href="register.jsp">New User? Register Here</a>
    </div>
</body>
</html>
