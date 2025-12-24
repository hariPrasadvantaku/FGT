<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    // Invalidate session safely
    if (session != null) {
        session.invalidate();
    }

    // Prevent caching (important)
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);

    // Redirect to login
    response.sendRedirect("login.jsp");
%>
