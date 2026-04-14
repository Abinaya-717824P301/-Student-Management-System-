package com.school.model;

public class Student {

    private int id;
    private String name;
    private String email;
    private String course;
    private double cgpa;

    // ✅ Default Constructor
    public Student() {
    }

    // ✅ Parameterized Constructor (IMPORTANT)
    public Student(int id, String name, String email, String course, double cgpa) {
        this.id = id;
        this.name = name;
        this.email = email;
        this.course = course;
        this.cgpa = cgpa;
    }

    // ✅ Getters and Setters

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

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getCourse() {
        return course;
    }

    public void setCourse(String course) {
        this.course = course;
    }

    public double getCgpa() {
        return cgpa;
    }

    public void setCgpa(double cgpa) {
        this.cgpa = cgpa;
    }
}
