<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    // Prevent caching (optional but good practice)
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);

    // Redirect to HomeController
    response.sendRedirect("home");
%>