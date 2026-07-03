<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="com.election.dao.DriverDao" %>

<%
int driverId = Integer.parseInt(request.getParameter("driverId"));

boolean flag = DriverDao.updateDriverStatus(driverId, "APPROVED");

response.sendRedirect("AdminDrivers.jsp");
%>