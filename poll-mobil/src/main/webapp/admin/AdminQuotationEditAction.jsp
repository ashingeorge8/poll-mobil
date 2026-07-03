<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="com.election.dao.QuotaionDao"%>
    <%@ page import="com.election.beans.QuotationBean"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title></title>
</head>
<body>
<%
int quotaionId=Integer.parseInt(request.getParameter("quotationId")); 
String startDate=request.getParameter("startDate");
String endDate=request.getParameter("endDate");

QuotationBean quotationBean=new QuotationBean();
quotationBean.setQuotationId(quotaionId);
quotationBean.setStartDate(startDate);
quotationBean.setEndDate(endDate);

boolean flag=QuotaionDao.updateQuotation(quotationBean);
if(flag)
	response.sendRedirect("AdminQuotation.jsp");
else
	response.sendRedirect("AdminQuotation.jsp");
%>

</body>
</html>