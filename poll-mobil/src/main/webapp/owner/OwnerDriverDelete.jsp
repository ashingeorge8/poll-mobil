<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@page import="com.election.beans.DriverBean" %>
<%@page import="com.election.dao.DriverDao" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title></title>
</head>
<body>
<%int driverId=Integer.parseInt(request.getParameter("dId")); 
DriverBean driverBean=new DriverBean();
driverBean.setDriverId(driverId);

boolean flag=DriverDao.deleteDriver(driverBean);
if(flag)
	response.sendRedirect("OwnerDriver.jsp");
else
	response.sendRedirect("OwnerDriver.jsp");


%>
</body>
</html>