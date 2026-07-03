<%@include file="AdminHeader.jsp"%>

<%@ page import="java.util.List" %>
<%@ page import="com.election.dao.PaymnetDao" %>
<%@ page import="com.election.dao.VehicleDao" %>
<%@ page import="com.election.beans.PaymentBean" %>
<%@ page import="com.election.beans.VehicleBean" %>

<%
    List<VehicleBean> vehicles = VehicleDao.getVehicle();
    String vehicleIdParam = request.getParameter("VehicleId");

    List<PaymentBean> history = null;

    if (vehicleIdParam != null && !vehicleIdParam.equals("")) {
        int vehicleId = Integer.parseInt(vehicleIdParam);
        history = PaymnetDao.getBillingHistory(vehicleId);
    }
%>

<br><br><br>

<div class="container">

    <h2>Payment Report</h2>

    <!-- VEHICLE FILTER -->
    <div class="section-box">
        <form method="get" action="AdminReports.jsp">
            <label>Select Vehicle</label>
            <select name="VehicleId" onchange="this.form.submit()">
                <option value="">-- Select Vehicle --</option>
                <% for (VehicleBean vb : vehicles) { %>
                    <option value="<%= vb.getVehicleId() %>"
                        <% if (vehicleIdParam != null && vb.getVehicleId() == Integer.parseInt(vehicleIdParam)) { %>
                            selected
                        <% } %>>
                        <%= vb.getVehicleNo() %>
                    </option>
                <% } %>
            </select>
        </form>
    </div>

    <!-- REPORT TABLE -->
    <div class="section-box">
        <table class="styled-table">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Vehicle No</th>
                    <th>Paid Amount</th>
                    <th>Payment Date</th>
                </tr>
            </thead>
            <tbody>
                <% 
                    if (history != null && !history.isEmpty()) {
                        for (PaymentBean pb : history) {
                %>
                <tr>
                    <td><%= pb.getBillingId() %></td>
                    <td><%= pb.getVehicleNo() %></td>
                    <td><%= pb.getPaidAmount() %></td>
                    <td><%= pb.getPaymentDate() %></td>
                </tr>
                <% 
                        }
                    } else {
                %>
                <tr>
                    <td colspan="4" style="text-align:center;">No payment records found</td>
                </tr>
                <% } %>
            </tbody>
        </table>
    </div>

</div>

<%@include file="../footer.html"%>
