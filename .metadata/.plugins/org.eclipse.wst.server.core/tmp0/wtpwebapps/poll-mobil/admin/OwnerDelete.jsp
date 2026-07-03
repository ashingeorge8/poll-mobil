<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@page import="com.election.beans.OwnerBean" %>
    <%@page import="com.election.dao.OwnerDao" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%
int ownerId=Integer.parseInt(request.getParameter("OnrId")); 
OwnerBean ownerBean=new OwnerBean();
ownerBean.setOwnerId(ownerId);

boolean flag=OwnerDao.deleteOwner(ownerBean);
if(flag)
	response.sendRedirect("adminOwner.jsp");
else
	response.sendRedirect("AdminHome.jsp");


%>

</body>
</html>