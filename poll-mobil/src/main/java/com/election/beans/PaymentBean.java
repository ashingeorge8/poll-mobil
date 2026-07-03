package com.election.beans;

public class PaymentBean {
	 private int billingId;
	    private int vehicleId;

	    private String vehicleNo;

	    private int totalKm;
	    private double kmRate;
	    private double kmAmount;

	    private double expenseAmount;
	    private double previousPayable;

	    private double totalPayable;

	    private double paidAmount;
	    private double remainingAmount;

	    private String paymentDate;

		public int getBillingId() {
			return billingId;
		}

		public void setBillingId(int billingId) {
			this.billingId = billingId;
		}

		public int getVehicleId() {
			return vehicleId;
		}

		public void setVehicleId(int vehicleId) {
			this.vehicleId = vehicleId;
		}

		public String getVehicleNo() {
			return vehicleNo;
		}

		public void setVehicleNo(String vehicleNo) {
			this.vehicleNo = vehicleNo;
		}

		public int getTotalKm() {
			return totalKm;
		}

		public void setTotalKm(int totalKm) {
			this.totalKm = totalKm;
		}

		public double getKmRate() {
			return kmRate;
		}

		public void setKmRate(double kmRate) {
			this.kmRate = kmRate;
		}

		public double getKmAmount() {
			return kmAmount;
		}

		public void setKmAmount(double kmAmount) {
			this.kmAmount = kmAmount;
		}

		public double getExpenseAmount() {
			return expenseAmount;
		}

		public void setExpenseAmount(double expenseAmount) {
			this.expenseAmount = expenseAmount;
		}

		public double getPreviousPayable() {
			return previousPayable;
		}

		public void setPreviousPayable(double previousPayable) {
			this.previousPayable = previousPayable;
		}

		public double getTotalPayable() {
			return totalPayable;
		}

		public void setTotalPayable(double totalPayable) {
			this.totalPayable = totalPayable;
		}

		public double getPaidAmount() {
			return paidAmount;
		}

		public void setPaidAmount(double paidAmount) {
			this.paidAmount = paidAmount;
		}

		public double getRemainingAmount() {
			return remainingAmount;
		}

		public void setRemainingAmount(double remainingAmount) {
			this.remainingAmount = remainingAmount;
		}

		public String getPaymentDate() {
			return paymentDate;
		}

		public void setPaymentDate(String paymentDate) {
			this.paymentDate = paymentDate;
		}
	
}
