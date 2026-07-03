<%@include file="AdminHeader.jsp"%>
<%@ page import="com.election.dao.ExpenseDao"%>
<%@ page import="com.election.beans.ExpenseBean"%>
<%@ page import="java.util.List"%>

<h2>Pending Expense Approvals</h2>

<%
    List<ExpenseBean> list = ExpenseDao.getPendingExpenses();
%>

<div class="container">
<table class="styled-table">
<thead>
<tr>
        <th>Allocation ID</th>
        <th>Expense Category</th>
        <th>Amount</th>
        <th>Date</th>
        <th>Action</th>
    </tr>
</thead>
<tbody>
<%
    for (ExpenseBean eb : list) {
%>
<tr>
    <td><%= eb.getAllocationId() %></td>
    <td><%= eb.getCategory() %></td>
    <td><%= eb.getAmount() %></td>
    <td><%= eb.getExpenseDate() %></td>

    <td>
        <a href="AdminExpenseAccept.jsp?expenseId=<%= eb.getExpenseId() %>">Accept</a> |
        <a href="AdminExpenseReject.jsp?expenseId=<%= eb.getExpenseId() %>">Reject</a>
    </td>
</tr>
<%
    }
%>

</tbody>
</table>
</div>

<%@include file="../footer.html"%>