package com.election.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.election.beans.kmRateBean;

public class kmRateDao {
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
		public static List<kmRateBean> getAllRates() {
	        List<kmRateBean> list = new ArrayList<>();

	        try {
	            con = getDbConnection();
	            pst = con.prepareStatement(
	                "SELECT * FROM km_rate_master ORDER BY km_year DESC"
	            );
	            rs = pst.executeQuery();

	            while (rs.next()) {
	                kmRateBean kr = new kmRateBean();
	                kr.setRateId(rs.getInt("rate_id"));
	                kr.setYear(rs.getInt("km_year"));
	                kr.setKmRate(rs.getDouble("rate_per_km"));
	                list.add(kr);
	            }

	        } catch (Exception e) {
	            e.printStackTrace();
	        }

	        return list;
	    }
		//--------------------------------------------------------------------------------------------------
		public static boolean checkYearExists(int year) {
	        boolean flag = false;

	        try {
	            con = getDbConnection();
	            pst = con.prepareStatement(
	                "SELECT * FROM km_rate_master WHERE km_year=?"
	            );
	            pst.setInt(1, year);
	            rs = pst.executeQuery();

	            if (rs.next())
	                flag = true;

	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	        return flag;
	    }
		//-----------------------------------------------------------------------------------------------------
		public static boolean insertRate(kmRateBean kr) {
	        boolean flag = false;

	        try {
	            con =getDbConnection();
	            pst = con.prepareStatement(
	                "INSERT INTO km_rate_master(km_year, rate_per_km) VALUES (?, ?)"
	            );
	            pst.setInt(1, kr.getYear());
	            pst.setDouble(2, kr.getKmRate());

	            if (pst.executeUpdate() > 0)
	                flag = true;

	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	        return flag;
	    }

	}

