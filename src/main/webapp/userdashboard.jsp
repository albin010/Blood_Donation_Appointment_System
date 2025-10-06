<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Admin Dashboard Sidebar</title>
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
<style>
body {
    margin: 0;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background-color: #f5f5f5;
}

/* Sidebar */
.sidebar {
    height: 100vh;
    width: 220px;
    position: fixed;
    top: 0;
    left: 0;
    background-color: #d32f2f; 
    display: flex;
    flex-direction: column;
    padding-top: 40px;
    box-shadow: 2px 0 5px rgba(0,0,0,0.1);
}

.sidebar a {
    padding: 15px 20px;
    text-decoration: none;
    color: white;
    font-weight: bold;
    margin: 5px 10px;
    border-radius: 6px;
    display: flex;
    align-items: center;
    transition: all 0.3s ease;
}

.sidebar a i {
    margin-right: 12px;
    font-size: 18px;
}

.sidebar a:hover {
    background-color: #b71c1c;
    transform: translateX(5px);
}

/* Logout button */
.logout-btn {
    position: fixed;
    top: 15px;
    right: 20px;
    background-color: #d32f2f;
    color: white;
    padding: 10px 15px;
    text-decoration: none;
    border-radius: 6px;
    font-weight: bold;
    transition: 0.3s;
}

.logout-btn:hover {
    background-color: #b71c1c;
}

/* Main content area */
.main-content {
    margin-left: 220px;
    padding: 30px;
}
</style>
</head>
<body>

<!-- Sidebar Navigation -->
<div class="sidebar">
    <a href="bloodbank.jsp" target="contentFrame"><i class="fas fa-tint"></i>Blood Bank</a>
    <a href="appointment.jsp" target="contentFrame"><i class="fas fa-calendar-check"></i>Appointment System</a>
    <a href="adminconform.jsp" target="contentFrame"><i class="fas fa-history"></i>History</a>
</div>

<!-- Logout Button -->
<a href="index.html" class="logout-btn"><i class="fas fa-sign-out-alt"></i> Logout</a>

<!-- Main Content Area -->
<div class="main-content">
    <iframe name="contentFrame" src="welcome.jsp" style="width:100%; height:100vh; border:none; border-radius:10px;"></iframe>
</div>

</body>
</html>
