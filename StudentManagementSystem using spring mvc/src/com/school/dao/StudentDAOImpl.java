package com.school.dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import com.school.model.Student;
import com.school.util.DBConnection;

public class StudentDAOImpl implements StudentDAO {

    @Override
    public void addStudent(Student student) throws Exception {

        Connection con = DBConnection.getConnection();

        String sql = "INSERT INTO students(name,email,course,cgpa) VALUES(?,?,?,?)";

        PreparedStatement ps = con.prepareStatement(sql);
        ps.setString(1, student.getName());
        ps.setString(2, student.getEmail());
        ps.setString(3, student.getCourse());
        ps.setDouble(4, student.getCgpa());   // ✅ CGPA added

        ps.executeUpdate();
        con.close();
    }

    @Override
    public List<Student> getAllStudents() throws Exception {

        List<Student> list = new ArrayList<>();
        Connection con = DBConnection.getConnection();

        String sql = "SELECT * FROM students";
        Statement st = con.createStatement();
        ResultSet rs = st.executeQuery(sql);

        while (rs.next()) {

            Student s = new Student(
                rs.getInt("id"),
                rs.getString("name"),
                rs.getString("email"),
                rs.getString("course"),
                rs.getDouble("cgpa")   // ✅ CGPA added
            );

            list.add(s);
        }

        con.close();
        return list;
    }

    @Override
    public Student getStudentById(int id) throws Exception {

        Connection con = DBConnection.getConnection();

        String sql = "SELECT * FROM students WHERE id=?";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setInt(1, id);

        ResultSet rs = ps.executeQuery();

        if (rs.next()) {

            Student s = new Student(
                rs.getInt("id"),
                rs.getString("name"),
                rs.getString("email"),
                rs.getString("course"),
                rs.getDouble("cgpa")   // ✅ CGPA added
            );

            con.close();
            return s;
        }

        con.close();
        return null;
    }

    @Override
    public void updateStudent(Student student) throws Exception {

        Connection con = DBConnection.getConnection();

        String sql = "UPDATE students SET name=?, email=?, course=?, cgpa=? WHERE id=?";

        PreparedStatement ps = con.prepareStatement(sql);

        ps.setString(1, student.getName());
        ps.setString(2, student.getEmail());
        ps.setString(3, student.getCourse());
        ps.setDouble(4, student.getCgpa());  // ✅ CGPA added
        ps.setInt(5, student.getId());

        ps.executeUpdate();
        con.close();
    }

    @Override
    public void deleteStudent(int id) throws Exception {

        Connection con = DBConnection.getConnection();

        String sql = "DELETE FROM students WHERE id=?";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setInt(1, id);

        ps.executeUpdate();
        con.close();
    }

    @Override
    public List<Student> searchStudents(String keyword) throws Exception {

        List<Student> list = new ArrayList<>();
        Connection con = DBConnection.getConnection();

        String sql = "SELECT * FROM students " +
                     "WHERE LOWER(name) LIKE LOWER(?) " +
                     "OR LOWER(email) LIKE LOWER(?)";

        PreparedStatement ps = con.prepareStatement(sql);

        ps.setString(1, "%" + keyword + "%");
        ps.setString(2, "%" + keyword + "%");

        ResultSet rs = ps.executeQuery();

        while (rs.next()) {

            Student s = new Student(
                rs.getInt("id"),
                rs.getString("name"),
                rs.getString("email"),
                rs.getString("course"),
                rs.getDouble("cgpa")   // ✅ CGPA added
            );

            list.add(s);
        }

        con.close();
        return list;
    }
}
