<%-- 
    Document   : login
    Created on : 13 May 2026, 10:10:22 pm
    Author     : haniz
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<body>
    <h2>Login Page</h2>
    <% if(request.getParameter("err") != null) { %>
        <p style="color:red;">Invalid username or password..!</p>
    <% } %>
    <form action="doLogin.jsp" method="post">
        Username: <input type="text" name="username" required><br>
        Password: <input type="password" name="password" required><br>
        <input type="submit" value="Login">
    </form>
</body>
</html>
