<%@include file="AdminHeader.jsp"%>
    <%@page import="com.election.beans.OwnerBean" %>
    <%@page import="com.election.dao.OwnerDao" %>

<%
int ownerId=Integer.parseInt(request.getParameter("OnrId")); 
OwnerBean ownerBean=new OwnerBean();
ownerBean.setOwnerId(ownerId);

OwnerBean ownerEditBean=new OwnerBean();
ownerEditBean=OwnerDao.fetchOwnerById(ownerBean);
%>
<div class="table-container">
<form name="ownerEdit" method="post" action="OwnerEditAction.jsp">
    <table class="styled-table">
        <tr>
            <td></td>
            <td>
                <input type="hidden" name="ownerId" value="<%= ownerEditBean.getOwnerId() %>" />
            </td>
        </tr>

        <tr>
            <td>Owner Name</td>
            <td>
                <input type="text" name="ownerName" value="<%= ownerEditBean.getName() %>" />
            </td>
        </tr>

        <tr>
            <td>Phone No</td>
            <td>
                <input type="text" name="contactNo" value="<%= ownerEditBean.getContactNo() %>" />
            </td>
        </tr>

        <tr>
            <td>Address</td>
            <td>
                <input type="text" name="address" value="<%= ownerEditBean.getAddress() %>" />
            </td>
        </tr>

        <tr>
            <td>Aadhar No</td>
            <td>
                <input type="text" name="aadharNo" value="<%= ownerEditBean.getAadharNo() %>" />
            </td>
        </tr>

        <tr>
            <td></td>
            <td><input type="submit" value="UPDATE" /></td>
        </tr>
    </table>
</form>
</div>



<%@include file="../footer.html" %>