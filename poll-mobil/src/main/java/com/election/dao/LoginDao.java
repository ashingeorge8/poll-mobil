package com.election.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.election.beans.LoginBean;

public class LoginDao {
	static Connection con=null;
	static PreparedStatement pst=null;
	static ResultSet rs=null;
	
	//-------------------------------START--------------------connection-----------------------	
	
		public static Connection getConnection() throws SQLException {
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
		//---------------------------------END-----------------------------------------	
		//---------------------------------START--------------------------------------------
			
			/*
			 * @author: ashin
			 * @date: 19-11-2025
			 * @version: 1.0
			 * @purpose:
			 * @see
			 * @return
			 */
			 
			public static LoginBean checkLogin(LoginBean loginBean) throws SQLException  {
				con=getConnection();
				LoginBean loginBeans =new LoginBean();
				try {
					pst=con.prepareStatement("select username,role "
							+ "from login where username=? and password=?");
					pst.setString(1, loginBean.getUsername());
					pst.setString(2, loginBean.getPassword());
					rs=pst.executeQuery();
										
					while(rs.next()) {
						loginBeans.setUsername(rs.getString(1));
						loginBeans.setRole(rs.getString(2));
						
					}
		
				} catch(SQLException sql) {
					sql.printStackTrace();
				}
				return loginBeans;
			}
		//---------------------------------END---------------------checkLogic---------------------------
			public static int insertLogin(LoginBean loginBean) throws SQLException {
				//static since to avoid creating object------to call class directly
				int generatedId = 0;
				try {

					con = getConnection();

					pst = con.prepareStatement("insert into login(username,password,role) values (?,?,?)",
												PreparedStatement.RETURN_GENERATED_KEYS);
					pst.setString(1, loginBean.getUsername());
					pst.setString(2, loginBean.getPassword());
					pst.setString(3, loginBean.getRole());
					
					int affected=pst.executeUpdate();
					if(affected ==0) {
						return 0;
					}
					rs=pst.getGeneratedKeys();
					if(rs.next()) {
						generatedId=rs.getInt(1);
					}
				} catch (Exception e) {
					e.printStackTrace();
				}
				return generatedId;

				
			}
}
