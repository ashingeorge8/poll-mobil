<%@include file="AdminHeader.jsp"%>
<%@ page import="java.util.List"%>
<%@ page import="java.util.ArrayList"%>
<%@ page import="com.election.beans.VehicleBean"%>
<%@ page import="com.election.dao.VehicleDao"%>
<%@ page import="com.election.dao.DriverDao"%>
<%@ page import="com.election.beans.DriverBean"%>
<%@ page import="com.election.dao.VehicleAllocationDao"%>
<%@ page import="com.election.beans.VehicleAllocationBean"%>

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
%>
<%
    String selectedOwner = request.getParameter("ownerId");
    String selectedVehicle = request.getParameter("vehicleId");
%>
<script>
    function valForm() {
        if (document.vehicleAlloc.ownerId.value == "") {
            alert("Please select a owner");
            return false;
        }
        if (document.vehicleAlloc.vehicleId.value == "") {
            alert("Please select a vehicle");
            return false;
        }
        if (document.vehicleAlloc.driverId.value == "") {
            alert("Please select a driver");
            return false;
        }
        if (document.vehicleAlloc.location.value == "") {
            alert("Please enter the location");
            return false;
        }
        if (document.vehicleAlloc.assignedOfficer.value == "") {
            alert("Please enter the assigned officer");
            return false;
        }
        return true;
    }
</script>
<br><br><br>
<div class="container">
    <h2>Vehicle Allocation</h2>

    <div class="section-box">
    <form name="vehicleAlloc" method="post" action="AdminVehicleAllocation.jsp">
	<input type="hidden" name="doInsert" value="1">
            <label>Select Owner</label>
    <select name="ownerId" onchange="this.form.submit()">
        <option value="">-- Select Owner --</option>

    <%
        List<OwnerBean> owners = OwnerDao.getOwners();
        for(OwnerBean o : owners){
    %>
         <option value="<%= o.getOwnerId() %>"
            <%= (selectedOwner != null && selectedOwner.equals(String.valueOf(o.getOwnerId()))) ? "selected" : "" %>>
            <%= o.getName() %>
        </option>
        <% } %>
    </select>

<br><br>
<label>Select Vehicle</label>
    <select name="vehicleId" onchange="this.form.submit()">
        <option value="">-- Select Vehicle --</option>
    <%
    if (selectedOwner != null && !selectedOwner.isEmpty()) {
        List<VehicleBean> vehicles = VehicleDao.getVehiclesByOwner(Integer.parseInt(selectedOwner));
        for (VehicleBean vb : vehicles) {
%>

        <option value="<%= vb.getVehicleId() %>"
            <%= (selectedVehicle != null && selectedVehicle.equals(String.valueOf(vb.getVehicleId()))) ? "selected" : "" %>>
            <%= vb.getVehicleNo() %>
        </option>
        <% } } %>
    </select>
<br><br>
<label>Select Driver</label>
    <select name="driverId">
        <option value="">-- Select Driver --</option>

        <%
            if (selectedVehicle != null && !selectedVehicle.isEmpty()) {
                List<DriverBean> drivers = DriverDao.getApprovedDriversByVehicle(Integer.parseInt(selectedVehicle));
                for (DriverBean db : drivers) {
        %>
        <option value="<%= db.getDriverId() %>">
            <%= db.getName() %>
        </option>
        <% } } %>
    </select>
<br><br>
<label>Location</label>
            <input type="text" name="location"><br>

            <label>Assigned Officer</label>
            <input type="text" name="assignedOfficer"><br>

           <input type="submit" value="ASSIGN"
           formaction="AdminVehicleAllocationInsertAction.jsp"
           onclick="return valForm()">

     </form>
     </div>
	<div class="alert-msg"><%= caption %></div>
	<h2>Allocated Vehicles</h2>
    <div class="section-box">
        <table class="styled-table">
            <thead>
                <tr>
                <th>ID</th>
                    <th>Vehicle No</th>
                    <th>Location</th>
                    <th>Officer</th>
                    <th>Edit</th>
                    <th>Delete</th>
                   </tr>
            </thead>
            <%
    List<VehicleAllocationBean> list = VehicleAllocationDao.getAllAllocation();
    for(VehicleAllocationBean a : list){
        VehicleBean vb = VehicleDao.getVehiclesByOwner(a.getOwnerId())
            .stream().filter(vh->vh.getVehicleId()==a.getVehicleId()).findFirst().orElse(null);
%>
 <tbody>
	<tr>
                    <td><%= a.getAllocationId() %></td>
                    <td><%= vb.getVehicleNo() %></td>
                    <td><%= a.getLocation() %></td>
                    <td><%= a.getAssignedOfficer() %></td>

                    <td><a class="action-btn" href="AdminVehicleAllocationEdit.jsp?vaId=<%= a.getAllocationId() %>">Edit</a></td>
                    <td><a class="action-btn delete" href="AdminVehicleAllocationDelete.jsp?vaId=<%= a.getAllocationId() %>"
                        onclick="return confirm('Delete?');">Delete</a></td>
                </tr>
               <% } %>
              </tbody>
        </table>
    </div>
</div>
                  

<%@include file="../footer.html"%>