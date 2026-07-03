<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="com.election.dao.ExpenseDao"%>
<%@ page import="com.election.beans.ExpenseBean"%>

<%
int expenseId = Integer.parseInt(request.getParameter("expenseId"));
int allocationId = Integer.parseInt(request.getParameter("allocationId"));
String date = request.getParameter("expenseDate");
String category = request.getParameter("category");
double amount = 0;
try { amount = Double.parseDouble(request.getParameter("amount")); } catch(Exception e){ response.sendRedirect("OwnerExpense.jsp?v=3"); return; }

ExpenseBean eb = new ExpenseBean();
eb.setExpenseId(expenseId);
eb.setAllocationId(allocationId);
eb.setExpenseDate(date);
eb.setCategory(category);
eb.setAmount(amount);

boolean ok = ExpenseDao.updateExpense(eb);
if (ok) response.sendRedirect("OwnerExpense.jsp?v=4");
else response.sendRedirect("OwnerExpense.jsp?v=3");
%>
