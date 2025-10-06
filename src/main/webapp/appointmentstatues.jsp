<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.util.*, com.mvc.beanclass.BloodAppointment, com.mvc.dao.BloodDonationDAO"%>

<%
    // Handle form submission
    String appointmentIdStr = request.getParameter("appointmentId");
    String actionType = request.getParameter("actionType");

    if (appointmentIdStr != null && actionType != null) {
        try {
            int appointmentId = Integer.parseInt(appointmentIdStr);
            BloodDonationDAO.updateAppointmentStatus(appointmentId, actionType);
        } catch (Exception e) {
            e.printStackTrace();
            out.println("<h3>Error while updating appointment status: " + e.getMessage() + "</h3>");
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
<title>Blood Appointments</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background-color: #f9f9f9;
    margin: 20px;
}
h1 {
    color: #d32f2f;
    margin-bottom: 20px;
}

/* Table Styling */
table {
    width: 100%;
    border-collapse: collapse;
    box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    background-color: #fff;
}
th, td {
    padding: 10px;
    text-align: center;
    border: 1px solid #ddd;
}
th {
    background-color: #d32f2f;
    color: #fff;
}
tr:nth-child(even) {
    background-color: #f2f2f2;
}
tr:hover {
    background-color: #ffe6e6;
}

/* Buttons */
input[type=submit] {
    padding: 5px 12px;
    background-color: #d32f2f;
    color: white;
    border: none;
    border-radius: 5px;
    font-weight: bold;
    cursor: pointer;
    transition: 0.2s;
}
input[type=submit]:hover {
    background-color: #b71c1c;
}

/* Confirmed text */
.confirmed {
    color: green;
    font-weight: bold;
}
.confirmed i {
    margin-left: 5px;
    color: green;
}
</style>
</head>
<body>

<h1>Blood Appointment View</h1>

<%
    List<BloodAppointment> bloodList = BloodDonationDAO.listAllBloodAppointment(true);
    int i = 1;
%>

<table>
    <tr>
        <th>S.NO</th>
        <th>Name</th>
        <th>Age</th>
        <th>Gender</th>
        <th>Contact</th>
        <th>Address</th>
        <th>Blood Group</th>
        <th>Preferred Date</th>
        <th>Weight</th>
        <th>Recent Donation</th>
        <th>Blood Test</th>
        <th>Blood Donate</th>
    </tr>

<%
for (BloodAppointment ba : bloodList) {
%>
<tr>
    <td><%= i %></td>
    <td><%= ba.getName() %></td>
    <td><%= ba.getAge() %></td>
    <td><%= ba.getGender() %></td>
    <td><%= ba.getContact() %></td>
    <td><%= ba.getAddress() %></td>
    <td><%= ba.getBloodGroup() %></td>
    <td><%= ba.getPreferredDate() %></td>
    <td><%= ba.getWeight() %></td>
    <td><%= ba.getRecentDonationDate() %></td>

    <td>
    <% if (ba.getBloodTest() == 1) { %>
        <span class="confirmed">Confirmed <i class="fas fa-check-circle"></i></span>
    <% } else { %>
        <form method="post" action="appointmentstatues.jsp">
            <input type="hidden" name="appointmentId" value="<%= ba.getId() %>">
            <input type="hidden" name="actionType" value="test">
            <input type="submit" value="Confirm Test">
        </form>
    <% } %>
    </td>

    <td>
    <% if (ba.getBloodDonate() == 1) { %>
        <span class="confirmed">Confirmed <i class="fas fa-check-circle"></i></span>
    <% } else { %>
        <form method="post" action="appointmentstatues.jsp">
            <input type="hidden" name="appointmentId" value="<%= ba.getId() %>">
            <input type="hidden" name="actionType" value="donate">
            <input type="submit" value="Confirm Donated">
        </form>
    <% } %>
    </td>
</tr>
<%
    i++;
}
%>
</table>

</body>
</html>
