<%-- 
    Document   : insertAuthor
    Created on : 13 May 2026, 8:33:22 pm
    Author     : haniz
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head><title>Register Author</title></head>
    <body>
        <h1>Register New Author</h1>
        <form action="processAuthor.jsp" method="post">
            Author No: <input type="text" name="authno" required><br>
            Name: <input type="text" name="name" required><br>
            Address: <input type="text" name="address"><br>
            City: <input type="text" name="city"><br>
            State: <input type="text" name="state"><br>
            Zip: <select name="zip">
                <option value="50000">50000</option>
                <option value="60000">60000</option>
            </select><br><br>
            <input type="submit" value="Submit">
            <input type="reset" value="Cancel">
        </form>
    </body>
</html>