<%-- 
    Document   : processMarathon
    Created on : 13 May 2026, 9:26:18 pm
    Author     : haniz
--%>

<%@ page import="lab_6.com.*" %>
<jsp:useBean id="marathonBean" class="lab_6.com.Marathon" scope="page" />
<jsp:setProperty name="marathonBean" property="*" />

<%
    MarathonDAO dao = new MarathonDAO();
    int success = dao.insertMarathon(marathonBean);
    
    if (success > 0) {
        out.println("<h3>Registration Successful for " + marathonBean.getName() + "!</h3>");
    } else {
        out.println("<h3 style='color:red'>Registration Failed.</h3>");
    }
%>
<br><a href="registerMarathon.jsp">Back</a>
