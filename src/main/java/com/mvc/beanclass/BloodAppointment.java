package com.mvc.beanclass;

public class BloodAppointment {
	private int id;
    
	private String name;
    private int age;
    private String gender;
    private String contact;
    private String email;
    private String address;
    private String bloodGroup;
    private String preferredDate;
    private String preferredTime;
    private String[] history;   // multiple checkbox values
    private int weight;
    private String recentDonationDate;
    private boolean consent;
    private int bloodTest;
    private int bloodDonate;
    
    
    // Getters and Setters
    public int getId() {
		return id;
	}
	public void setId(int id) {
		this.id = id;
	}
    public String getName() {
        return name;
    }
    public void setName(String name) {
        this.name = name;
    }

    public int getAge() {
        return age;
    }
    public void setAge(int age) {
        this.age = age;
    }

    public String getGender() {
        return gender;
    }
    public void setGender(String gender) {
        this.gender = gender;
    }

    public String getContact() {
        return contact;
    }
    public void setContact(String contact) {
        this.contact = contact;
    }

    public String getEmail() {
        return email;
    }
    public void setEmail(String email) {
        this.email = email;
    }

    public String getAddress() {
        return address;
    }
    public void setAddress(String address) {
        this.address = address;
    }

    public String getBloodGroup() {
        return bloodGroup;
    }
    public void setBloodGroup(String bloodGroup) {
        this.bloodGroup = bloodGroup;
    }

    public String getPreferredDate() {
        return preferredDate;
    }
    public void setPreferredDate(String preferredDate) {
        this.preferredDate = preferredDate;
    }

    public String getPreferredTime() {
        return preferredTime;
    }
    public void setPreferredTime(String preferredTime) {
        this.preferredTime = preferredTime;
    }

    public String[] getHistory() {
        return history;
    }
    public void setHistory(String[] history) {
        this.history = history;
    }

    public int getWeight() {
        return weight;
    }
    public void setWeight(int weight) {
        this.weight = weight;
    }

    public String getRecentDonationDate() {
        return recentDonationDate;
    }
    public void setRecentDonationDate(String recentDonationDate) {
        this.recentDonationDate = recentDonationDate;
    }

    public boolean isConsent() {
        return consent;
    }
    public void setConsent(boolean consent) {
        this.consent = consent;
    }
    public int getBloodTest() { return bloodTest; }
    public void setBloodTest(int bloodTest) { this.bloodTest = bloodTest; }

    public int getBloodDonate() { return bloodDonate; }
    public void setBloodDonate(int bloodDonate) { this.bloodDonate = bloodDonate; }
}
