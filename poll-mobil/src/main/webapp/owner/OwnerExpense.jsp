<%@include file="OwnerHeader.jsp"%>
<%@ page import= "java.util.List"%>
<%@ page import= "java.util.ArrayList"%> 
<%@ page import="com.election.dao.VehicleAllocationDao"%>
<%@ page import="com.election.dao.ExpenseDao"%>
<%@ page import="com.election.beans.VehicleAllocationBean"%>
<%@ page import="com.election.beans.ExpenseBean"%>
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

int ownerId = Integer.parseInt(session.getAttribute("ownerId").toString());
    List<VehicleAllocationBean> listAlloc =VehicleAllocationDao.getAllocatedVehiclesByOwner(ownerId);
    
    List<ExpenseBean> listExp = ExpenseDao.getExpensesByOwner(ownerId);
%>
<script>
function validateExpense() {
    if (document.expenseForm.allocationId.value == "") {
        alert("Please select Vehicle");
        return false;
    }
    if (document.expenseForm.expenseDate.value == "") {
        alert("Please select Date");
        return false;
    }
    if (document.expenseForm.category.value == "") {
        alert("Please select Category");
        return false;
    }
    if (document.expenseForm.amount.value == "") {
        alert("Please enter Amount");
        return false;
    }
    return true;
}
</script>
<br><br><br>

<div class="container">
    <h2>Enter Vehicle Expenses</h2>

    <div class="section-box">
        <form name="expenseForm" method="post" action="OwnerExpenseInsertAction.jsp">

            <label>Select Vehicle</label>
            <select name="allocationId">
                <option value="">-- Select Vehicle --</option>
                <% for(VehicleAllocationBean va : listAlloc) { %>
                    <option value="<%= va.getAllocationId() %>">
                        <%= va.getVehicleNo() %>
                    </option>
                <% } %>
            </select><br>
	<label>Date</label>
            <input type="date" name="expenseDate"><br>

            <label>Category</label>
            <select name="category">
                <option value="">-- Select Category --</option>
                <option value="REPAIR">Repair</option>
                <option value="ACCIDENTAL_DAMAGE">Accidental Damage</option>
            </select><br>

            <label>Amount</label>
            <input type="text" name="amount"><br>
	<input type="submit" value="SAVE" onclick="return validateExpense()">
        </form>
    </div>

    <div class="alert-msg"><%= caption %></div>

    <h2>Expense List</h2>

    <div class="section-box">
        <table class="styled-table">
        <thead>
                <tr>
                    <th>ID</th>
                    <th>Vehicle</th>
                    <th>Date</th>
                    <th>Category</th>
                    <th>Amount</th>
                    <th>Status</th>
                    <th>Edit</th>
                    <th>Delete</th>
                </tr>
            </thead>

            <tbody>
                <% for(ExpenseBean eb : listExp) { %>
                <tr>
                    <td><%= eb.getExpenseId() %></td>
                    <td><%= eb.getVehicleNo() %></td>
                    <td><%= eb.getExpenseDate() %></td>
                    <td><%= eb.getCategory() %></td>
                    <td><%= eb.getAmount() %></td>
                    <td><%= eb.getStatus() %></td>

                    <td><a href="OwnerExpenseEdit.jsp?eId=<%= eb.getExpenseId() %>" class="action-btn">Edit</a></td>
                    <td><a href="OwnerExpenseDelete.jsp?eId=<%= eb.getExpenseId() %>" class="action-btn delete" onclick="return confirm('Delete?');">Delete</a></td>
                </tr>
                <% } %>
            </tbody>
        </table>
    </div>
</div>

<%@include file="../footer.html" %>
