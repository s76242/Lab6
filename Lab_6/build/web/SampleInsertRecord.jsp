<%-- 
    Document   : SampleInsertRecord.jsp
    Created on : 13 May 2026, 8:19:59 pm
    Author     : haniz
--%>

<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Lab 6 - Task 1</title>
</head>
<body>
    <h1>Lab 6 - Task 1 - Sample Insertion records into MySQL through JSP's page.</h1>
    <%
        try {
            Class.forName("com.mysql.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/CSA3203", "root", "");
            Statement st = con.createStatement();
            st.executeUpdate("INSERT INTO FirstTable (message) VALUES ('Welcome to access MySQL database with JSP...!')");
            out.println("<h3>Data successfully inserted!</h3>");
            con.close();
        } catch (Exception e) {
            out.println("Error: " + e.getMessage());
        }
    %>
</body>
</html>
