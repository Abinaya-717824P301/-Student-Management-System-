package com.school.service;

import java.util.List;
import com.school.model.Student;

public interface StudentService {
    void addStudent(Student student) throws Exception;
    List<Student> getAllStudents() throws Exception;
    Student getStudentById(int id) throws Exception;
    void updateStudent(Student student) throws Exception;
    void deleteStudent(int id) throws Exception;
    List<Student> searchStudents(String keyword) throws Exception;
}