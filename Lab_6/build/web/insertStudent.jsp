<%-- 
    Document   : insertStudent
    Created on : 13 May 2026, 9:01:33 pm
    Author     : haniz
--%>

<html>
<head>
    <title>Lab 6 - Task 3</title>
</head>
<body>
    <h2>Register New Student</h2>
    <form action="processStudent.jsp" method="post">
        Student ID: <input type="text" name="stuid" placeholder="e.g. S12345" required><br>
        Name: <input type="text" name="stuname" required><br>
        Program: 
        <select name="stuprogram">
            <option value="BSc with IM">BSc with IM</option>
            <option value="BSc Soft. Eng.">BSc Soft. Eng.</option>
            <option value="BSc in Robotics">BSc KMA</option>
        </select><br>
        Address: <input type="text" name="address"><br>
        <input type="submit" value="Submit">
        <input type="reset" value="Cancel">
    </form>
</body>
</html>