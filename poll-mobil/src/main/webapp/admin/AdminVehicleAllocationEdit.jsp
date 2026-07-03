<%@include file="AdminHeader.jsp"%>
<%@ page import="com.election.dao.VehicleAllocationDao"%>
<%@ page import="com.election.beans.VehicleAllocationBean"%>

<%
int allocationId = Integer.parseInt(request.getParameter("vaId"));

VehicleAllocationBean vehicleAllocationBean = new VehicleAllocationBean();
vehicleAllocationBean.setAllocationId(allocationId);

VehicleAllocationBean editBean = VehicleAllocationDao.fetchAllocationById(vehicleAllocationBean);
%>

<div class="table-container"> 
<form name="allocationEdit" method="post" action="AdminVehicleAllocationEditAction.jsp"> 
<table class="styled-table"> 
<tr> 
<td></td> 
	<td> 
		<input type="hidden" name="allocationId" value="<%= editBean.getAllocationId() %>" /> 
	</td> 
</tr>
<tr>
        <td>Location</td>
        <td>
            <input type="text" name="location" value="<%= editBean.getLocation() %>" />
        </td>
    </tr>
<tr>
        <td>Assigned Officer</td>
        <td>
            <input type="text" name="assignedOfficer" value="<%= editBean.getAssignedOfficer() %>" />
        </td>
    </tr>
    <tr>
        <td></td>
        <td><input type="submit" value="UPDATE" /></td>
    </tr>
</table>
</form> </div>

<%@include file="../footer.html" %>