<%-- 
    Document   : registerMarathon
    Created on : 13 May 2026, 9:25:44 pm
    Author     : haniz
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<body>
    <h2>Marathon Registration</h2>
    <form action="processMarathon.jsp" method="post">
        IC No: <input type="text" name="icno" required><br>
        Full Name: <input type="text" name="name" required><br>
        Category: 
        <select name="category">
            <option value="Men Open">Men Open</option>
            <option value="Women Open">Women Open</option>
            <option value="Veteran">Veteran</option>
        </select><br>
        Fee (RM): <input type="number" step="0.01" name="fee" required><br>
        <input type="submit" value="Register">
    </form>
</body>
</html>