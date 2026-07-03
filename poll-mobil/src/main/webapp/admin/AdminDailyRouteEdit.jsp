<%@include file="AdminHeader.jsp"%>
<%@ page import="com.election.dao.DailyRouteDao"%>
<%@ page import="com.election.beans.DailyRouteBean"%>

<%
int routeId = Integer.parseInt(request.getParameter("rId"));
DailyRouteBean drBean = new DailyRouteBean();
drBean.setDailyId(routeId);

DailyRouteBean dailyRouteEditBean = DailyRouteDao.fetchDailyRouteById(drBean);
%>
<script>
function calculateActual() {
    let start = document.getElementById("startKm").value;
    let end = document.getElementById("endKm").value;

    if (start && end) {
        document.getElementById("actualKm").value = end - start;
    }
}
</script>
<div class="table-container">
<form name="dailyRouteEdit" method="post" action="AdminDailyRouteEditAction.jsp">
    <table class="styled-table">

        <tr>
            <td></td>
            <td>
                <input type="hidden" name="routeId" value="<%= dailyRouteEditBean.getDailyId() %>">
                <input type="hidden" name="vehicleId" value="<%= dailyRouteEditBean.getVehicleId() %>">
            </td>
        </tr>

        <tr>
            <td>Start Kilometer</td>
            <td>
                <input type="text" id="startKm" name="startKm" 
                       value="<%= dailyRouteEditBean.getStartKilometer() %>" 
                       onkeyup="calculateActual()">
            </td>
        </tr>

        <tr>
            <td>End Kilometer</td>
            <td>
                <input type="text" id="endKm" name="endKm"
                       value="<%= dailyRouteEditBean.getEndKilometer() %>"
                       onkeyup="calculateActual()">
            </td>
        </tr>

        <tr>
            <td>Actual Kilometer</td>
            <td>
                <input type="text" id="actualKm" name="actualKm"
                       value="<%= dailyRouteEditBean.getActualKilometer() %>" readonly>
            </td>
        </tr>

        <tr>
            <td>Date</td>
            <td>
                <input type="text" name="date"
                       value="<%= dailyRouteEditBean.getRouteDate() %>">
            </td>
        </tr>

        <tr>
            <td>Route</td>
            <td>
                <input type="text" name="route"
                       value="<%= dailyRouteEditBean.getRoute() %>">
            </td>
        </tr>

        <tr>
            <td></td>
            <td><input type="submit" value="UPDATE"></td>
        </tr>

    </table>
</form>
</div>

<%@include file="../footer.html" %>