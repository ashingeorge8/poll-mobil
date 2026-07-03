package com.election.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.election.beans.VehicleBean;

public class VehicleDao {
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
		
		public static List<VehicleBean> listVehicle() throws SQLException {
			List<VehicleBean> owner = new ArrayList<>();
			try {

				con = getDbConnection();
				pst = con.prepareStatement("select * from vehicle_details");
				rs = pst.executeQuery();
				while (rs.next()) {
					VehicleBean vehicleBean = new VehicleBean();
			
					 vehicleBean.setVehicleId(rs.getInt("owner_id"));
					 vehicleBean.setVehicleNo(rs.getString("vehicle_no"));
					 vehicleBean.setVehicleType(rs.getString("vehicle_type"));
					 vehicleBean.setVehicleModel(rs.getString("vehicle_model")); 
					
					owner.add(vehicleBean);
				}
			} catch (Exception e) {
				e.printStackTrace();
			}
			return owner;
		}
		// -----------------------------------END--------------------------------------------------------------------------
		public static boolean insertVehicle(VehicleBean vehicleBean) throws SQLException {
			//static since to avoid creating object------to call class directly
			boolean checkFlag=false;
			try {

				con = getDbConnection();

				pst = con.prepareStatement("insert into vehicle_details(owner_id,vehicle_no,vehicle_type,vehicle_model) values (?,?,?,?)");
											
				pst.setInt(1, vehicleBean.getOwnerId());
				pst.setString(2, vehicleBean.getVehicleNo());
				pst.setString(3, vehicleBean.getVehicleType());
				pst.setString(4, vehicleBean.getVehicleModel());
				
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
		public static boolean checkVehicleDetails(VehicleBean vehicleBean) throws SQLException {
			//static since to avoid creating object------to call class directly
					boolean checkFlag=false;
					try {
				
				con = getDbConnection();

				pst = con.prepareStatement("select * from vehicle_details where vehicle_no=? and vehicle_type=? and vehicle_model=? ");
				pst.setString(1, vehicleBean.getVehicleNo());
				pst.setString(2, vehicleBean.getVehicleType());
				pst.setString(3, vehicleBean.getVehicleModel());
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
		public static VehicleBean fetchVehicleById(VehicleBean vehicleBean) throws SQLException {
			VehicleBean vehicle = new VehicleBean();

			con = getDbConnection();

			try {
				pst = con.prepareStatement("SELECT * FROM vehicle_details where vehicle_id=? ");

				pst.setInt(1, vehicleBean.getVehicleId());
				rs = pst.executeQuery();
				while (rs.next()) {

					vehicle.setVehicleId(rs.getInt("vehicle_id"));
					vehicle.setVehicleNo(rs.getString("vehicle_no"));
					vehicle.setVehicleType(rs.getString("vehicle_type"));
					vehicle.setVehicleModel(rs.getString("vehicle_model"));

				}
			} catch (SQLException e) {
				e.printStackTrace();
			}
			return vehicle;
		}
		//----------------------------------------------------------------------------------------
		public static boolean updateOwner(VehicleBean vehicleBean) throws Exception {
			con = getDbConnection();
			flag = false;
			try {
				pst = con.prepareStatement("update vehicle_details set vehicle_no=?,vehicle_type=?,vehicle_model=?where vehicle_id=?");
				pst.setString(1, vehicleBean.getVehicleNo());
				pst.setString(2, vehicleBean.getVehicleType());
				pst.setString(3, vehicleBean.getVehicleModel());

				pst.setInt(4, vehicleBean.getVehicleId());
				pst.executeUpdate();
				flag = true;
			} catch (SQLException sql) {
				sql.printStackTrace();
			}
			return flag;
		}
		//-----------------------------------------------------------------------------------------------
		public static boolean deleteVehicle(VehicleBean vehicleBean) throws Exception {
			con = getDbConnection();
			flag = false;
			try {

				pst = con.prepareStatement("delete from vehicle_details where vehicle_id =" + vehicleBean.getVehicleId() + "");
				pst.executeUpdate();
				flag = true;
			} catch (SQLException sql) {
				sql.printStackTrace();
			}
			return flag;
		}
	//---------------------------------------------------------------------------------------------------------
		public static List<VehicleBean> getVehicle() throws SQLException {
			List<VehicleBean> vehicle = new ArrayList<>();
			try {

				con = getDbConnection();
				pst = con.prepareStatement("select vehicle_id,vehicle_no from vehicle_details");
				rs = pst.executeQuery();
				while (rs.next()) {
					VehicleBean vehicleBean = new VehicleBean();
					vehicleBean.setVehicleId(rs.getInt("vehicle_id"));
					vehicleBean.setVehicleNo(rs.getString("vehicle_no"));
					vehicle.add(vehicleBean);
				}
			} catch (Exception e) {
				e.printStackTrace();
			}
			return vehicle;
		}		
	//---------------------------------------------------------------------------------------------------------------------
		public static List<VehicleBean> getVehiclesByOwner(int ownerId) {
	        List<VehicleBean> list = new ArrayList<>();
	        try {
	        	con = getDbConnection();
	        	pst = con.prepareStatement(
	                    "SELECT * FROM vehicle_details WHERE owner_id=?");
	                pst.setInt(1, ownerId);
	                ResultSet rs = pst.executeQuery();

	                while(rs.next()) {
	                    VehicleBean vb = new VehicleBean();
	                    vb.setVehicleId(rs.getInt("vehicle_id"));
	                    vb.setOwnerId(ownerId);
	                    vb.setVehicleNo(rs.getString("vehicle_no"));
	                    list.add(vb);
	                }
	        }catch (Exception e) {
				e.printStackTrace();
			}
	        return list;
		}
		
}
