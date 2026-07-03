<%@include file="AdminHeader.jsp"%>
<%@ page import= "java.util.List"%>
<%@ page import= "java.util.ArrayList"%> 
<%@page import="com.election.beans.kmRateBean" %>
    <%@page import="com.election.dao.kmRateDao" %>

<%
    String v= request.getParameter("v");
    String caption = "";

    if (v != null) {
        if (v.equals("1")) caption = "Already Exist!";
        else if (v.equals("2")) caption = "Inserted Successfully!";
        else if (v.equals("3")) caption = "OOPS! Please try again!";
        else if (v.equals("4")) caption = "Updated Successfully!";
        else if (v.equals("5")) caption = "Deleted Successfully!";
    }
    List<kmRateBean> list = kmRateDao.getAllRates();
%>

<script>
function valForm() {
    if (document.kmRateForm.year.value== "") {
        alert("Please enter Year");
        return false;
    }
    if (document.kmRateForm.rate.value== "") {
        alert("Please enter Rate per KM");
        return false;
    }
    if (isNaN(document.kmRateForm.rate.value)) {
        alert("Please enter a valid numeric Rate");
        return false;
    }
    return true;
}
</script>

<br><br><br>
<div class="container">
    <h2>Set KM Rate</h2>

    <div class="section-box">
        <form name="kmRateForm" method="post" action="KmRateInsert.jsp" onsubmit="return valForm()">
            <label>Year</label>
            <input type="number" name="year"><br><br>

            <label>Rate per KM</label>
            <input type="text" name="rate"><br><br>

            <input type="submit" value="SAVE">
        </form>
    </div>

    <div class="alert-msg"><%= caption %></div>
</div>
<h2>Existing Rates</h2>
    <div class="section-box">
        <table class="styled-table">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Year</th>
                    <th>Rate</th>
                </tr>
            </thead>
            <tbody>
                <% for(kmRateBean kr : list) { %>
                    <tr>
                        <td><%= kr.getRateId() %></td>
                        <td><%= kr.getYear() %></td>
                        <td><%= kr.getKmRate() %></td>
                    </tr>
                <% } %>
            </tbody>
        </table>
    </div>
</div>

<%@include file="../footer.html" %>