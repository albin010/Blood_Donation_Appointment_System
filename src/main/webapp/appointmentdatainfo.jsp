<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.util.*, com.mvc.beanclass.BloodAppointment, com.mvc.dao.BloodDonationDAO" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Today's Donors</title>
<style>
body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    margin: 40px;
    background-color: #f5f5f5;
}

h2 {
    text-align: center;
    color: #16a085;
    margin-bottom: 30px;
}

/* Table Styling */
table {
    border-collapse: collapse;
    width: 80%;
    margin: auto;
    box-shadow: 0 4px 12px rgba(0,0,0,0.1);
    background-color: #fff;
    border-radius: 8px;
    overflow: hidden;
}

th, td {
    padding: 12px 15px;
    text-align: center;
    border-bottom: 1px solid #ddd;
}

th {
    background-color: #16a085;
    color: white;
    font-size: 16px;
    letter-spacing: 0.5px;
}

tr:nth-child(even) {
    background-color: #f9f9f9;
}

tr:hover {
    background-color: #d1f2eb;
    transition: 0.3s;
}

td {
    font-size: 15px;
    font-weight: 500;
}

</style>
</head>
<body>

<h2>Today's Donors (Basic Info)</h2>

<table>
    <tr>
        <th>Name</th>
        <th>Contact</th>
        <th>Email</th>
        <th>Blood Group</th>
        <th>Preferred Date</th>
        <th>Preferred Time</th>
    </tr>
    <%
        String today = new java.text.SimpleDateFormat("yyyy-MM-dd").format(new java.util.Date());
        List<BloodAppointment> bloodAppointments = BloodDonationDAO.listAllBloodAppointment(false); 
        for (BloodAppointment ba : bloodAppointments) {
            if (ba.getPreferredDate() != null && ba.getPreferredDate().equals(today)) {
    %>
    <tr>
        <td><%= ba.getName() %></td>
        <td><%= ba.getContact() %></td>
        <td><%= ba.getEmail() %></td>
        <td><%= ba.getBloodGroup() %></td>
        <td><%= ba.getPreferredDate() %></td>
        <td><%= ba.getPreferredTime() %></td>
    </tr>
    <%      }
        }
    %>
</table>

</body>
</html>
