<%@include file="OwnerHeader.jsp"%>
<%@page import="com.election.beans.DriverBean" %>
<%@page import="com.election.dao.DriverDao" %>
<%
int driverId=Integer.parseInt(request.getParameter("dId")); 
DriverBean driverBean=new DriverBean();
driverBean.setDriverId(driverId);

    DriverBean driverEditBean=new DriverBean();
    driverEditBean=DriverDao.fetchDriverById(driverBean);
%>
<div class="table-container">
<form name="driverEdit" method="post" action="OwnerDriverEditAction.jsp">
    <table class="styled-table">
        <tr>
            <td></td>
            <td>
                <input type="hidden" name="vehicleId" value="<%= driverEditBean.getDriverId() %>" />
            </td>
        </tr>

        <tr>
            <td>Driver Name</td>
            <td>
                <input type="text" name="DriverName" value="<%= driverEditBean.getName() %>" />
            </td>
        </tr>

        <tr>
            <td>Phone Number</td>
            <td>
                <input type="text" name="DriverPhone" value="<%= driverEditBean.getContactNo() %>" />
            </td>
        </tr>

        <tr>
            <td>Aadhar No</td>
            <td>
                <input type="text" name="DriverAadhar" value="<%= driverEditBean.getAadharNo() %>" />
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