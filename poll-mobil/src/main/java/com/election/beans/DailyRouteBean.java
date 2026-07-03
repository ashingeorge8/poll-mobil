package com.election.beans;

public class DailyRouteBean {
	private int dailyId;
	private int vehicleId;
	private String route;
	private Double startKilometer;
	private Double endKilometer;
	private Double actualKilometer;
	private String routeDate;
	private String vehicleNo;
	public String getVehicleNo() {
		return vehicleNo;
	}
	public void setVehicleNo(String vehicleNo) {
		this.vehicleNo = vehicleNo;
	}
	public int getDailyId() {
		return dailyId;
	}
	public void setDailyId(int dailyId) {
		this.dailyId = dailyId;
	}
	public int getVehicleId() {
		return vehicleId;
	}
	public void setVehicleId(int vehicleId) {
		this.vehicleId = vehicleId;
	}
	public String getRoute() {
		return route;
	}
	public void setRoute(String route) {
		this.route = route;
	}
	public Double getStartKilometer() {
		return startKilometer;
	}
	public void setStartKilometer(Double startKilometer) {
		this.startKilometer = startKilometer;
	}
	public Double getEndKilometer() {
		return endKilometer;
	}
	public void setEndKilometer(Double endKilometer) {
		this.endKilometer = endKilometer;
	}
	public Double getActualKilometer() {
		return actualKilometer;
	}
	public void setActualKilometer(Double actualKilometer) {
		this.actualKilometer = actualKilometer;
	}
	public String getRouteDate() {
		return routeDate;
	}
	public void setRouteDate(String routeDate) {
		this.routeDate = routeDate;
	}
	

}
