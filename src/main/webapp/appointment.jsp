<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="com.mvc.beanclass.BloodAppointment" %>
<%@ page import="com.mvc.dao.BloodDonationDAO" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Blood Appointment Form</title>
<style>
body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background-color: #f5f5f5;
    margin: 0;
    padding: 0;
}

.container {
    width: 500px;
    max-width: 90%;
    margin: 50px auto;
    background-color: #fff;
    padding: 30px 40px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.1);
    border-radius: 10px;
}

h2 {
    text-align: center;
    color: #d32f2f;
    margin-bottom: 30px;
}

form label {
    font-weight: bold;
    display: block;
    margin-top: 15px;
}

input[type=text],
input[type=number],
input[type=email],
input[type=date],
input[type=time],
textarea,
select {
    width: 100%;
    padding: 8px 10px;
    margin-top: 5px;
    border: 1px solid #ccc;
    border-radius: 5px;
    box-sizing: border-box;
    font-size: 14px;
    transition: 0.3s;
}

input[type=text]:focus,
input[type=number]:focus,
input[type=email]:focus,
input[type=date]:focus,
input[type=time]:focus,
textarea:focus,
select:focus {
    border-color: #d32f2f;
    outline: none;
}

textarea {
    resize: vertical;
    min-height: 60px;
}

input[type=checkbox] {
    margin-right: 8px;
}

input[type=submit] {
    margin-top: 20px;
    width: 100%;
    padding: 12px;
    background-color: #d32f2f;
    color: white;
    font-weight: bold;
    border: none;
    border-radius: 8px;
    cursor: pointer;
    transition: 0.3s;
}

input[type=submit]:hover {
    background-color: #b71c1c;
}

.checkbox-group {
    margin-top: 10px;
}

.checkbox-group label {
    display: block;
    font-weight: normal;
}

</style>
</head>
<body>
<%
    String name = request.getParameter("name");
    if(name != null && !name.isEmpty()) {
        BloodAppointment ba = new BloodAppointment();
        ba.setName(name);
        ba.setAge(Integer.parseInt(request.getParameter("age")));
        ba.setGender(request.getParameter("gender"));
        ba.setContact(request.getParameter("contact"));
        ba.setEmail(request.getParameter("email"));
        ba.setAddress(request.getParameter("address"));
        ba.setBloodGroup(request.getParameter("bloodGroup"));
        ba.setPreferredDate(request.getParameter("preferredDate"));
        ba.setPreferredTime(request.getParameter("preferredTime"));
        ba.setHistory(request.getParameterValues("history"));
        ba.setWeight(Integer.parseInt(request.getParameter("weight")));
        ba.setRecentDonationDate(request.getParameter("recentDonationDate"));
        ba.setConsent("yes".equals(request.getParameter("consent")));

        boolean flag = BloodDonationDAO.saveAppointment(ba);

        if(flag){
        	out.println("<h2>submit appointment!</h2>");
        } else {
            out.println("<h2>Failed to submit appointment!</h2>");
        }
    } else {
%>

<div class="container">
    <h2>Blood Appointment Form</h2>
    <form method="post" action="appointment.jsp">
        <label>Name:</label>
        <input type="text" name="name" required>

        <label>Age:</label>
        <input type="number" name="age" required>

        <label>Gender:</label>
        <select name="gender">
            <option value="Male">Male</option>
            <option value="Female">Female</option>
            <option value="Other">Other</option>
        </select>

        <label>Contact:</label>
        <input type="text" name="contact" required>

        <label>Email:</label>
        <input type="email" name="email">

        <label>Address:</label>
        <textarea name="address"></textarea>

        <label>Blood Group:</label>
        <select name="bloodGroup" required>
            <option value="A+">A+</option>
            <option value="A-">A-</option>
            <option value="B+">B+</option>
            <option value="B-">B-</option>
            <option value="O+">O+</option>
            <option value="O-">O-</option>
            <option value="AB+">AB+</option>
            <option value="AB-">AB-</option>
        </select>

        <label>Preferred Date:</label>
        <input type="date" name="preferredDate" required>

        <label>Preferred Time Slot:</label>
        <input type="time" name="preferredTime">

        <label>Medical History Declaration:</label>
        <div class="checkbox-group">
            <label><input type="checkbox" name="history" value="No recent illness"> No recent illness</label>
            <label><input type="checkbox" name="history" value="No surgery in last 6 months"> No surgery in last 6 months</label>
            <label><input type="checkbox" name="history" value="Not under medication"> Not under medication</label>
            <label><input type="checkbox" name="history" value="No alcohol in last 24 hrs"> No alcohol in last 24 hrs</label>
        </div>

        <label>Weight:</label>
        <input type="number" name="weight">

        <label>Recent Donation Date:</label>
        <input type="date" name="recentDonationDate">

        <label><input type="checkbox" name="consent" value="yes" required> I confirm the information is correct and I am willing to donate blood.</label>

        <input type="submit" value="Submit Appointment">
    </form>
</div>

<% } %>
</body>
</html>
