<%-- 
    Document   : processUser
    Created on : 13 May 2026, 10:09:58 pm
    Author     : haniz
--%>

<%@ page import="java.sql.*" %>
<%
    String user = request.getParameter("username");
    String pass = request.getParameter("password");
    String fname = request.getParameter("firstname");
    String lname = request.getParameter("lastname");

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/csa3203", "root", "");
        
        PreparedStatement ps = con.prepareStatement("INSERT INTO userprofile VALUES (?, ?, ?, ?)");
        ps.setString(1, user);
        ps.setString(2, pass);
        ps.setString(3, fname);
        ps.setString(4, lname);
        
        ps.executeUpdate();
        out.println("Registration Successful! <a href='login.jsp'>Login here</a>");
        con.close();
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>