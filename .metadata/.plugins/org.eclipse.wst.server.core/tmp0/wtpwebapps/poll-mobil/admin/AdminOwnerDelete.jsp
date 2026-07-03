<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@page import="com.election.beans.VehicleBean" %>
    <%@page import="com.election.dao.VehicleDao" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%
int vehicleId=Integer.parseInt(request.getParameter("vId")); 
VehicleBean vehicleBean=new VehicleBean();
vehicleBean.setVehicleId(vehicleId);

boolean flag=VehicleDao.deleteVehicle(vehicleBean);
if(flag)
	response.sendRedirect("AdminVehicle.jsp");
else
	response.sendRedirect("AdminVehicle.jsp");


%>

</body>
</html>