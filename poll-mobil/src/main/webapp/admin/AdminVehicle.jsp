<%@include file="AdminHeader.jsp"%>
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
    List<OwnerBean> list = OwnerDao.getOwners();
	List<VehicleBean> listVehicle=VehicleDao.listVehicle();		
    		
%> 
	<script>
	function valForm() {
		if (document.vehicle.VehicleNo.value== "") {
			alert("Please enter Vehicle Number");
			return false;
		}
		if (document.vehicle.VehicleType.value== "") {
			alert("Please enter Vehicle Type");
			return false;
		}
		if (document.vehicle.OwnerAddress.value== "") {
			alert("Please enter Address");
			return false;
		}
		if (document.owner.VehicleModel.value== "") {
			alert("Please enter Vehicle Model");
			return false;
		}
		if (document.vehicle.OwnerId.value == "") {
		    alert("Please select an Owner");
		    return false;
		}
		return true;
	}
</script>

	<div class="alert-msg"><%= caption %></div>

<br><br><br>
<div class="container">
    <h2>Vehicle Details</h2>

    <div class="section-box">

		<form name="vehicle" method="post" action="AdminVehicleInsertAction.jsp">
		
		<label>Select Owner</label>
    	<select name="OwnerId">
        <option value="">-- Select Owner --</option>
        <% for(OwnerBean ob : list) { %>
            <option value="<%= ob.getOwnerId() %>">
                <%= ob.getName() %>
            </option>
        <% } %>
    	</select><br>

		<label>Vehicle Number</label>
        <input type="text" name="VehicleNo"><br>

        <label>Vehicle Type</label>
        <input type="text" name="VehicleType"><br>

        <label>Vehicle Model</label>
        <input type="text" name="VehicleModel"><br>
		
        <input type="submit" value="SAVE" onclick="return valForm()">

		</form>
	
	</div>
	<div class="alert-msg"><%= caption %></div>
	<h2>Vehicle List</h2>
	<div class="section-box">
	
		<table class="styled-table">
   			<thead>
        	<tr>
          	  	<th>ID</th>
            	<th>Vehicle No</th>
            	<th>Vehicle Type</th>
            	<th>Vehicle Model</th>
            	<th>Edit</th>
            	<th>Delete</th>
        	</tr>
    		</thead>

    		<tbody>
   				<% for(VehicleBean vb : listVehicle) { %>
       			<tr>
            		<td><%= vb.getVehicleId() %></td>
            		<td><%= vb.getVehicleNo() %></td>
           		 	<td><%= vb.getVehicleType() %></td>
            		<td><%= vb.getVehicleModel() %></td>


            		<td><a class="action-btn" href="AdminVehicleEdit.jsp?vId=<%= vb.getVehicleId() %>">Edit</a></td>
            		<td><a class="action-btn delete" href="AdminOwnerDelete.jsp?vId=<%= vb.getVehicleId() %>" onclick="return confirm('Delete?');">Delete</a></td>
        		</tr>
    			<% } %>
    		</tbody>
		</table>
	</div>
</div> 



<%@include file="../footer.html" %>