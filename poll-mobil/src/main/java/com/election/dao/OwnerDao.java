package com.election.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.election.beans.OwnerBean;

public class OwnerDao {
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
	public static boolean checkOwnerDetails(OwnerBean ownerBean) throws SQLException {
		//static since to avoid creating object------to call class directly
				boolean checkFlag=false;
		try {
			
			con = getDbConnection();

			pst = con.prepareStatement("select * from owners where name=? and contact_no=? and address=? and aadhar_no=?");
			pst.setString(1, ownerBean.getName());
			pst.setString(2, ownerBean.getContactNo());
			pst.setString(3, ownerBean.getAddress());
			pst.setString(4, ownerBean.getAadharNo());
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
	
	//--------------------------------------------------------------------------------------------------------------------
	public static boolean insertOwnerDetails(OwnerBean ownerBean) throws SQLException {
		//static since to avoid creating object------to call class directly
		try {

			con = getDbConnection();

			pst = con.prepareStatement("insert into owners(name,contact_no,address,aadhar_no,login_id) values (?,?,?,?,?)");
			pst.setString(1, ownerBean.getName());
			pst.setString(2, ownerBean.getContactNo());
			pst.setString(3, ownerBean.getAddress());
			pst.setString(4, ownerBean.getAadharNo());
			pst.setInt(5, ownerBean.getLoginId());
			pst.executeUpdate();
			flag = true;
			
		} catch (Exception e) {
			e.printStackTrace();
		}finally {
			con.close();
		}

		return flag;
	}
	public static List<OwnerBean> listOwners() throws SQLException {
		List<OwnerBean> owner = new ArrayList<>();
		try {

			con = getDbConnection();
			pst = con.prepareStatement("select * from owners");
			rs = pst.executeQuery();
			while (rs.next()) {
				OwnerBean ownerBean = new OwnerBean();
				ownerBean.setOwnerId(rs.getInt("owner_id"));
				ownerBean.setName(rs.getString("name"));
				ownerBean.setContactNo(rs.getString("contact_no"));
				ownerBean.setAddress(rs.getString("address"));
				ownerBean.setAadharNo(rs.getString("aadhar_no"));
				
				owner.add(ownerBean);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return owner;
	}
	// -----------------------------------END--------------------------------------------------------------------------
	public static OwnerBean fetchOwnerById(OwnerBean ownerBean) throws SQLException {
		OwnerBean owner = new OwnerBean();

		con = getDbConnection();

		try {
			pst = con.prepareStatement("SELECT * FROM owners where owner_id=? ");

			pst.setInt(1, ownerBean.getOwnerId());
			rs = pst.executeQuery();
			while (rs.next()) {

				owner.setOwnerId(rs.getInt("owner_id"));
				owner.setName(rs.getString("name"));
				owner.setContactNo(rs.getString("contact_no"));
				owner.setAddress(rs.getString("address"));
				owner.setAadharNo(rs.getString("aadhar_no"));

			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return owner;
	}
	//-----------------------------------------------------------------------------------------------------------------------
	public static boolean updateOwner(OwnerBean ownerBean) throws Exception {
		con = getDbConnection();
		flag = false;
		try {
			pst = con.prepareStatement("update owners set name=?,contact_no=?,address=?,aadhar_no=? where owner_id=?");
			pst.setString(1, ownerBean.getName());
			pst.setString(2, ownerBean.getContactNo());
			pst.setString(3, ownerBean.getAddress());
			pst.setString(4, ownerBean.getAadharNo());
			pst.setInt(5, ownerBean.getOwnerId());
			pst.executeUpdate();
			flag = true;
		} catch (SQLException sql) {
			sql.printStackTrace();
		}
		return flag;
	}
	//---------------------------------------------------------------------------------------------------------------
	public static boolean deleteOwner(OwnerBean ownerBean) throws Exception {
		con = getDbConnection();
		flag = false;
		try {

			pst = con.prepareStatement("delete from owners where owner_id =?");
			pst.setInt(1, ownerBean.getOwnerId());
			pst.executeUpdate();
			flag = true;
		} catch (SQLException sql) {
			sql.printStackTrace();
		}
		return flag;
	}
	//-----------------------------------------------------------------------------------------------------------------
	public static List<OwnerBean> getOwners() throws SQLException {
		List<OwnerBean> owner = new ArrayList<>();
		try {

			con = getDbConnection();
			pst = con.prepareStatement("select owner_id,name from owners");
			rs = pst.executeQuery();
			while (rs.next()) {
				OwnerBean ownerBean = new OwnerBean();
				ownerBean.setOwnerId(rs.getInt("owner_id"));
				ownerBean.setName(rs.getString("name"));
				owner.add(ownerBean);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return owner;
	}	
	//-------------------------------------------------------------------------------------------------------
	public static OwnerBean getOwnerByUsername(String username) {
	    OwnerBean bean = null;
	    try {
	        Connection con = getDbConnection();
	        PreparedStatement pst = con.prepareStatement(
	            "SELECT * FROM owners WHERE name=?");
	        pst.setString(1, username);

	        ResultSet rs = pst.executeQuery();
	        if(rs.next()){
	            bean = new OwnerBean();
	            bean.setOwnerId(rs.getInt("owner_id"));
	            bean.setName(rs.getString("name"));
	        }
	    } catch(Exception e){
	        e.printStackTrace();
	    }
	    return bean;
	}
}
