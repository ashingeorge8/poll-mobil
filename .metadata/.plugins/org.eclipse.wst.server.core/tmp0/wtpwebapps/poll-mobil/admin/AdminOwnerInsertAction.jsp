<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
   <%@page import="com.election.beans.OwnerBean" %>
    <%@page import="com.election.dao.OwnerDao" %>
    <%@page import="com.election.beans.LoginBean" %>
    <%@page import="com.election.dao.LoginDao" %>
<% 

String OwnerName=request.getParameter("OwnerName");
String OwnerPhone=request.getParameter("OwnerPhone");
String OwnerAddress=request.getParameter("OwnerAddress");
String OwnerAadhar=request.getParameter("OwnerAadhar");
String username = request.getParameter("username");
String password = request.getParameter("password");

LoginBean loginBean=new LoginBean();
loginBean.setUsername(username);
loginBean.setPassword(password);
loginBean.setRole("owner");

int newLoginId = LoginDao.insertLogin(loginBean);
if (newLoginId <= 0) {
	response.sendRedirect("adminOwner.jsp?v=3");
} else {

	OwnerBean ownerBean=new OwnerBean();
	ownerBean.setName(OwnerName.toUpperCase().trim());
	ownerBean.setContactNo(OwnerPhone.toUpperCase().trim());
	ownerBean.setAadharNo(OwnerAadhar.toUpperCase().trim());
	ownerBean.setAddress(OwnerAddress.toUpperCase().trim());
	ownerBean.setLoginId(newLoginId);
	boolean checkFlag=OwnerDao.checkOwnerDetails(ownerBean);
	if(checkFlag){
		response.sendRedirect("adminOwner.jsp?v=1");
	}else {
		boolean flagInsert=OwnerDao.insertOwnerDetails(ownerBean);
		if(flagInsert){
			response.sendRedirect("adminOwner.jsp?v=2");
		}else{
			response.sendRedirect("adminOwner.jsp?v=3");
		}
	}

}






%>