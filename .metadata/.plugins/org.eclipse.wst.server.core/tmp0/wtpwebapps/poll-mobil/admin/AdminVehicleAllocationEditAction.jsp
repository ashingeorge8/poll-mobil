<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="com.election.dao.VehicleAllocationDao"%>
<%@ page import="com.election.beans.VehicleAllocationBean"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title></title>
</head>
<body>
<%
int allocationId = Integer.parseInt(request.getParameter("allocationId"));
String location = request.getParameter("location");
String assignedOfficer = request.getParameter("assignedOfficer");

VehicleAllocationBean vab = new VehicleAllocationBean();
vab.setAllocationId(allocationId);
vab.setLocation(location);
vab.setAssignedOfficer(assignedOfficer);

boolean flag = VehicleAllocationDao.updateAllocation(vab);
if(flag)
response.sendRedirect("AdminVehicleAllocation.jsp");
else
response.sendRedirect("AdminVehicleAllocation.jsp");
%>
%>
</body>
</html>