<%@include file="AdminHeader.jsp"%>
<%@ page import="java.util.List" %>
<%@ page import="com.election.dao.VehicleDao" %>
<%@ page import="com.election.beans.VehicleBean" %>
<%@ page import="com.election.dao.PaymnetDao" %>
<%@ page import="com.election.beans.PaymentBean" %>

<%
    String v = request.getParameter("v");
    String caption = "";

    if (v != null) {
        if (v.equals("1")) caption = "Payment Saved Successfully!";
        else if (v.equals("2")) caption = "Error! Please Try Again!";
    }

    List<VehicleBean> listVehicle = VehicleDao.getVehicle();

    String vehicleIdParam = request.getParameter("VehicleId");
    PaymentBean bill = null;

    if (vehicleIdParam != null && !vehicleIdParam.equals("")) {
        int vid = Integer.parseInt(vehicleIdParam);
        bill = PaymnetDao.calculateBilling(vid);  // main calculation DAO
    }
%>

<script>
function valForm() {
    if (document.billing.VehicleId.value == "") {
        alert("Please Select Vehicle!");
        return false;
    }
    if (document.billing.PaidAmount.value == "") {
        alert("Enter Paid Amount!");
        return false;
    }
    if (document.billing.PaymentDate.value == "") {
        alert("Select Payment Date!");
        return false;
    }
    return true;
}
</script>

<br><br><br>

<div class="container">

    <h2>Billing Calculation</h2>

    <div class="section-box">

        <form name="billing" method="get" action="AdminBilling.jsp">
            <label>Select Vehicle</label>
            <select name="VehicleId" onchange="this.form.submit()">
                <option value="">-- Select Vehicle --</option>
                <% for (VehicleBean vb : listVehicle) { %>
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

    <div class="alert-msg"><%= caption %></div>


    <% if (bill != null) { %>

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

        <br><br>

        <!-- PAYMENT FORM -->
        <form name="billing" method="post" action="AdminBillingProcess.jsp">

            <input type="hidden" name="VehicleId" value="<%= bill.getVehicleId() %>">
            <input type="hidden" name="TotalPayable" value="<%= bill.getTotalPayable() %>">

            <label>Enter Amount to Pay</label>
            <input type="number" name="PaidAmount"><br><br>

            <label>Select Payment Date</label>
            <input type="date" name="PaymentDate"><br><br>

            <input type="submit" value="SAVE PAYMENT" onclick="return valForm()">

        </form>

    </div>

    <% } %>


    <!-- BILL HISTORY LIST -->
    <h2>Payment History</h2>

    <div class="section-box">
        <table class="styled-table">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Vehicle No</th>
                    <th>Paid</th>
                    <th>Date</th>
                </tr>
            </thead>

            <tbody>
                <% 
                    if (bill != null) {
                        List<PaymentBean> history = PaymnetDao.getBillingHistory(bill.getVehicleId());
                        for (PaymentBean bh : history) {
                %>
                <tr>
                    <td><%= bh.getBillingId() %></td>
                    <td><%= bh.getVehicleNo() %></td>
                    <td><%= bh.getPaidAmount() %></td>
                    <td><%= bh.getPaymentDate() %></td>
                </tr>
                <% 
                        } 
                    } 
                %>
            </tbody>
        </table>
    </div>

</div>

<%@include file="../footer.html"%>