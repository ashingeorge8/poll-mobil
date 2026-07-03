<%@include file="AdminHeader.jsp"%>
<%@ page import="java.util.List"%>
<%@ page import="java.util.ArrayList"%>
<%@ page import="com.election.dao.VehicleDao" %>
<%@ page import="com.election.beans.VehicleBean" %>
<%@ page import="com.election.dao.DailyRouteDao" %>
<%@ page import="com.election.beans.DailyRouteBean" %>

<%
    String v = request.getParameter("v");
    String caption = "";

    if (v != null) {
        if (v.equals("1")) caption = "Already Exist!";
        else if (v.equals("2")) caption = "Inserted Successfully!";
        else if (v.equals("3")) caption = "OOPS! Please try again!";
        else if (v.equals("4")) caption = "Updated Successfully!";
        else if (v.equals("5")) caption = "Deleted Successfully!";
    }

    List<VehicleBean> listVehicle = VehicleDao.getVehicle();
    List<DailyRouteBean> listDailyRoutes = DailyRouteDao.getAllDailyRoute();
%>
<script>
function calculateActual() {
    let start = parseFloat(document.getElementById("startKm").value);
    let end = parseFloat(document.getElementById("endKm").value);

    if (!isNaN(start) && !isNaN(end)) {
        document.getElementById("actualKm").value = end - start;
    }
}
</script>
<script>
    function valForm() {
        if (document.daily.VehicleId.value == "") {
            alert("Please select a Vehicle");
            return false;
        }
        if (document.daily.Route.value == "") {
            alert("Please enter route");
            return false;
        }
        if (document.daily.StartKm.value == "") {
            alert("Please enter Start Kilometer");
            return false;
        }
        if (document.daily.EndKm.value == "") {
            alert("Please enter End Kilometer");
            return false;
        }

        if (document.daily.Date.value == "") {
            alert("Please select Date");
            return false;
        }
        return true;
    }
</script>

<br><br><br>
<div class="container">
    <h2>Daily Route</h2>

    <div class="section-box">

        <form name="daily" method="post" action="AdminDailyRouteInsertAction.jsp">

            <label>Select Vehicle</label>
            <select name="VehicleId">
                <option value="">-- Select Vehicle --</option>
                <% for (VehicleBean vb : listVehicle) { %>
                    <option value="<%= vb.getVehicleId() %>">
                        <%= vb.getVehicleNo() %>
                    </option>
                <% } %>
            </select><br><br>
            <label>Route</label>
            <input type="text" name="Route"><br><br>

            <label>Start Kilometer</label>
            <input type="number" id="startKm" name="StartKm" onkeyup="calculateActual()"><br><br>
            
            <label>End Kilometer</label>
            <input type="number" id="endKm" name="EndKm" onkeyup="calculateActual()"><br><br>
            
            <label>Actual KM</label>
    		<input type="text" id="actualKm" name="ActualKm" readonly><br><br>

            <label>Date</label>
            <input type="date" name="Date"><br><br>

            <input type="submit" value="SAVE" onclick="return valForm()">

        </form>

    </div>
    <div class="alert-msg"><%= caption %></div>

    <h2>Quotation List</h2>
    <div class="section-box">
        <table class="styled-table">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Route</th>
                    <th>Vehicle No</th>
                    <th>Actual Kilometer</th>
                    <th>Date</th>
                    <th>Edit</th>
                    <th>Delete</th>
                </tr>
            </thead>
            <tbody>
            <% for (DailyRouteBean dr : listDailyRoutes) { %>
            <tr>
                <td><%= dr.getDailyId() %></td>
                <td><%= dr.getRoute() %></td>
                <td><%= dr.getVehicleNo() %></td>
                <td><%= dr.getActualKilometer() %></td>
                <td><%= dr.getRouteDate() %></td>

                <td><a class="action-btn" href="AdminDailyRouteEdit.jsp?rId=<%= dr.getDailyId() %>">Edit</a></td>
                    <td><a class="action-btn delete" href="AdminDailyRouteDelete.jsp?rId=<%= dr.getDailyId() %>"
                        onclick="return confirm('Delete?');">Delete</a></td>
                </tr>
                          <% } %>
            </tbody>
        </table>
    </div>
</div>

<%@include file="../footer.html"%>