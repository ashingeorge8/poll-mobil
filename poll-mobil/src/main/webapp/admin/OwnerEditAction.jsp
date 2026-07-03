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
int ownerId=Integer.parseInt(request.getParameter("ownerId"));
String ownerName=request.getParameter("ownerName");
String contactNo=request.getParameter("contactNo");
String address=request.getParameter("address");
String aadharNo=request.getParameter("aadharNo");

OwnerBean ownerBean=new OwnerBean();
ownerBean.setOwnerId(ownerId);
ownerBean.setName(ownerName.toUpperCase().trim());
ownerBean.setContactNo(contactNo.toUpperCase().trim());
ownerBean.setAddress(address.toUpperCase().trim());
ownerBean.setAadharNo(aadharNo.toUpperCase().trim());

boolean flag=OwnerDao.updateOwner(ownerBean);
if(flag)
	response.sendRedirect("adminOwner.jsp");
else
	response.sendRedirect("AdminHome.jsp");

%>

</body>
</html>