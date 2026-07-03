<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="com.election.dao.VehicleAllocationDao"%>
<%@ page import="com.election.beans.VehicleAllocationBean"%>
<%

int ownerId = Integer.parseInt(request.getParameter("ownerId"));
int vehicleId = Integer.parseInt(request.getParameter("vehicleId"));
int driverId = Integer.parseInt(request.getParameter("driverId"));
String location = request.getParameter("location");
String assignedOfficer = request.getParameter("assignedOfficer");

VehicleAllocationBean vehicleAllocationBean = new VehicleAllocationBean();
vehicleAllocationBean.setOwnerId(ownerId);
vehicleAllocationBean.setVehicleId(vehicleId);
vehicleAllocationBean.setDriverId(driverId);
vehicleAllocationBean.setLocation(location);
vehicleAllocationBean.setAssignedOfficer(assignedOfficer);

boolean exists = VehicleAllocationDao.checkIfAllocated(vehicleAllocationBean);

if (exists) {
response.sendRedirect("AdminVehicleAllocation.jsp?v=1"); // already exists
} else {
	boolean inserted = VehicleAllocationDao.insertAllocation(vehicleAllocationBean);
	if(inserted){
			response.sendRedirect("AdminQuotation.jsp?v=2");
	}else{
			response.sendRedirect("AdminQuotation.jsp?v=3");
	}
}
%>