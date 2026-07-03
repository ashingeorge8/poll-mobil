<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="com.election.dao.QuotaionDao"%>
<%@ page import="com.election.beans.QuotationBean"%>

<% 
int vehicleId=Integer.parseInt(request.getParameter("VehicleId"));
String startDate=request.getParameter("StartDate");
String endDate=request.getParameter("EndDate");

QuotationBean quotationBean=new QuotationBean();
quotationBean.setVehicleId(vehicleId);
quotationBean.setStartDate(startDate);
quotationBean.setEndDate(endDate);

boolean checkFlag=QuotaionDao.checkQuotationDetails(quotationBean);
if(checkFlag){
	response.sendRedirect("AdminQuotation.jsp?v=1");
}else {
	boolean flagInsert=QuotaionDao.insertQuotation(quotationBean);
	if(flagInsert){
		response.sendRedirect("AdminQuotation.jsp?v=2");
	}else{
		response.sendRedirect("AdminQuotation.jsp?v=3");
	}
}
%>