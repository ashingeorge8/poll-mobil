<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="com.election.dao.DailyRouteDao" %>
<%@ page import="com.election.beans.DailyRouteBean" %>
<% 
int vehicleId = Integer.parseInt(request.getParameter("VehicleId"));
double startKm = Double.parseDouble(request.getParameter("StartKm"));
double endKm = Double.parseDouble(request.getParameter("EndKm"));
double actualKm = Double.parseDouble(request.getParameter("ActualKm"));

String date = request.getParameter("Date");
String route = request.getParameter("Route");

DailyRouteBean dailyRouteBean=new DailyRouteBean();
dailyRouteBean.setVehicleId(vehicleId);
dailyRouteBean.setActualKilometer(actualKm);
dailyRouteBean.setEndKilometer(endKm);
dailyRouteBean.setStartKilometer(actualKm);
dailyRouteBean.setRouteDate(date);
dailyRouteBean.setRoute(route);

boolean checkFlag=DailyRouteDao.checkDailyrouteDetails(dailyRouteBean);
if(checkFlag){
	response.sendRedirect("AdminDailyRoutes.jsp?v=1");
}else {
boolean status = DailyRouteDao.insertDailyRoute(dailyRouteBean);

if (status) {
    response.sendRedirect("AdminDailyRoutes.jsp?v=2");
} else {
    response.sendRedirect("AdminDailyRoutes.jsp?v=3");
}
}
%>