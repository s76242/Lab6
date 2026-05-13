<%-- 
    Document   : processStudent
    Created on : 13 May 2026, 9:03:02 pm
    Author     : haniz
--%>

<%@ page import="java.sql.*" %>
<jsp:useBean id="std" class="lab_6.com.Book" scope="page" />
<jsp:setProperty name="std" property="*" />
<jsp:setProperty name="std" property="stuno" param="stuid" />

<%
    // Validate Student ID using Regular Expression from the Bean
    if (!std.isStunoValid()) {
        response.sendRedirect("errorStudent.jsp"); 
    } else {
        try {
            Class.forName("com.mysql.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/csa3203", "root", "");
            PreparedStatement ps = con.prepareStatement("INSERT INTO student (stuid, stuname, stuprogram, address) VALUES (?, ?, ?, ?)"); 
            ps.setString(1, std.getStuno());
            ps.setString(2, std.getStuname());
            ps.setString(3, std.getStuprogram());
            ps.setString(4, request.getParameter("address"));
            
            ps.executeUpdate(); 
            out.println("<h3>Student record saved successfully!</h3>");
            con.close();
        } catch (Exception e) {
            out.println("Error: " + e.getMessage());
        }
    }
%>