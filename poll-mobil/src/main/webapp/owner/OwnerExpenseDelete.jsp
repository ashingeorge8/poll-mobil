<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="com.election.dao.ExpenseDao"%>

<%
int expenseId = Integer.parseInt(request.getParameter("eId"));

boolean ok = ExpenseDao.deleteExpense(expenseId);
if (ok) response.sendRedirect("OwnerExpense.jsp?v=5");
else response.sendRedirect("OwnerExpense.jsp?v=3");
%>