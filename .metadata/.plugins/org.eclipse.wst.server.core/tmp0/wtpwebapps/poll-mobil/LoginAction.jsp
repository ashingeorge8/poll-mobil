<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
  <%@ page import="com.election.beans.LoginBean" %>
<%@ page import="com.election.dao.LoginDao" %>  
 <%@ page import="com.election.dao.OwnerDao" %>   
  <%@ page import="com.election.beans.OwnerBean" %> 
<%
//step 1: getting parameters from front end
String username=request.getParameter("username");
String password=request.getParameter("password");

//step 2: create model object
LoginBean loginBean=new LoginBean();

//step 3: set values in model object

loginBean.setUsername(username);
loginBean.setPassword(password);

//step 4: call dao function (authenticate + authorize)

LoginBean checkBean=LoginDao.checkLogin(loginBean);
String userName=checkBean.getUsername();
String role=checkBean.getRole();

session.setAttribute("user",userName);

if(role.equalsIgnoreCase("admin")){
	response.sendRedirect("admin/AdminHome.jsp");
}else if(role.equalsIgnoreCase("owner")){
	OwnerBean owner = OwnerDao.getOwnerByUsername(userName);

    session.setAttribute("ownerId", owner.getOwnerId());
	response.sendRedirect("owner/OwnerHome.jsp");
}else
	response.sendRedirect("index.html");









%>