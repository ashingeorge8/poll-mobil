<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@page import="com.election.beans.VehicleBean" %>
      <%@page import="com.election.dao.VehicleDao" %>
      <%@page import="com.election.beans.DriverBean" %>
      <%@page import="com.election.dao.DriverDao" %>
<html>
<head>
	<link rel="stylesheet" type="text/css" href="css/menu.css">
</head>
<body>
<%
String userName=(String) session.getAttribute("user");
%>
<h2>Welcome <%=userName%></h2>
<h1>Owner Home</h1>
	<ul class="menu">
		<li><a href="OwnerDriver.jsp?v=0">Drivers</a></li>
		<li><a href="OwnerExpense.jsp?v=0">Expense</a></li>
		<li><a href="OwnerBilling.jsp?v=0">Billing</a></li>
		<li><a href="Logout.jsp">Logout</a></li>
	</ul>

