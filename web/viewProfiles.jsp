<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>All Student Profiles</title>
    <style>
        table { width: 100%; border-collapse: collapse; margin-top: 20px; font-family: sans-serif; }
        th, td { border: 1px solid #ddd; padding: 12px; text-align: left; vertical-align: top; }
        th { background-color: #007bff; color: white; }
        tr:nth-child(even) { background-color: #f2f2f2; }
        .delete-btn { color: #d9534f; font-weight: bold; text-decoration: none; }
        .delete-btn:hover { color: #c9302c; text-decoration: underline; }
        
        .intro-col { max-width: 200px; word-wrap: break-word; }
    </style>
</head>
<body>
    <h2>Registered Student Profiles</h2>
    <table>
        <tr>
            <th>Full Name</th>
            <th>Student ID</th>
            <th>Program</th>
            <th>Email</th>
            <th>Hobbies</th> 
            <th>Self-Intro</th>
            <th>Action</th> 
        </tr>
        <%
            try {
                Class.forName("org.apache.derby.jdbc.ClientDriver");
                Connection conn = DriverManager.getConnection("jdbc:derby://localhost:1527/student_profiles", "app", "app");
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery("SELECT * FROM profiles");

                while(rs.next()) {
                    String currentId = rs.getString("student_id");
        %>
        <tr>
            <td><%= rs.getString("full_name") %></td>
            <td><%= currentId %></td>
            <td><%= rs.getString("program") %></td>
            <td><%= rs.getString("email") %></td>
            <td><%= rs.getString("hobbies") %></td> 
            <td class="intro-col"><%= rs.getString("intro") %></td>
            <td>
                <a href="DeleteServlet?studentId=<%= currentId %>" 
                   class="delete-btn"
                   onclick="return confirm('Are you sure you want to delete the profile for <%= rs.getString("full_name") %>?');">
                   Delete
                </a>
            </td>
        </tr>
        <%
                }
                conn.close();
            } catch (Exception e) {
                out.println("Error: " + e.getMessage());
            }
        %>
    </table>
    <br>
    <a href="profileForm.html">Add New Profile</a>
</body>
</html>