package com.app.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "DeleteServlet", urlPatterns = {"/DeleteServlet"})
public class DeleteServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String studentId = request.getParameter("studentId");

        if (studentId != null) {
            String dbURL = "jdbc:derby://localhost:1527/student_profiles";
            String dbUser = "app";
            String dbPass = "app";

            try {
                Class.forName("org.apache.derby.jdbc.ClientDriver");
                Connection conn = DriverManager.getConnection(dbURL, dbUser, dbPass);
                
                String sql = "DELETE FROM profiles WHERE student_id = ?";
                PreparedStatement pstmt = conn.prepareStatement(sql);
                pstmt.setString(1, studentId);
                
                pstmt.executeUpdate();
                
                pstmt.close();
                conn.close();
                
            } catch (ClassNotFoundException | SQLException e) {
                e.printStackTrace();
            }
        }

        response.sendRedirect("viewProfiles.jsp");
    }
}