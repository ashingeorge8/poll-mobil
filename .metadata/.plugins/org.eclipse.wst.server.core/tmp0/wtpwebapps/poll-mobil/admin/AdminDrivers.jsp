<%@include file="AdminHeader.jsp"%>
<%@ page import="com.election.dao.DriverDao"%>
<%@ page import="com.election.beans.DriverBean"%>
<%@ page import= "java.util.List"%>
<%@ page import= "java.util.ArrayList"%> 
<%
	String v= request.getParameter("v");
	String caption = "";

	if (v != null) {
    if (v.equals("1")) caption = "Already Exist!";
    else if (v.equals("2")) caption = "Inserted Successfully!";
    else if (v.equals("3")) caption = "OOPS! Please try again!";
    else if (v.equals("4")) caption = "Updated Successfully!";
    else if (v.equals("5")) caption = "Deleted Successfully!";
}
%>
<%
    List<DriverBean> list = DriverDao.getPendingDrivers(); 		
%>  
<h2>Pending Driver Approvals</h2>
<div class="container">
<table class="styled-table" >
<thead>
    <tr>
    	<th>Vehicle ID</th>
        <th>Driver Name</th>
        <th>Contact</th>
        <th>Aadhar</th>
        <th>Action</th>
    </tr>
   </thead>
   <tbody>
<% 
	for(DriverBean db : list){
%>
    <tr>
    	<td><%= db.getVehicleId() %></td>
        <td><%= db.getName() %></td>
        <td><%= db.getContactNo() %></td>
        <td><%= db.getAadharNo() %></td>
 

        <td>
            <a href="AdminDriverAccept.jsp?driverId=<%= db.getDriverId() %>">Accept</a> |
            <a href="AdminDriverReject.jsp?driverId=<%= db.getDriverId() %>">Reject</a>
        </td>
    </tr>
<%
}
%>
</tbody>
</table>
</div>

<%@include file="../footer.html"%>
