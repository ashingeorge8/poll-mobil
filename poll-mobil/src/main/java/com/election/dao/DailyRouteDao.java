package com.election.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.election.beans.DailyRouteBean;

public class DailyRouteDao {
	static Connection con = null;  
	static PreparedStatement pst = null;
	static ResultSet rs = null;
	static boolean flag = false;
	
	//-------------------------------------------------------------------------------------------	
		public static Connection getDbConnection() throws SQLException {
			Connection conn=null;
			try {
				DBDAO.connect();
				conn=DBDAO.getDbCon();
			}catch(ClassNotFoundException ex) { //this exception is for libraries(external jar)
				ex.printStackTrace();
			} catch(SQLException e) {
				e.printStackTrace();
			}
			return conn;
		}
	//----------------------------------------------------------------------------------------------------------------	
		public static List<DailyRouteBean> getAllDailyRoute() throws SQLException {
		    List<DailyRouteBean> dailyRouteList = new ArrayList<>();

		    try {
		        con = getDbConnection();
		        pst = con.prepareStatement("SELECT d.*,v.vehicle_no FROM daily_route d join vehicle_details v on v.vehicle_id=d.vehicle_id");
		        rs = pst.executeQuery();

		        while (rs.next()) {
		        	DailyRouteBean dr = new DailyRouteBean();

		            dr.setDailyId(rs.getInt("daily_id"));
		            dr.setVehicleId(rs.getInt("vehicle_id"));
		            dr.setActualKilometer(rs.getDouble("actual_kilometer"));
		            dr.setRouteDate(rs.getString("route_date"));
		            dr.setStartKilometer(rs.getDouble("start_kilometer"));
		            dr.setEndKilometer(rs.getDouble("end_kilometer"));
		            dr.setVehicleNo(rs.getString("vehicle_no"));
		            dr.setRoute(rs.getString("route"));

		            dailyRouteList.add(dr);
		        }
		    } catch (Exception e) {
		        e.printStackTrace();
		    }

		    return dailyRouteList;
		}
		//-----------------------------------------------------------------------------------------------------
		public static boolean insertDailyRoute(DailyRouteBean bean) {
	        boolean inserted = false;

	        try {
	            Connection con=getDbConnection();
	            String sql = "INSERT INTO daily_route(vehicle_id, start_kilometer, end_kilometer, actual_kilometer, route_date, route) "
	                       + "VALUES(?, ?, ?, ?, ?, ?)";
	            pst = con.prepareStatement(sql);

	            pst.setInt(1, bean.getVehicleId());
	            pst.setDouble(2, bean.getStartKilometer());
	            pst.setDouble(3, bean.getEndKilometer());
	            pst.setDouble(4, bean.getActualKilometer());
	            pst.setString(5, bean.getRouteDate());
	            pst.setString(6, bean.getRoute());

	            int rows = pst.executeUpdate();

	            if (rows > 0) {
	                inserted = true;
	            }

	            con.close();
	        } catch (Exception e) {
	            e.printStackTrace();
	        }

	        return inserted;
	    }
		//------------------------------------------------------------------------------------------------------
		public static boolean checkDailyrouteDetails(DailyRouteBean dailyRouteBean) throws SQLException {
		    boolean checkFlag = false;

		    try {
		        con = getDbConnection();

		        pst = con.prepareStatement(
		            "SELECT * FROM daily_route WHERE vehicle_id=? AND route_date=?"
		        );

		        pst.setInt(1, dailyRouteBean.getVehicleId());
		        pst.setString(2, dailyRouteBean.getRouteDate());

		        rs = pst.executeQuery();

		        while (rs.next()) {
		            checkFlag = true;   // record already exists
		        }

		    } catch (Exception e) {
		        e.printStackTrace();
		    } finally {
		        con.close();
		    }

		    return checkFlag;
		}
		//------------------------------------------------------------------------------------------------------
		public static DailyRouteBean fetchDailyRouteById(DailyRouteBean bean) throws SQLException {
		    DailyRouteBean dr = null;
		    try {
		        con = getDbConnection();
		        pst = con.prepareStatement("SELECT * FROM daily_route WHERE daily_id=?");
		        pst.setInt(1, bean.getDailyId());
		        rs = pst.executeQuery();

		        if (rs.next()) {
		            dr = new DailyRouteBean();
		            dr.setDailyId(rs.getInt("daily_id"));
		            dr.setVehicleId(rs.getInt("vehicle_id"));
		            dr.setStartKilometer(rs.getDouble("start_kilometer"));
		            dr.setEndKilometer(rs.getDouble("end_kilometer"));
		            dr.setActualKilometer(rs.getDouble("actual_kilometer"));
		            dr.setRouteDate(rs.getString("route_date"));
		            dr.setRoute(rs.getString("route"));
		        }

		    } catch (Exception e) {
		        e.printStackTrace();
		    } finally {
		        con.close();
		    }
		    return dr;
		}
		//--------------------------------------------------------------------------------------------------------------
		public static boolean updateDailyRoute(DailyRouteBean dailyRouteBean) throws SQLException {
		    boolean flag = false;
		    Connection con = null;
		    PreparedStatement pst = null;

		    try {
		        con = getDbConnection();

		        pst = con.prepareStatement(
		            "UPDATE daily_route SET vehicle_id=?, start_kilometer=?, end_kilometer=?, actual_kilometer=?, route_date=?, route=? WHERE daily_id=?"
		        );

		        pst.setInt(1, dailyRouteBean.getVehicleId());
		        pst.setDouble(2, dailyRouteBean.getStartKilometer());
		        pst.setDouble(3, dailyRouteBean.getEndKilometer());
		        pst.setDouble(4, dailyRouteBean.getActualKilometer());
		        pst.setString(5, dailyRouteBean.getRouteDate());
		        pst.setString(6, dailyRouteBean.getRoute());
		        pst.setInt(7, dailyRouteBean.getDailyId());

		        int row = pst.executeUpdate();
		        if (row > 0) {
		            flag = true;
		        }

		    } catch (Exception e) {
		        e.printStackTrace();
		    } finally {
		        if (con != null) con.close();
		    }

		    return flag;
		}
		
		public static boolean deleteDailyRoute(DailyRouteBean dailyRouteBean) throws SQLException {
		    boolean flag = false;
		    Connection con = null;
		    PreparedStatement pst = null;

		    try {
		        con = getDbConnection();

		        pst = con.prepareStatement("DELETE FROM daily_route WHERE daily_id=?");
		        pst.setInt(1, dailyRouteBean.getDailyId());

		        int row = pst.executeUpdate();
		        if (row > 0) {
		            flag = true;
		        }

		    } catch (Exception e) {
		        e.printStackTrace();
		    } 
		    return flag;
		}
}
