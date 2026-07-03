<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@page import="com.election.beans.OwnerBean" %>
    <%@page import="com.election.dao.OwnerDao" %>
     <%@page import="com.election.beans.VehicleBean" %>
      <%@page import="com.election.dao.VehicleDao" %>
      <%@ page import="com.election.dao.DriverDao"%>
<%@ page import="com.election.beans.DriverBean"%>
<html>
<head>
<link rel="stylesheet" type="text/css" href="css/menu.css">

   
</head>
<body>
<%
String userName=(String) session.getAttribute("user");
%>
<h2>Welcome <%=userName%></h2>
<h1>Admin Home</h1>

<ul class="menu">
<li class="dropdown">
        <a href="#" class="dropbtn">Settings ▼</a>
        <ul class="dropdown-content">
            <li><a href="AdminkmPayment.jsp?v=0">Payment/km</a></li>
            <li><a href="change_password.html">Change Password</a></li>
           
        </ul>
    </li>

    <li><a href="adminOwner.jsp?v=0">Owners</a></li>
    <li><a href="AdminQuotation.jsp?v=0">Quotation</a></li>
    <li><a href="AdminVehicle.jsp?v=0">Vehicles</a></li>
    <li><a href="AdminVehicleAllocation.jsp?v=0">Vehicle Allocation</a></li>
	 <li><a href="AdminDrivers.jsp?v=0">Drivers</a></li>
    <li><a href="AdminDailyRoutes.jsp?v=0">Daily Route</a></li>
    <li><a href="AdminExpenses.jsp?v=0">Expenses</a></li>
    <li><a href="AdminBilling.jsp?v=0">Billing</a></li>
	<li><a href="logout.jsp">Logout</a></li>

    
    

  
</ul>

