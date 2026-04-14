package com.school.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.*;
import javax.servlet.http.*;

import com.school.util.DBConnection;

public class SignupController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO admin(username, password) VALUES (?, ?)"
            );

            ps.setString(1, username);
            ps.setString(2, password);

            int i = ps.executeUpdate();

            if (i > 0) {
                // ✅ Signup success → go to login page
                response.sendRedirect(
                    request.getContextPath() + "/view/login.jsp"
                );
            } else {
                request.setAttribute("errorMessage",
                        "Signup Failed");

                request.getRequestDispatcher("view/signup.jsp")
                       .forward(request, response);
            }

            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();

            request.setAttribute("errorMessage",
                    "Username already exists or DB error");

            request.getRequestDispatcher("view/signup.jsp")
                   .forward(request, response);
        }
    }
}