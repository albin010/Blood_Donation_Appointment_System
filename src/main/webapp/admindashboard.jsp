<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Dashboard Sidebar</title>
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
        padding-top: 20px;
        box-shadow: 2px 0 5px rgba(0,0,0,0.1);
    }

    .sidebar a {
        padding: 15px 20px;
        text-decoration: none;
        color: white;
        font-weight: bold;
        margin: 5px 0;
        border-radius: 6px;
        transition: background-color 0.3s, transform 0.2s;
    }

    .sidebar a:hover {
        background-color: #b71c1c;
        transform: scale(1.05);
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
        transition: background-color 0.3s;
    }

    .logout-btn:hover {
        background-color: #b71c1c;
    }

    /* Main content area */
    .main-content {
        margin-left: 220px;
        padding: 0;
    }

    iframe {
        width: 100%;
        height: 100vh;
        border: none;
    }
</style>
</head>
<body>

<!-- Sidebar Navigation -->
<div class="sidebar">
    <a href="appointmentstatues.jsp" target="contentFrame">Update Status</a>
    <a href="bloodbank.jsp" target="contentFrame">Blood Available in the Bank</a>
    <a href="appointmentdatainfo.jsp" target="contentFrame">Appointment Status</a>
</div>

<!-- Logout -->
<a href="index.html" class="logout-btn">Logout</a>

<!-- Main Content Area -->
<div class="main-content">
    <iframe name="contentFrame" src="welcome.jsp"></iframe>
</div>

</body>
</html>
