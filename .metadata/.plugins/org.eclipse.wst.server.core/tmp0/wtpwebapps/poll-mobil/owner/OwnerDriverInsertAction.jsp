<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@page import="com.election.beans.DriverBean" %>
    <%@page import="com.election.dao.DriverDao" %>
<% 
int VehicleId=Integer.parseInt(request.getParameter("VehicleId"));
String DriverName=request.getParameter("DriverName");
String DriverPhone=request.getParameter("DriverPhone");
String DriverAadhar=request.getParameter("DriverAadhar");

DriverBean driverBean=new DriverBean();
driverBean.setVehicleId(VehicleId);
driverBean.setName(DriverName.toUpperCase().trim());
driverBean.setContactNo(DriverPhone.toUpperCase().trim());
driverBean.setAadharNo(DriverAadhar.toUpperCase().trim());

boolean checkFlag=DriverDao.checkDriverDetails(driverBean);
if(checkFlag){
	response.sendRedirect("OwnerDriver.jsp?v=1");
}else {
	boolean flagInsert=DriverDao.insertDriver(driverBean);
	if(flagInsert){
		response.sendRedirect("OwnerDriver.jsp?v=2");
	}else{
		response.sendRedirect("OwnerDriver.jsp?v=3");
	}
}

%>