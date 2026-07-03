package com.election.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.election.beans.DriverBean;
import com.election.beans.QuotationBean;

public class QuotaionDao {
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
		public static List<QuotationBean> getAllQuotations() throws SQLException {
		    List<QuotationBean> quotationList = new ArrayList<>();

		    try {
		        con = getDbConnection();
		        pst = con.prepareStatement("SELECT q.*,v.vehicle_no FROM quotation_details q join vehicle_details v on v.vehicle_id=q.vehicle_id");
		        rs = pst.executeQuery();

		        while (rs.next()) {
		            QuotationBean qb = new QuotationBean();

		            qb.setQuotationId(rs.getInt("quotation_id"));
		            qb.setVehicleId(rs.getInt("vehicle_id"));
		            qb.setStartDate(rs.getString("start_date"));
		            qb.setEndDate(rs.getString("end_date"));

		            qb.setVehicleNo(rs.getString("vehicle_no"));

		            quotationList.add(qb);
		        }
		    } catch (Exception e) {
		        e.printStackTrace();
		    }

		    return quotationList;
		}
		//-----------------------------------------------------------------------------------------------------
		public static boolean checkQuotationDetails(QuotationBean quotationBean) throws SQLException {
			//static since to avoid creating object------to call class directly
					boolean checkFlag=false;
					try {
				
				con = getDbConnection();

				pst = con.prepareStatement("select * from quotation_details where vehicle_id=? and start_date=? and end_date=? ");
				pst.setInt(1, quotationBean.getVehicleId());
				pst.setString(2, quotationBean.getStartDate());
				pst.setString(3, quotationBean.getEndDate());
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
		public static boolean insertQuotation(QuotationBean quotationBean) throws SQLException {
			//static since to avoid creating object------to call class directly
			boolean checkFlag=false;
			try {

				con = getDbConnection();

				pst = con.prepareStatement("insert into quotation_details(vehicle_id,start_date,end_date) values (?,?,?)");
											
				pst.setInt(1, quotationBean.getVehicleId());
				pst.setString(2, quotationBean.getStartDate());
				pst.setString(3, quotationBean.getEndDate());
				
				int affected=pst.executeUpdate();
				if(affected >0) {
					checkFlag= true;
				}
			} catch (Exception e) {
				e.printStackTrace();
			}
			return checkFlag;		
		}
		//---------------------------------------------------------------------------------------------------------------------------------
		public static QuotationBean fetchQuotaionById(QuotationBean quotationBean) throws SQLException {
			QuotationBean quotation = new QuotationBean();

			con = getDbConnection();

			try {
				pst = con.prepareStatement("SELECT * FROM quotation_details where quotation_id=? ");

				pst.setInt(1, quotationBean.getQuotationId());
				rs = pst.executeQuery();
				while (rs.next()) {
					quotation.setQuotationId(rs.getInt("quotation_id"));
					quotation.setVehicleId(rs.getInt("vehicle_id"));
					quotation.setStartDate(rs.getString("start_date"));
					quotation.setEndDate(rs.getString("end_date"));

				}
			} catch (SQLException e) {
				e.printStackTrace();
			}
			return quotation;
		}

		//----------------------------------------------------------------------------------
		public static boolean updateQuotation(QuotationBean quotationBean) throws Exception {
			con = getDbConnection();
			flag = false;
			try {
				pst = con.prepareStatement("update quotation_details set start_date=?,end_date=? where quotation_id=?");
				pst.setString(1, quotationBean.getStartDate());
				pst.setString(2, quotationBean.getEndDate());
				pst.setInt(3, quotationBean.getQuotationId());
				pst.executeUpdate();
				flag = true;
			} catch (SQLException sql) {
				sql.printStackTrace();
			}
			return flag;
		}
		//----------------------------------------------------------------------------------
		public static boolean deleteQuotation(QuotationBean quotationBean) throws Exception {
			con = getDbConnection();
			flag = false;
			try {

				pst = con.prepareStatement("DELETE FROM quotation_details WHERE quotation_id = ?");
pst.setInt(1, quotationBean.getQuotationId());
				pst.executeUpdate();
				flag = true;
			} catch (SQLException sql) {
				sql.printStackTrace();
			}
			return flag;
		}
}
