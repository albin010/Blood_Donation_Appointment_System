package com.mvc.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.mvc.beanclass.BloodAppointment;
import com.mvc.beanclass.Login;
import com.mvc.beanclass.Register;

public class BloodDonationDAO {
	static Connection con = null;
	static PreparedStatement pst = null;
	static ResultSet rs = null;
	static boolean flag = false;
	int insert = 0;

	public static Connection getDbConnection() throws SQLException {

		try {
			DBDAO.connect();
			con = DBDAO.getDbCon();
		} catch (ClassNotFoundException ex) {
			ex.printStackTrace();
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return con;
	}
	
//********************************************************************************************************************	

	public static void checklogin(Login login) {

		try {
			con = getDbConnection();
			pst = con.prepareStatement("select * from login_info where email=? and password=?");
			pst.setString(1, login.getEmail());
			pst.setString(2, login.getPassword());
			rs = pst.executeQuery();
			if (rs.next()) {
				String role = rs.getString("role"); // fetch role column from DB
				login.setRole(role); // set it into the Login bean
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	//********************************************************************************************************************	

	public static boolean AddUser(Register register) {

		try {
			con = getDbConnection();
			PreparedStatement pst = con.prepareStatement(
					"INSERT INTO user_registration (user_name, user_address, user_email, user_dob,user_gender, user_blood_group, user_number, user_password, user_declaraction_statues) VALUES (?, ?, ?, ?, ?, ?, ?, ?,?)");
			pst.setString(1, register.getName());
			pst.setString(2, register.getContactinfo());
			pst.setString(3, register.getEmail());
			pst.setString(4, register.getDate()); // if your DB column is DATE, better use java.sql.Date
			pst.setString(5, register.getGender());
			pst.setString(6, register.getBloodgroup());
			pst.setString(7, register.getPhonenumber());
			pst.setString(8, register.getPassword());
			pst.setString(9, register.getDtrue());
			int isinsert = pst.executeUpdate();
			pst = con.prepareStatement("insert into login_info(name, email, password, role) values(?,?,?,?)");
			pst.setString(1, register.getName());
			pst.setString(2, register.getEmail());
			pst.setString(3, register.getPassword());
			pst.setString(4, "User");
			isinsert += pst.executeUpdate();
			if (isinsert == 2) {
				flag = true;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return flag;
	}
	
//********************************************************************************************************************	

	public static boolean saveAppointment(BloodAppointment ba) {
	    try {
	        con = getDbConnection();
	        PreparedStatement pst = con.prepareStatement(
	            "INSERT INTO blood_appointments "
	            + "(name, age, gender, contact, email, address, blood_group, preferred_date, preferred_time, history, weight, recent_donation_date, consent, blood_test, blood_donate, blood_transferred) "
	            + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)"
	        );

	        pst.setString(1, ba.getName());
	        pst.setInt(2, ba.getAge());
	        pst.setString(3, ba.getGender());
	        pst.setString(4, ba.getContact());
	        pst.setString(5, ba.getEmail());
	        pst.setString(6, ba.getAddress());
	        pst.setString(7, ba.getBloodGroup());
	        pst.setString(8, ba.getPreferredDate());
	        pst.setString(9, ba.getPreferredTime());

	        // Join history checkboxes into comma-separated string
	        String historyStr = (ba.getHistory() != null) ? String.join(",", ba.getHistory()) : "";
	        pst.setString(10, historyStr);

	        pst.setInt(11, ba.getWeight());
	        pst.setString(12, ba.getRecentDonationDate());
	        pst.setBoolean(13, ba.isConsent());

	        // Default values for new appointment
	        pst.setInt(14, 0); // blood_test
	        pst.setInt(15, 0); // blood_donate
	        pst.setInt(16, 0); // blood_transferred

	        int rows = pst.executeUpdate();
	        if (rows > 0) {
	            flag = true;
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    } finally {
	        try { if (pst != null) pst.close(); } catch (Exception e) {}
	        try { if (con != null) con.close(); } catch (Exception e) {}
	    }

	    return flag;
	}

//********************************************************************************************************************	
	public static List<BloodAppointment> listAllBloodAppointment(boolean onlyPending) throws SQLException {
	    List<BloodAppointment> bloodAppointments = new ArrayList<>();
	    

	    try {
	        con = getDbConnection();

	        // Declare pst once
	        if (onlyPending) {
	            pst = con.prepareStatement("SELECT * FROM blood_appointments WHERE blood_test = 0 OR blood_donate = 0");
	        } else {
	            pst = con.prepareStatement("SELECT * FROM blood_appointments WHERE blood_test = 1");
	        }

	        rs = pst.executeQuery();

	        while (rs.next()) {
	            BloodAppointment bloodAppointment = new BloodAppointment();
	            bloodAppointment.setId(rs.getInt("id"));
	            bloodAppointment.setName(rs.getString("name"));
	            bloodAppointment.setAge(rs.getInt("age"));
	            bloodAppointment.setGender(rs.getString("gender"));
	            bloodAppointment.setContact(rs.getString("contact"));
	            bloodAppointment.setEmail(rs.getString("email"));
	            bloodAppointment.setAddress(rs.getString("address"));
	            bloodAppointment.setBloodGroup(rs.getString("blood_group"));
	            bloodAppointment.setPreferredDate(rs.getString("preferred_date"));
	            bloodAppointment.setPreferredTime(rs.getString("preferred_time"));
	            bloodAppointment.setWeight(rs.getInt("weight"));
	            bloodAppointment.setRecentDonationDate(rs.getString("recent_donation_date"));
	            bloodAppointment.setBloodTest(rs.getInt("blood_test"));
	            bloodAppointment.setBloodDonate(rs.getInt("blood_donate"));

	            String historyStr = rs.getString("history");
	            if (historyStr != null) {
	                bloodAppointment.setHistory(historyStr.split(","));
	            }

	            bloodAppointment.setConsent(rs.getBoolean("consent"));

	            bloodAppointments.add(bloodAppointment);
	        }

	    } catch (SQLException e) {
	        e.printStackTrace();
	    } finally {
	        if (rs != null) rs.close();
	        if (pst != null) pst.close();
	        if (con != null) con.close();
	    }

	    return bloodAppointments;
	}


//********************************************************************************************************************
	public static void updateAppointmentStatus(int appointmentId, String actionType) throws SQLException {
	    try {
	        con = getDbConnection();

	        String sql = "";
	        if ("test".equals(actionType)) {
	            sql = "UPDATE blood_appointments SET blood_test = 1 WHERE id = ?";
	        } else if ("donate".equals(actionType)) {
	            sql = "UPDATE blood_appointments SET blood_donate = 1 WHERE id = ?";
	        }

	        pst = con.prepareStatement(sql);
	        pst.setInt(1, appointmentId);
	        pst.executeUpdate();

	    } catch (SQLException e) {
	        e.printStackTrace();
	    } finally {
	        if (pst != null) pst.close();
	        if (con != null) con.close();
	    }
	}
//********************************************************************************************
	
	public static Map<String, Integer> getAvailableBloodUnits() throws SQLException {
	    Map<String, Integer> bloodUnits = new HashMap<>();
	    try {
	        con = getDbConnection();
	        pst = con.prepareStatement(
	            "SELECT blood_group, COUNT(*) AS units " +
	            "FROM blood_appointments " +
	            "WHERE blood_donate = 1 " +   // only available blood
	            "GROUP BY blood_group"
	        );
	        rs = pst.executeQuery();
	        while (rs.next()) {
	            bloodUnits.put(rs.getString("blood_group"), rs.getInt("units"));
	        }
	    } catch (SQLException e) {
	        e.printStackTrace();
	    } finally {
	        if (rs != null) rs.close();
	        if (pst != null) pst.close();
	        if (con != null) con.close();
	    }
	    return bloodUnits;
	}
//***********************************************************************************************
	public static List<BloodAppointment> listAllBloodAppointments(boolean onlyPending) throws SQLException {
	    List<BloodAppointment> bloodAppointments = new ArrayList<>();
	    Connection con = null;
	    PreparedStatement pst = null;
	    ResultSet rs = null;

	    try {
	        con = getDbConnection();

	        if (onlyPending) {
	            // ✅ Fetch only pending appointments
	            pst = con.prepareStatement("SELECT * FROM blood_appointments WHERE blood_test = 0");
	        } else {
	            // ✅ Fetch only tested/completed appointments
	            pst = con.prepareStatement("SELECT * FROM blood_appointments WHERE blood_test = 0");
	        }

	        rs = pst.executeQuery();

	        while (rs.next()) {
	            BloodAppointment bloodAppointment = new BloodAppointment();
	            bloodAppointment.setId(rs.getInt("id"));
	            bloodAppointment.setName(rs.getString("name"));
	            bloodAppointment.setAge(rs.getInt("age"));
	            bloodAppointment.setGender(rs.getString("gender"));
	            bloodAppointment.setContact(rs.getString("contact"));
	            bloodAppointment.setEmail(rs.getString("email"));
	            bloodAppointment.setAddress(rs.getString("address"));
	            bloodAppointment.setBloodGroup(rs.getString("blood_group"));
	            bloodAppointment.setPreferredDate(rs.getString("preferred_date"));
	            bloodAppointment.setPreferredTime(rs.getString("preferred_time"));
	            bloodAppointment.setWeight(rs.getInt("weight"));
	            bloodAppointment.setRecentDonationDate(rs.getString("recent_donation_date"));
	            bloodAppointment.setBloodTest(rs.getInt("blood_test"));
	            bloodAppointment.setBloodDonate(rs.getInt("blood_donate"));

	            String historyStr = rs.getString("history");
	            if (historyStr != null) {
	                bloodAppointment.setHistory(historyStr.split(","));
	            }

	            bloodAppointment.setConsent(rs.getBoolean("consent"));

	            bloodAppointments.add(bloodAppointment);
	        }

	    } catch (SQLException e) {
	        e.printStackTrace();
	    } finally {
	        if (rs != null) rs.close();
	        if (pst != null) pst.close();
	        if (con != null) con.close();
	    }

	    return bloodAppointments;
	}



}
