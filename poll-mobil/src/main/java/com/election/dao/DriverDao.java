package com.election.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.election.beans.DriverBean;
import com.election.beans.VehicleBean;

public class DriverDao {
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
		public static boolean checkDriverDetails(DriverBean driverBean) throws SQLException {
			//static since to avoid creating object------to call class directly
					boolean checkFlag=false;
					try {
				
				con = getDbConnection();

				pst = con.prepareStatement("select * from driver_details where driver_name=? and driver_contact=? and aadhar_no=? ");
				pst.setString(1, driverBean.getName());
				pst.setString(2, driverBean.getContactNo());
				pst.setString(3, driverBean.getAadharNo());
				rs=pst.executeQuery();
				while(rs.next()){
					checkFlag = true;
				}		
			} catch (Exception e) {
				e.printStackTrace();
			}finally {
				con.close();
			}

			return checkFlag;
		}
		//-------------------------------------------------------------------------------------------------------------
		public static boolean insertDriver(DriverBean driverBean) throws SQLException {
			//static since to avoid creating object------to call class directly
			boolean checkFlag=false;
			try {

				con = getDbConnection();

				pst = con.prepareStatement("insert into driver_details(vehicle_id,driver_name,driver_contact,aadhar_no) values (?,?,?,?)");
											
				pst.setInt(1, driverBean.getVehicleId());
				pst.setString(2, driverBean.getName());
				pst.setString(3, driverBean.getContactNo());
				pst.setString(4, driverBean.getAadharNo());
				
				int affected=pst.executeUpdate();
				if(affected ==0) {
					checkFlag= true;
				}
			} catch (Exception e) {
				e.printStackTrace();
			}
			return checkFlag;		
		}
		//---------------------------------------------------------------------------------------------------------------------------------
		public static List<DriverBean> listDriver() throws SQLException {
			List<DriverBean> driver = new ArrayList<>();
			try {

				con = getDbConnection();
				pst = con.prepareStatement("select * from driver_details");
				rs = pst.executeQuery();
				while (rs.next()) {
					DriverBean driverBean = new DriverBean();
			
					driverBean.setDriverId(rs.getInt("driver_id"));
					driverBean.setName(rs.getString("driver_name"));
					driverBean.setContactNo(rs.getString("driver_contact"));
					driverBean.setAadharNo(rs.getString("aadhar_no")); 
					driverBean.setStatus(rs.getString("status"));
					 driver.add(driverBean);
				}
			} catch (Exception e) {
				e.printStackTrace();
			}
			return driver;
		}
		// -----------------------------------END--------------------------------------------------------------------------
		public static DriverBean fetchDriverById(DriverBean driverBean) throws SQLException {
			DriverBean driver = new DriverBean();

			con = getDbConnection();

			try {
				pst = con.prepareStatement("SELECT * FROM driver_details where driver_id=? ");

				pst.setInt(1, driverBean.getDriverId());
				rs = pst.executeQuery();
				while (rs.next()) {

					driver.setDriverId(rs.getInt("driver_id"));
					driver.setName(rs.getString("driver_name"));
					driver.setContactNo(rs.getString("driver_contact"));
					driver.setAadharNo(rs.getString("aadhar_no"));

				}
			} catch (SQLException e) {
				e.printStackTrace();
			}
			return driver;
		}
		//----------------------------------------------------------------------------------------
		public static boolean updateOwner(DriverBean driverBean) throws Exception {
			con = getDbConnection();
			flag = false;
			try {
				pst = con.prepareStatement("update driver_details set driver_name=?,driver_contact=?,aadhar_no=? where driver_id=?");
				pst.setString(1, driverBean.getName());
				pst.setString(2, driverBean.getContactNo());
				pst.setString(3, driverBean.getAadharNo());

				pst.setInt(4, driverBean.getDriverId());
				pst.executeUpdate();
				flag = true;
			} catch (SQLException sql) {
				sql.printStackTrace();
			}
			return flag;
		}
		//-----------------------------------------------------------------------------------------------
		public static boolean deleteDriver(DriverBean driverBean) throws Exception {
			con = getDbConnection();
			flag = false;
			try {

				pst = con.prepareStatement("delete from driver_details where vehicle_id =" + driverBean.getDriverId() + "");
				pst.executeUpdate();
				flag = true;
			} catch (SQLException sql) {
				sql.printStackTrace();
			}
			return flag;
		}
		//-----------------------------------------------------------------------------------------------
		public static List<DriverBean> getPendingDrivers() throws SQLException {
		    List<DriverBean> list = new ArrayList<>();

		    try {
		        con = getDbConnection();
		        pst = con.prepareStatement("SELECT * FROM driver_details WHERE status='PENDING'");
		        rs = pst.executeQuery();

		        while (rs.next()) {
		            DriverBean db = new DriverBean();

		            db.setDriverId(rs.getInt("driver_id"));
		            db.setName(rs.getString("driver_name"));
		            db.setContactNo(rs.getString("driver_contact"));
		            db.setAadharNo(rs.getString("aadhar_no"));
		            db.setVehicleId(rs.getInt("vehicle_id"));

		            list.add(db);
		        }
		    } catch (Exception e) {
		        e.printStackTrace();
		    }
		    return list;
		}
		//----------------------------------------------------------------------------------------------------------------
		public static boolean updateDriverStatus(int driverId, String status) throws SQLException {
		    boolean flag = false;
		    try {
		        con = getDbConnection();
		        pst = con.prepareStatement("UPDATE driver_details SET status=? WHERE driver_id=?");
		        pst.setString(1, status);
		        pst.setInt(2, driverId);
		        
		        int rows = pst.executeUpdate();
		        if(rows > 0) flag = true;

		    } catch (Exception e) {
		        e.printStackTrace();
		    }
		    return flag;
		}
		//-------------------------------------------------------------------------------------------------------------------
		public static List<DriverBean> getApprovedDriversByVehicle(int vehicleId) {
	        List<DriverBean> list = new ArrayList<>();
	        try {
	            Connection con = getDbConnection();
	            pst = con.prepareStatement(
	                "SELECT * FROM driver_details WHERE vehicle_id=? AND status='APPROVED'");
	            pst.setInt(1, vehicleId);
	            rs = pst.executeQuery();

	            while(rs.next()) {
	                DriverBean db = new DriverBean();
	                db.setDriverId(rs.getInt("driver_id"));
	                db.setVehicleId(vehicleId);
	                db.setName(rs.getString("driver_name"));
	                list.add(db);
	            }
	        } catch(Exception e) { e.printStackTrace(); }
	        return list;
	    }
		//----------------------------------------------------------------------------------------------------------
}
