<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.util.*, com.mvc.beanclass.BloodAppointment, com.mvc.dao.BloodDonationDAO"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Show Available Blood</title>
<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        margin: 40px;
        background-color: #f5f5f5;
    }

    h2 {
        text-align: center;
        color: #d32f2f;
        margin-bottom: 30px;
    }

    table {
        border-collapse: collapse;
        width: 50%;
        margin: auto;
        box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        background-color: #fff;
        border-radius: 8px;
        overflow: hidden;
    }

    th, td {
        padding: 12px 20px;
        text-align: center;
        border-bottom: 1px solid #ddd;
    }

    th {
        background-color: #d32f2f;
        color: #fff;
        font-size: 16px;
        letter-spacing: 0.5px;
    }

    tr:nth-child(even) {
        background-color: #f9f9f9;
    }

    tr:hover {
        background-color: #ffe6e6;
        transition: 0.3s;
    }

    td {
        font-size: 15px;
        font-weight: 500;
    }

    td.units {
        color: #2e7d32;
        font-weight: bold;
    }
</style>
</head>
<body>

<h2>Available Blood Units (Need blood contact to the Authority)</h2>

<table>
    <tr>
        <th>Blood Group</th>
        <th>Available Units</th>
    </tr>
    <%
        Map<String, Integer> bloodUnits = BloodDonationDAO.getAvailableBloodUnits();
        for (Map.Entry<String, Integer> entry : bloodUnits.entrySet()) {
    %>
    <tr>
        <td><%= entry.getKey() %></td>
        <td class="units"><%= entry.getValue() %> units</td>
    </tr>
    <% } %>
</table>

</body>
</html>
