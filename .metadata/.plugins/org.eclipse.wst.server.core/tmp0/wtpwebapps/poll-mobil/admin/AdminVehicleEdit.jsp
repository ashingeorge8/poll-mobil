<%@include file="AdminHeader.jsp"%>
<%@page import="com.election.beans.VehicleBean" %>
    <%@page import="com.election.dao.VehicleDao" %>
    
    <%
    VehicleBean vehicleEditBean = new VehicleBean();

    String vIdStr = request.getParameter("vId");

    if (vIdStr != null && !vIdStr.equals("")) {
        int vehicleId = Integer.parseInt(vIdStr);

        VehicleBean vb = new VehicleBean();
        vb.setVehicleId(vehicleId);

        vehicleEditBean = VehicleDao.fetchVehicleById(vb);
    }
%>
<div class="table-container">
<form name="ownerEdit" method="post" action="AdminVehicleEditAction.jsp">
    <table class="styled-table">
        <tr>
            <td></td>
            <td>
                <input type="hidden" name="vehicleId" value="<%= vehicleEditBean.getVehicleId() %>" />
            </td>
        </tr>

        <tr>
            <td>Vehicle Number</td>
            <td>
                <input type="text" name="vehicleNo" value="<%= vehicleEditBean.getVehicleNo() %>" />
            </td>
        </tr>

        <tr>
            <td>Vehicle Type</td>
            <td>
                <input type="text" name="vehicleType" value="<%= vehicleEditBean.getVehicleType() %>" />
            </td>
        </tr>

        <tr>
            <td>Vehicle Model</td>
            <td>
                <input type="text" name="vehicleModel" value="<%= vehicleEditBean.getVehicleModel() %>" />
            </td>
        </tr>
        <tr>
            <td></td>
            <td><input type="submit" value="UPDATE" /></td>
        </tr>
    </table>
</form>
</div>


<%@include file="../footer.html" %>