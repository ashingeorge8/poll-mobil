<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%
    // Destroy the session completely
    session.invalidate();

    // Redirect to login page
    response.sendRedirect("../index.html");
%>
