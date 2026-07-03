package com.election.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.election.beans.QuotationBean;
import com.election.beans.VehicleAllocationBean;
import com.election.beans.VehicleBean;

public class VehicleAllocationDao {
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
//-------------------------------------------------------------------------------------------	
	public static List<VehicleAllocationBean> getAllAllocation() {
        List<VehicleAllocationBean> list = new ArrayList<>();
        try {
            Connection con = getDbConnection();
             pst = con.prepareStatement(
                "SELECT * FROM vehicle_allocation");
             rs = pst.executeQuery();

            while(rs.next()) {
                VehicleAllocationBean vb = new VehicleAllocationBean();
                vb.setAllocationId(rs.getInt("allocation_id"));
                vb.setOwnerId(rs.getInt("owner_id"));
                vb.setVehicleId(rs.getInt("vehicle_id"));
                vb.setDriverId(rs.getInt("driver_id"));
                vb.setLocation(rs.getString("location"));
                vb.setAssignedOfficer(rs.getString("assigned_officer"));
                list.add(vb);
            }
        } catch(Exception e){ e.printStackTrace(); }
        return list;
    }
	//-----------------------------------------------------------------------------------------------------
	public static boolean checkIfAllocated(VehicleAllocationBean vehicleAllocationBean) throws SQLException {
		boolean exists = false;
		try {
		    con = getDbConnection();
		    pst = con.prepareStatement(
		        "SELECT * FROM vehicle_allocation WHERE vehicle_id=? AND driver_id=? AND location=?"
		    );
		    pst.setInt(1, vehicleAllocationBean.getVehicleId());
		    pst.setInt(2, vehicleAllocationBean.getDriverId());
		    pst.setString(3, vehicleAllocationBean.getLocation());

		    rs = pst.executeQuery();
		    if (rs.next()) {
		        exists = true;
		    }
		} catch (Exception e) {
		    e.printStackTrace();
		} finally {
		    if (con != null) con.close();
		}

		return exists;
	}
	//--------------------------------------------------------------------------------------------------------------
	public static boolean insertAllocation(VehicleAllocationBean vab) throws SQLException {
		boolean flag = false;
		try {
		    con = getDbConnection();
		    pst = con.prepareStatement(
		        "INSERT INTO vehicle_allocation(owner_id, vehicle_id, driver_id, location, assigned_officer) VALUES (?,?,?,?,?)"
		    );

		    pst.setInt(1, vab.getOwnerId());
		    pst.setInt(2, vab.getVehicleId());
		    pst.setInt(3, vab.getDriverId());
		    pst.setString(4, vab.getLocation());
		    pst.setString(5, vab.getAssignedOfficer());

		    int affected = pst.executeUpdate();
		    if (affected > 0) flag = true;

		} catch (Exception e) {
		    e.printStackTrace();
		} 

		return flag;
	}
	//--------------------------------------------------------------------------------------------------------------

	public static VehicleAllocationBean fetchAllocationById(VehicleAllocationBean vehicleAllocationBean) throws SQLException {
		VehicleAllocationBean va = new VehicleAllocationBean();

		con = getDbConnection();

		try {
			pst = con.prepareStatement("SELECT * FROM vehicle_allocation where allocation_id=? ");

			pst.setInt(1, vehicleAllocationBean.getAllocationId());
			rs = pst.executeQuery();
			while (rs.next()) {
				va.setAllocationId(rs.getInt("allocation_id"));
				va.setVehicleId(rs.getInt("vehicle_id"));
				va.setOwnerId(rs.getInt("owner_id"));
				va.setDriverId(rs.getInt("driver_id"));
				va.setLocation(rs.getString("location"));
				va.setLocation(rs.getString("assigned_officer"));

			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return va;
	}
	//--------------------------------------------------------------------------------------------------------------
	public static boolean updateAllocation(VehicleAllocationBean vb) {
	    boolean flag = false;

	    try {
	        Connection con = getDbConnection();
	         pst = con.prepareStatement("UPDATE vehicle_allocation SET location=?, assigned_officer=? WHERE allocation_id=?");

	        pst.setString(1, vb.getLocation());
	        pst.setString(2, vb.getAssignedOfficer());
	        pst.setInt(3, vb.getAllocationId());

	        int rows = pst.executeUpdate();
	        if (rows > 0) {
	            flag = true;
	        }

	        con.close();
	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return flag;
	}
	//---------------------------------------------------------------------------------------------------------------
	public static boolean deleteAllocation(VehicleAllocationBean vb) throws Exception {
		con = getDbConnection();
		flag = false;
		try {

			pst = con.prepareStatement("DELETE FROM vehicle_allocation WHERE allocation_id = ?");
			pst.setInt(1, vb.getAllocationId());
			pst.executeUpdate();
			flag = true;
		} catch (SQLException sql) {
			sql.printStackTrace();
		}
		return flag;
	}
	//------------------------------------------------------------------------------------------------------------------
	public static List<VehicleAllocationBean> getAllocatedVehiclesByOwner(int ownerId) throws SQLException {
	    List<VehicleAllocationBean> list = new ArrayList<>();

	    try {
	        con = getDbConnection();

	        String sql = "SELECT va.allocation_id, v.vehicle_id, v.vehicle_no "
	                   + "FROM vehicle_allocation va "
	                   + "JOIN vehicle_details v ON v.vehicle_id = va.vehicle_id "
	                   + "JOIN driver_details d ON d.driver_id = va.driver_id "
	                   + "WHERE va.owner_id = ? AND d.status = 'APPROVED'";

	        pst = con.prepareStatement(sql);
	        pst.setInt(1, ownerId);
	        rs = pst.executeQuery();

	        while (rs.next()) {
	        	VehicleAllocationBean vab = new VehicleAllocationBean();

	        	vab.setVehicleId(rs.getInt("vehicle_id"));
	        	vab.setVehicleNo(rs.getString("vehicle_no"));
	        	vab.setAllocationId(rs.getInt("allocation_id"));  

	            list.add(vab);
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return list;
	}
}
