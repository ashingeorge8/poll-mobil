<%@include file="OwnerHeader.jsp"%>
<%@ page import="com.election.dao.ExpenseDao"%>
<%@ page import="com.election.beans.ExpenseBean"%>

<%
int expenseId = Integer.parseInt(request.getParameter("eId"));
ExpenseBean eb = ExpenseDao.fetchExpenseById(expenseId);

// if eb is null redirect back
if (eb == null) {
    response.sendRedirect("OwnerExpense.jsp?v=3");
    return;
}
%>

<div class="table-container">
<form name="expenseEdit" method="post" action="OwnerExpenseEditAction.jsp">
    <table class="styled-table">
        <tr>
            <td></td>
            <td>
                <input type="hidden" name="expenseId" value="<%= eb.getExpenseId() %>" />
                <input type="hidden" name="allocationId" value="<%= eb.getAllocationId() %>" />
            </td>
        </tr>

        <tr>
            <td>Vehicle</td>
            <td><input type="text" readonly value="<%= eb.getVehicleNo() %>"></td>
        </tr>

        <tr>
            <td>Date</td>
            <td><input type="date" name="expenseDate" value="<%= eb.getExpenseDate() %>" /></td>
        </tr>

        <tr>
            <td>Category</td>
            <td>
                <select name="category">
                    <option value="REPAIR" <%= "REPAIR".equals(eb.getCategory()) ? "selected" : "" %>>Repair</option>
                    <option value="ACCIDENTAL_DAMAGE" <%= "ACCIDENTAL_DAMAGE".equals(eb.getCategory()) ? "selected" : "" %>>Accidental Damage</option>
                </select>
            </td>
        </tr>

        <tr>
            <td>Amount</td>
            <td><input type="text" name="amount" value="<%= eb.getAmount() %>" /></td>
        </tr>

        <tr>
            <td></td>
            <td><input type="submit" value="UPDATE" /></td>
        </tr>
    </table>
</form>
</div>

<%@include file="../footer.html"%>