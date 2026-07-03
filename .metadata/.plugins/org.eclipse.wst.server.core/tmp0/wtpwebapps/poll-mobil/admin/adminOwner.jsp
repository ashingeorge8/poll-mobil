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
    List<OwnerBean> list = OwnerDao.listOwners(); 		
%>  
	<script>
	function valForm() {
		if (document.owner.OwnerName.value== "") {
			alert("Please enter Owner name");
			return false;
		}
		if (document.owner.OwnerPhone.value== "") {
			alert("Please enter Phone No");
			return false;
		}
		if (isNaN(document.owner.OwnerPhone.value)) {
			alert("Please enter a valid numeric Phone No");
			return false;
		}
		if (document.owner.OwnerAddress.value== "") {
			alert("Please enter Address");
			return false;
		}
		if (document.owner.OwnerAadhar.value== "") {
			alert("Please enter Aadhar No");
			return false;
		}
		return true;
	}
</script>
<br><br><br>
<div class="container">
    <h2>Owner Details</h2>

    <div class="section-box">

		<form name="owner" method="post" action="AdminOwnerInsertAction.jsp">

		<label>Owner Name</label>
        <input type="text" name="OwnerName"><br>

        <label>Phone Number</label>
        <input type="text" name="OwnerPhone"><br>

        <label>Address</label>
        <input type="text" name="OwnerAddress"><br>

        <label>Aadhar Number</label>
        <input type="text" name="OwnerAadhar"><br>

        <label>Username</label>
        <input type="text" name="username"><br>

        <label>Password</label>
        <input type="text" name="password"><br>

		
        <input type="submit" value="SAVE" onclick="return valForm()">

		</form>
	
	</div>
	<div class="alert-msg"><%= caption %></div>
	<h2>Owner List</h2>
	<div class="section-box">
	
		<table class="styled-table">
   			<thead>
        	<tr>
          	  	<th>ID</th>
            	<th>Owner Name</th>
            	<th>Phone</th>
            	<th>Address</th>
            	<th>Aadhar</th>
            	<th>Edit</th>
            	<th>Delete</th>
        	</tr>
    		</thead>

    		<tbody>
   				<% for(OwnerBean ob : list) { %>
       			<tr>
            		<td><%= ob.getOwnerId() %></td>
            		<td><%= ob.getName() %></td>
           		 	<td><%= ob.getContactNo() %></td>
            		<td><%= ob.getAddress() %></td>
            		<td><%= ob.getAadharNo() %></td>

            		<td><a class="action-btn" href="ownerEdit.jsp?OnrId=<%= ob.getOwnerId() %>">Edit</a></td>
            		<td><a class="action-btn delete" href="OwnerDelete.jsp?OnrId=<%= ob.getOwnerId() %>" onclick="return confirm('Delete?');">Delete</a></td>
        		</tr>
    			<% } %>
    		</tbody>
		</table>
	</div>
</div> 



<%@include file="../footer.html" %>