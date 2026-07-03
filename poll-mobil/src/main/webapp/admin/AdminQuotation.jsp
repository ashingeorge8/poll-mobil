<%@include file="AdminHeader.jsp"%>
<%@ page import="java.util.List"%>
<%@ page import="java.util.ArrayList"%>
<%@ page import="com.election.beans.VehicleBean"%>
<%@ page import="com.election.beans.QuotationBean"%>
<%@ page import="com.election.dao.VehicleDao"%>
<%@ page import="com.election.dao.QuotaionDao"%>

<%
    String v = request.getParameter("v");
    String caption = "";

    if (v != null) {
        if (v.equals("1")) caption = "Already Exist!";
        else if (v.equals("2")) caption = "Inserted Successfully!";
        else if (v.equals("3")) caption = "OOPS! Please try again!";
        else if (v.equals("4")) caption = "Updated Successfully!";
        else if (v.equals("5")) caption = "Deleted Successfully!";
    }

    List<VehicleBean> listVehicle = VehicleDao.getVehicle();
   List<QuotationBean> listQuotation = QuotaionDao.getAllQuotations();
%>

<script>
    function valForm() {
        if (document.quotation.VehicleId.value == "") {
            alert("Please select a Vehicle");
            return false;
        }
        if (document.quotation.StartDate.value == "") {
            alert("Please select Start Date");
            return false;
        }
        if (document.quotation.EndDate.value == "") {
            alert("Please select End Date");
            return false;
        }
        return true;
    }
</script>

<br><br><br>
<div class="container">
    <h2>Vehicle Quotation</h2>

    <div class="section-box">

        <form name="quotation" method="post" action="AdminQuotationInsertAction.jsp">

            <label>Select Vehicle</label>
            <select name="VehicleId">
                <option value="">-- Select Vehicle --</option>
                <% for (VehicleBean vb : listVehicle) { %>
                    <option value="<%= vb.getVehicleId() %>">
                        <%= vb.getVehicleNo() %>
                    </option>
                <% } %>
            </select><br>

            <label>Start Date</label>
            <input type="date" name="StartDate"><br>

            <label>End Date</label>
            <input type="date" name="EndDate"><br>

            <input type="submit" value="SAVE" onclick="return valForm()">

        </form>

    </div>

    <div class="alert-msg"><%= caption %></div>

    <h2>Quotation List</h2>
    <div class="section-box">
        <table class="styled-table">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Vehicle No</th>
                    <th>Start Date</th>
                    <th>End Date</th>
                    <th>Edit</th>
                    <th>Delete</th>
                </tr>
            </thead>

            <tbody>
                <% for (QuotationBean qb : listQuotation) { %>
                <tr>
                    <td><%= qb.getQuotationId() %></td>
                    <td><%= qb.getVehicleNo() %></td>
                    <td><%= qb.getStartDate() %></td>
                    <td><%= qb.getEndDate() %></td>

                    <td><a class="action-btn" href="AdminQuotationEdit.jsp?qId=<%= qb.getQuotationId() %>">Edit</a></td>
                    <td><a class="action-btn delete" href="AdminQuotationDelete.jsp?qId=<%= qb.getQuotationId() %>"
                        onclick="return confirm('Delete?');">Delete</a></td>
                </tr>
                <% } %>
            </tbody>
        </table>
    </div>
</div>

<%@include file="../footer.html"%>
