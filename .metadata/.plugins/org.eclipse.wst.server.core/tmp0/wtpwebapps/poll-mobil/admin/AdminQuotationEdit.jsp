<%@include file="AdminHeader.jsp"%>
    <%@ page import="com.election.dao.QuotaionDao"%>
    <%@ page import="com.election.beans.QuotationBean"%>

<%
int quotationId=Integer.parseInt(request.getParameter("qId")); 
QuotationBean quotationBean=new QuotationBean();
quotationBean.setQuotationId(quotationId);

QuotationBean  quotationEditBean=new QuotationBean();
quotationEditBean=QuotaionDao.fetchQuotaionById(quotationBean);
%>
<div class="table-container">
<form name="quotaionEdit" method="post" action="AdminQuotationEditAction.jsp">
    <table class="styled-table">
        <tr>
            <td></td>
            <td>
                <input type="hidden" name="quotationId" value="<%= quotationEditBean.getQuotationId() %>" />
            </td>
        </tr>

        <tr>
            <td>Start Date</td>
            <td>
                <input type="text" name="startDate" value="<%= quotationEditBean.getStartDate() %>" />
            </td>
        </tr>

        <tr>
            <td>End Date</td>
            <td>
                <input type="text" name="endDate" value="<%= quotationEditBean.getEndDate() %>" />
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