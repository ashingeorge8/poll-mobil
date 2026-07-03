<%@include file="OwnerHeader.jsp"%>
<%@ page import= "java.util.List"%>
<%@ page import="java.util.ArrayList"%>
<%@ page import="com.election.dao.VehicleDao"%>
<%@ page import="com.election.dao.PaymnetDao"%>
<%@ page import="com.election.beans.VehicleBean"%>
<%@ page import="com.election.beans.PaymentBean"%>

<%
    String v = request.getParameter("v");
    String caption = "";

    if (v != null) {
        if (v.equals("1")) caption = "Payment Saved Successfully!";
        else if (v.equals("2")) caption = "Error! Please Try Again!";
    }

    int ownerId = Integer.parseInt(session.getAttribute("ownerId").toString());
    List<VehicleBean> listVehicle = VehicleDao.getVehiclesByOwner(ownerId); // fetch only owner vehicles

    String vehicleIdParam = request.getParameter("VehicleId");
    PaymentBean bill = null;

    if (vehicleIdParam != null && !vehicleIdParam.equals("")) {
        int vid = Integer.parseInt(vehicleIdParam);
        bill = PaymnetDao.calculateBilling(vid);
    }
%>

<br><br><br>

<div class="container">
    <h2>Billing Overview</h2>

    <div class="section-box">
        <form method="get" action="OwnerBilling.jsp">
            <label>Select Vehicle</label>
            <select name="VehicleId" onchange="this.form.submit()">
                <option value="">-- Select Vehicle --</option>
                <% for(VehicleBean vb : listVehicle) { %>
                    <option value="<%= vb.getVehicleId() %>"
                        <% if(vehicleIdParam != null && vb.getVehicleId() == Integer.parseInt(vehicleIdParam)) { %>
                            selected
                        <% } %>>
                        <%= vb.getVehicleNo() %>
                    </option>
                <% } %>
            </select>
        </form>
    </div>

    <div class="alert-msg"><%= caption %></div>

    <% if(bill != null) { %>
    <!-- BILL SUMMARY BOX -->
    <h2>Billing Summary</h2>

    <div class="section-box">
        <table class="styled-table">
            <thead>
                <tr>
                    <th>Detail</th>
                    <th>Value</th>
                </tr>
            </thead>
            <tbody>
                <tr><td>Total Kilometer</td><td><%= bill.getTotalKm() %></td></tr>
                <tr><td>KM Rate</td><td><%= bill.getKmRate() %></td></tr>
                <tr><td>KM Amount</td><td><%= bill.getKmAmount() %></td></tr>
                <tr><td>Approved Expense</td><td><%= bill.getExpenseAmount() %></td></tr>
                <tr><td>Previous Payable</td><td><%= bill.getPreviousPayable() %></td></tr>
                <tr><td><b>Total Payable</b></td><td><b><%= bill.getTotalPayable() %></b></td></tr>
                <tr><td>Paid So Far</td><td><%= bill.getPaidAmount() %></td></tr>
                <tr><td><b>Remaining</b></td><td><b><%= bill.getRemainingAmount() %></b></td></tr>
            </tbody>
        </table>
    </div>

    <!-- PAYMENT HISTORY LIST -->
    <h2>Payment History</h2>

    <div class="section-box">
        <table class="styled-table">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Vehicle</th>
                    <th>Paid</th>
                    <th>Date</th>
                </tr>
            </thead>
            <tbody>
                <% 
                    List<PaymentBean> history = PaymnetDao.getBillingHistory(bill.getVehicleId());
                    for(PaymentBean bh : history) {
                %>
                <tr>
                    <td><%= bh.getBillingId() %></td>
                    <td><%= bh.getVehicleNo() %></td>
                    <td><%= bh.getPaidAmount() %></td>
                    <td><%= bh.getPaymentDate() %></td>
                </tr>
                <% } %>
            </tbody>
        </table>
    </div>
    <% } %>

</div>

<%@include file="../footer.html"%>
