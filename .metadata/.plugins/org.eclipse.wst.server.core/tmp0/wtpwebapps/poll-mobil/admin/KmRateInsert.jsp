<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@page import="com.election.beans.kmRateBean"%>
<%@page import="com.election.dao.kmRateDao"%>

<%
int year = Integer.parseInt(request.getParameter("year"));
double rate = Double.parseDouble(request.getParameter("rate"));

kmRateBean kr = new kmRateBean();
kr.setYear(year);
kr.setKmRate(rate);

boolean check = kmRateDao.checkYearExists(year);
if(check){
    response.sendRedirect("KmRate.jsp?v=1"); // Already exist
} else {
    boolean inserted = kmRateDao.insertRate(kr);
    if(inserted){
        response.sendRedirect("AdminkmPayment.jsp?v=2"); // Success
    } else {
        response.sendRedirect("AdminkmPayment.jsp?v=3"); // Error
    }
}
%>
