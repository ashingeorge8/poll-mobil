<%@include file="OwnerHeader.jsp"%>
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
List<VehicleBean> listVehicle=VehicleDao.getVehicle(); 	
List<DriverBean> listDriver=DriverDao.listDriver();
%>  
<script>
	function valForm() {
		if (document.driver.DriverAadhar.value== "") {
			alert("Please enter Driver Aadhar No");
			return false;
		}
		if (document.driver.DriverPhone.value== "") {
			alert("Please enter Driver Phone No");
			return false;
		}
		if (document.driver.DriverName.value== "") {
			alert("Please enter Driver Name");
			return false;
		}
		if (document.driver.VehicleId.value == "") {
		    alert("Please select a Vehicle");
		    return false;
		}
		return true;
	}
</script>

<br><br><br>
<div class="container">
    <h2>Driver Details</h2>

    <div class="section-box">

		<form name="driver" method="post" action="OwnerDriverInsertAction.jsp">
		
		<label>Select Vehicle</label>
    	<select name="VehicleId">
        <option value="">-- Select Owner --</option>
        <% for(VehicleBean vb : listVehicle) { %>
            <option value="<%= vb.getVehicleId() %>">
                <%= vb.getVehicleNo() %>
            </option>
        <% } %>
    	</select><br>

		<label>Driver Name</label>
        <input type="text" name="DriverName"><br>

        <label>Phone Number</label>
        <input type="text" name="DriverPhone"><br>

        <label>Aadhar No</label>
        <input type="text" name="DriverAadhar"><br>

		
        <input type="submit" value="SAVE" onclick="return valForm()">

		</form>
	
	</div>
	<div class="alert-msg"><%= caption %></div>
	<h2>Driver List</h2>
	<div class="section-box">
	
		<table class="styled-table">
   			<thead>
        	<tr>
          	  	<th>ID</th>
            	<th>Driver name</th>
            	<th>Driver Contact</th>
            	<th>Driver aadharNo</th>
            	<th>Status</th>
            	<th>Edit</th>
            	<th>Delete</th>
        	</tr>
    		</thead>

    		<tbody>
   				<% for(DriverBean db : listDriver) { %>
       			<tr>
            		<td><%= db.getDriverId() %></td>
            		<td><%= db.getName() %></td>
           		 	<td><%= db.getContactNo() %></td>
            		<td><%= db.getAadharNo() %></td>
					<td><%= db.getStatus() %></td>

            		<td><a class="action-btn" href="OwnerDriverEdit.jsp?dId=<%= db.getDriverId() %>">Edit</a></td>
            		<td><a class="action-btn delete" href="OwnerDriverDelete.jsp?dId=<%= db.getDriverId() %>" onclick="return confirm('Delete?');">Delete</a></td>
        		</tr>
    			<% } %>
    		</tbody>
		</table>
	</div>
</div> 
	








<%@include file="../footer.html" %>