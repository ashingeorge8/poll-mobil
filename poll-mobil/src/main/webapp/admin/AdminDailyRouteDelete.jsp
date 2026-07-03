<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="com.election.dao.DailyRouteDao" %>
<%@ page import="com.election.beans.DailyRouteBean" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%
int routeId = Integer.parseInt(request.getParameter("rId"));

DailyRouteBean dailyRouteBean = new DailyRouteBean();
dailyRouteBean.setDailyId(routeId);

boolean flag = DailyRouteDao.deleteDailyRoute(dailyRouteBean);

if (flag)
    response.sendRedirect("AdminDailyRoutes.jsp?v=5");
else
    response.sendRedirect("AdminDailyRoutes.jsp?v=3");
%>
</body>
</html>