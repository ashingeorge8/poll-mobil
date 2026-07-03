<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="com.election.dao.ExpenseDao" %>

<%
int expenseId = Integer.parseInt(request.getParameter("expenseId"));

boolean flag = ExpenseDao.updateExpenseStatus(expenseId, "APPROVED");

response.sendRedirect("AdminExpenses.jsp?v=approved");
%>