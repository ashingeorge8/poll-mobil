<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@page import="com.election.beans.DriverBean" %>
<%@page import="com.election.dao.DriverDao" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%
int driverId=Integer.parseInt(request.getParameter("vehicleId")); 
String DriverName=request.getParameter("DriverName");
String DriverPhone=request.getParameter("DriverPhone");
String DriverAadhar=request.getParameter("DriverAadhar");

DriverBean driverBean=new DriverBean();
driverBean.setDriverId(driverId);
driverBean.setName(DriverName.toUpperCase().trim());
driverBean.setContactNo(DriverPhone.toUpperCase().trim());
driverBean.setAadharNo(DriverAadhar.toUpperCase().trim());
boolean flag=DriverDao.updateOwner(driverBean);
if(flag)
	response.sendRedirect("OwnerDriver.jsp");
else
	response.sendRedirect("OwnerDriver.jsp");
%>
</body>
</html>