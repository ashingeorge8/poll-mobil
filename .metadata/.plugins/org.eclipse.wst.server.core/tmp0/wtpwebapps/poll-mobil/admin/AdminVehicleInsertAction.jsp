<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@page import="com.election.beans.VehicleBean" %>
    <%@page import="com.election.dao.VehicleDao" %>
<% 

int OwnerId=Integer.parseInt(request.getParameter("OwnerId"));
String VehicleNo=request.getParameter("VehicleNo");
String VehicleType=request.getParameter("VehicleType");
String vehicleModel=request.getParameter("VehicleModel");

VehicleBean vehicleBean=new VehicleBean();
vehicleBean.setOwnerId(OwnerId);
vehicleBean.setVehicleModel(vehicleModel.toUpperCase().trim());
vehicleBean.setVehicleNo(VehicleNo.toUpperCase().trim());
vehicleBean.setVehicleType(VehicleType.toUpperCase().trim());

boolean checkFlag=VehicleDao.checkVehicleDetails(vehicleBean);
if(checkFlag){
	response.sendRedirect("AdminVehicle.jsp?v=1");
}else {
		boolean flagInsert=VehicleDao.insertVehicle(vehicleBean);
		if(flagInsert){
			response.sendRedirect("AdminVehicle.jsp?v=2");
		}else{
			response.sendRedirect("AdminVehicle.jsp?v=3");
		}
	}



%>