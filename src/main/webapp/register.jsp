<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="com.mvc.beanclass.Register"%>
<%@ page import="com.mvc.dao.BloodDonationDAO"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Register - Blood Donation</title>
<style>
    body {
        margin: 0;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background-color: #f5f5f5;
        display: flex;
        justify-content: center;
        align-items: center;
        min-height: 100vh;
    }

    .register-container {
        background-color: #fff;
        padding: 40px 35px;
        border-radius: 12px;
        box-shadow: 0 6px 20px rgba(0,0,0,0.15);
        width: 400px;
    }

    .register-container h2 {
        color: #d32f2f;
        text-align: center;
        margin-bottom: 25px;
        font-size: 26px;
    }

    .register-container label {
        display: block;
        margin-bottom: 5px;
        font-weight: bold;
        color: #333;
    }

    .register-container input[type="text"],
    .register-container input[type="password"],
    .register-container input[type="date"],
    .register-container select {
        width: 100%;
        padding: 10px 12px;
        margin-bottom: 15px;
        border: 1px solid #ccc;
        border-radius: 6px;
        font-size: 15px;
    }

    .register-container input[type="checkbox"] {
        margin-right: 8px;
    }

    .register-container input[type="submit"] {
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

    .register-container input[type="submit"]:hover {
        background-color: #b71c1c;
    }

    .register-container h6 {
        font-size: 12px;
        color: #555;
        margin-bottom: 10px;
    }
</style>
</head>
<body>
    <div class="register-container">
        <h2>Register</h2>
        <form method="post" action="register.jsp">
            <label>Name:</label>
            <input type="text" name="name" placeholder="Enter Your Name" required />
            
            <label>Address:</label>
            <input type="text" name="contactinfo" placeholder="Enter Your Address" required />
            
            <label>Email:</label>
            <input type="text" name="email" placeholder="Enter Your Email" required />
            
            <label>Date of Birth:</label>
            <input type="date" name="date" required />
            
            <label>Gender:</label>
            <select name="gender">
                <option>MALE</option>
                <option>FEMALE</option>
                <option>OTHER</option>
            </select>
            
            <label>Blood Group:</label>
            <select name="bloodgroup">
                <option>A+</option>
                <option>A-</option>
                <option>B+</option>
                <option>B-</option>
                <option>O+</option>
                <option>O-</option>
                <option>AB+</option>
                <option>AB-</option>
            </select>
            
            <label>Phone Number:</label>
            <input type="text" name="phonenumber" placeholder="Enter Phone Number" required />
            
            <label>Password:</label>
            <input type="password" name="password" placeholder="Enter Password" required />
            
            <h6>By registering, you agree to our terms and conditions.</h6>
            <label><input type="checkbox" value="1" name="dtrue" required> I agree</label>
            
            <input type="submit" name="submit" value="Register">
        </form>

        <% 
        String name = request.getParameter("name");
        if(name != null){
            Register register = new Register();
            register.setName(request.getParameter("name"));
            register.setContactinfo(request.getParameter("contactinfo"));
            register.setEmail(request.getParameter("email"));
            register.setDate(request.getParameter("date"));
            register.setGender(request.getParameter("gender"));
            register.setBloodgroup(request.getParameter("bloodgroup"));
            register.setPhonenumber(request.getParameter("phonenumber"));
            register.setPassword(request.getParameter("password"));
            register.setDtrue(request.getParameter("dtrue"));
            
            boolean flag = BloodDonationDAO.AddUser(register);
            if(flag){
                response.sendRedirect("login.jsp");
            } else {
                out.println("<p style='color:red; text-align:center;'>Registration Failed!</p>");
            }
        }
        %>
    </div>
</body>
</html>
