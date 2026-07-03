<%@ page import="com.election.dao.PaymnetDao" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.util.Date" %>
<%
    try {
        // Get parameters from form
        int vehicleId = Integer.parseInt(request.getParameter("VehicleId"));
        double totalPayable = Double.parseDouble(request.getParameter("TotalPayable"));
        double paidAmount = Double.parseDouble(request.getParameter("PaidAmount"));
        String paymentDate = request.getParameter("PaymentDate");

        // Calculate remaining
        double remaining = totalPayable - paidAmount;

        // Save payment using DAO
        boolean success = PaymnetDao.savePayment(vehicleId, paidAmount, remaining, paymentDate);

        if(success){
            // Redirect to billing page with success message
            response.sendRedirect("AdminBilling.jsp?v=1");
        } else {
            response.sendRedirect("AdminBilling.jsp?v=2");
        }

    } catch(Exception e){
        e.printStackTrace();
        response.sendRedirect("AdminBilling.jsp?v=2");
    }
%>