<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@page import="com.election.beans.VehicleBean" %>
    <%@page import="com.election.dao.VehicleDao" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title></title>
</head>
<body>
<%
int vehicleId=Integer.parseInt(request.getParameter("vehicleId"));
String vehicleNo=request.getParameter("vehicleNo");
String vehicleType=request.getParameter("vehicleType");
String vehicleModel=request.getParameter("vehicleModel");

VehicleBean vehicleBean=new VehicleBean();
vehicleBean.setVehicleId(vehicleId);
vehicleBean.setVehicleNo(vehicleNo.toUpperCase().trim());
vehicleBean.setVehicleType(vehicleType.toUpperCase().trim());
vehicleBean.setVehicleModel(vehicleModel.toUpperCase().trim());
boolean flag=VehicleDao.updateOwner(vehicleBean);
if(flag)
	response.sendRedirect("AdminVehicle.jsp");
else
	response.sendRedirect("AdminHome.jsp");




%>

</body>
</html>