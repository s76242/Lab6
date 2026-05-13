<%-- 
    Document   : doLogin
    Created on : 13 May 2026, 10:10:48 pm
    Author     : haniz
--%>

<%@ page import="java.sql.*" %>
<%
    String user = request.getParameter("username");
    String pass = request.getParameter("password");

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/csa3203", "root", "");
        
        PreparedStatement ps = con.prepareStatement("SELECT * FROM userprofile WHERE username=? AND password=?");
        ps.setString(1, user);
        ps.setString(2, pass);
        
        ResultSet rs = ps.executeQuery();
        
        if (rs.next()) {
            // Success: Store data in session
            session.setAttribute("user", rs.getString("username"));
            session.setAttribute("fname", rs.getString("firstname"));
            session.setAttribute("lname", rs.getString("lastname"));
            response.sendRedirect("main.jsp");
        } else {
            // Fail
            response.sendRedirect("login.jsp?err=1");
        }
        con.close();
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
%>