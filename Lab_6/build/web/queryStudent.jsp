<%-- 
    Document   : queryStudent
    Created on : 13 May 2026, 9:18:34 pm
    Author     : haniz
--%>

<%@ page import="java.sql.*" %>
<html>
<body>
    <h1>Lab 6 - Task 4: Retrieving record via JSP Page</h1>
    <table border="1">
        <tr><th>ID</th><th>Name</th><th>Program</th></tr>
        <%
            try {
                Class.forName("com.mysql.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/csa3203", "root", "");
                Statement st = con.createStatement();
                ResultSet rs = st.executeQuery("SELECT * FROM student");
                while(rs.next()){
                    out.println("<tr><td>"+rs.getString(1)+"</td><td>"+rs.getString(2)+"</td><td>"+rs.getString(3)+"</td></tr>");
                }
                con.close();
            } catch(Exception e) { out.println(e); }
        %>
    </table>
</body>
</html>