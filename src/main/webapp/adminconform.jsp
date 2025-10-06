<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ page
	import="java.util.*, com.mvc.beanclass.BloodAppointment, com.mvc.dao.BloodDonationDAO"%>

<%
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
<title>Pending Blood Appointments</title>
<style>
body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background-color: #f5f5f5;
    margin: 20px;
}

h1 {
    text-align: center;
    color: #d32f2f;
    margin-bottom: 30px;
}

/* Table styling */
table {
    width: 90%;
    margin: auto;
    border-collapse: collapse;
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
    background-color: #d32f2f;
    color: white;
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
    font-size: 14px;
}

</style>
</head>
<body>
	<h1>Pending Blood Appointments</h1>

	<%
	List<BloodAppointment> bloodList = BloodDonationDAO.listAllBloodAppointments(true);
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
		</tr>

		<%
		for (BloodAppointment ba : bloodList) {
		%>
		<tr>
			<td><%=i%></td>
			<td><%=ba.getName()%></td>
			<td><%=ba.getAge()%></td>
			<td><%=ba.getGender()%></td>
			<td><%=ba.getContact()%></td>
			<td><%=ba.getAddress()%></td>
			<td><%=ba.getBloodGroup()%></td>
			<td><%=ba.getPreferredDate()%></td>
		</tr>
		<%
		i++;
		}
		%>
	</table>
</body>
</html>
