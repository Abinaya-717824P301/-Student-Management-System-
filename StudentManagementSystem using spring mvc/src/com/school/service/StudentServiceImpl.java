package com.school.service;

import java.util.List;
import com.school.dao.StudentDAO;
import com.school.dao.StudentDAOImpl;
import com.school.model.Student;

public class StudentServiceImpl implements StudentService {

    private StudentDAO dao = new StudentDAOImpl();

    public void addStudent(Student student) throws Exception {
        dao.addStudent(student);
    }

    public List<Student> getAllStudents() throws Exception {
        return dao.getAllStudents();
    }

    public Student getStudentById(int id) throws Exception {
        return dao.getStudentById(id);
    }

    public void updateStudent(Student student) throws Exception {
        dao.updateStudent(student);
    }

    public void deleteStudent(int id) throws Exception {
        dao.deleteStudent(id);
    }

    public List<Student> searchStudents(String keyword) throws Exception {
        return dao.searchStudents(keyword);
    }
}