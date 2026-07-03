<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="com.election.dao.ExpenseDao"%>
<%@ page import="com.election.beans.ExpenseBean"%>

<%
String allocStr = request.getParameter("allocationId");
String date = request.getParameter("expenseDate");
String category = request.getParameter("category");
String amountStr = request.getParameter("amount");

int allocationId = Integer.parseInt(allocStr);
double amount = 0.0;
try { amount = Double.parseDouble(amountStr); 
} catch(Exception e) {
	response.sendRedirect("OwnerExpense.jsp?v=3"); 
return; }
boolean exists = ExpenseDao.checkIfExpenseExists(allocationId, date);
if (exists) {
    response.sendRedirect("OwnerExpense.jsp?v=1");
    return;
}

ExpenseBean eb = new ExpenseBean();
eb.setAllocationId(allocationId);
eb.setExpenseDate(date);
eb.setCategory(category);
eb.setAmount(amount);
eb.setStatus("PENDING");

boolean inserted = ExpenseDao.insertExpense(eb);
if (inserted) response.sendRedirect("OwnerExpense.jsp?v=2");
else response.sendRedirect("OwnerExpense.jsp?v=3");
%>