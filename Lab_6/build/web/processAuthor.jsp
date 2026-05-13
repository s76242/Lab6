<%-- 
    Document   : processAuthor
    Created on : 13 May 2026, 8:34:43 pm
    Author     : haniz
--%>

<%@ page import="java.sql.*" %>
<jsp:useBean id="auth" class="lab_6.com.Author" scope="page" />

<%
    // MANUAL CAPTURE: This prevents the "authno cannot be null" error
    auth.setAuthno(request.getParameter("authno"));
    auth.setName(request.getParameter("name"));
    auth.setAddress(request.getParameter("address"));
    auth.setCity(request.getParameter("city"));
    auth.setState(request.getParameter("state"));
    auth.setZip(request.getParameter("zip"));

    // Check if data exists before trying to insert
    if (auth.getAuthno() == null || auth.getAuthno().trim().isEmpty()) {
        out.println("<h3 style='color:red'>Error: Author Number is required!</h3>");
    } else {
        try {
            // 1. Load Driver
            Class.forName("com.mysql.jdbc.Driver");
            
            // 2. Establish Connection to CSA3203
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/csa3203", "root", "");
            
            // 3. Create PreparedStatement
            String sql = "INSERT INTO Author (authno, name, address, city, state, zip) VALUES (?, ?, ?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);
            
            ps.setString(1, auth.getAuthno());
            ps.setString(2, auth.getName());
            ps.setString(3, auth.getAddress());
            ps.setString(4, auth.getCity());
            ps.setString(5, auth.getState());
            ps.setString(6, auth.getZip());
            
            // 4. Execute and notify user [cite: 89, 91]
            ps.executeUpdate();
            out.println("<h3 style='color:green'>Author " + auth.getAuthno() + " Registered Successfully!</h3>");
            
            // 5. Close Connection [cite: 89]
            con.close();
            
        } catch (Exception e) {
            out.println("<h3 style='color:red'>Database Error: " + e.getMessage() + "</h3>");
        }
    }
%>
<br><a href="insertAuthor.jsp">Back to Registration</a>