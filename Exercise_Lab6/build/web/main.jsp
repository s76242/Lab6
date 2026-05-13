<%-- 
    Document   : main
    Created on : 13 May 2026, 10:11:16 pm
    Author     : haniz
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<body>
    <%
        if(session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
        } else {
    %>
        <h2>Welcome to the System</h2>
        <p>Username: <%= session.getAttribute("user") %></p>
        <p>Full Name: <%= session.getAttribute("fname") %> <%= session.getAttribute("lname") %></p>
        <br>
        <a href="logout.jsp">Logout</a>
    <% } %>
</body>
</html>