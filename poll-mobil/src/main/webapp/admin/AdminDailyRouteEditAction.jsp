<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="com.election.dao.DailyRouteDao"%>
<%@ page import="com.election.beans.DailyRouteBean"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Edit Daily Route</title>
</head>
<body>
<%
int routeId = Integer.parseInt(request.getParameter("routeId"));
int vehicleId = Integer.parseInt(request.getParameter("vehicleId"));

double startKm = Double.parseDouble(request.getParameter("startKm"));
double endKm = Double.parseDouble(request.getParameter("endKm"));
double actualKm = Double.parseDouble(request.getParameter("actualKm"));

String date = request.getParameter("date");
String route = request.getParameter("route");

DailyRouteBean dailyRouteBean = new DailyRouteBean();
dailyRouteBean.setDailyId(routeId);
dailyRouteBean.setVehicleId(vehicleId);
dailyRouteBean.setStartKilometer(startKm);
dailyRouteBean.setEndKilometer(endKm);
dailyRouteBean.setActualKilometer(actualKm);
dailyRouteBean.setRouteDate(date);
dailyRouteBean.setRoute(route);

boolean flag = DailyRouteDao.updateDailyRoute(dailyRouteBean);

if(flag)
    response.sendRedirect("AdminDailyRoutes.jsp");
else
    response.sendRedirect("AdminDailyRoutes.jsp");
%>

</body>
</html>
