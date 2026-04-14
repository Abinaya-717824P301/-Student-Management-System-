package com.school.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.*;
import javax.servlet.http.*;

import com.school.model.Student;
import com.school.service.StudentService;
import com.school.service.StudentServiceImpl;

public class StudentController extends HttpServlet {

    private StudentService service = new StudentServiceImpl();

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        try {

            if ("view".equals(action)) {
                List<Student> list = service.getAllStudents();
                request.setAttribute("students", list);
                request.getRequestDispatcher("view/view_students.jsp").forward(request, response);
            }

            else if ("edit".equals(action)) {
                int id = Integer.parseInt(request.getParameter("id"));
                Student s = service.getStudentById(id);
                request.setAttribute("student", s);
                request.getRequestDispatcher("view/update_student.jsp").forward(request, response);
            }

            else if ("delete".equals(action)) {
                int id = Integer.parseInt(request.getParameter("id"));
                service.deleteStudent(id);
                response.sendRedirect("student?action=view");
            }

            else if ("search".equals(action)) {
                String keyword = request.getParameter("keyword");
                List<Student> list = service.searchStudents(keyword);
                request.setAttribute("students", list);
                request.getRequestDispatcher("view/view_students.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        try {

            if ("add".equals(action)) {

                Student s = new Student(
                        0,
                        request.getParameter("name"),
                        request.getParameter("email"),
                        request.getParameter("course"),
                        Double.parseDouble(request.getParameter("cgpa"))
                );

                service.addStudent(s);
                response.sendRedirect("student?action=view");
            }

            else if ("update".equals(action)) {

                Student s = new Student(
                        Integer.parseInt(request.getParameter("id")),
                        request.getParameter("name"),
                        request.getParameter("email"),
                        request.getParameter("course"),
                        Double.parseDouble(request.getParameter("cgpa"))
                );

                service.updateStudent(s);
                response.sendRedirect("student?action=view");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}