package com.election.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.election.beans.ExpenseBean;

public class ExpenseDao {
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
			public static List<ExpenseBean> getExpensesByOwner(int ownerId) {
		        List<ExpenseBean> list = new ArrayList<>();
		        try {
		            con = getDbConnection();
		            String sql =
		                "SELECT e.*, va.vehicle_id, v.vehicle_no " +
		                "FROM expense e " +
		                "JOIN vehicle_allocation va ON e.allocation_id = va.allocation_id " +
		                "JOIN vehicle_details v ON va.vehicle_id = v.vehicle_id " +
		                "WHERE va.owner_id = ? " +
		                "ORDER BY e.expense_date DESC";
		            pst = con.prepareStatement(sql);
		            pst.setInt(1, ownerId);
		            rs = pst.executeQuery();
		            while (rs.next()) {
		                ExpenseBean eb = new ExpenseBean();
		                eb.setExpenseId(rs.getInt("expense_id"));
		                eb.setAllocationId(rs.getInt("allocation_id"));
		                eb.setExpenseDate(rs.getString("expense_date"));
		                eb.setCategory(rs.getString("category"));
		                eb.setAmount(rs.getDouble("amount"));
		                eb.setStatus(rs.getString("status"));
		                eb.setVehicleNo(rs.getString("vehicle_no"));
		                list.add(eb);
		            }
		        } catch (Exception e) { e.printStackTrace();
		        } finally {
		            try { if (con != null) con.close(); } catch(Exception ex){}
		        }
		        return list;
		    }
			//----------------------------------------------------------------------------------------------------
			public static boolean checkIfExpenseExists(int allocationId, String expenseDate) {
		        boolean exists = false;
		        try {
		            con = getDbConnection();
		            pst = con.prepareStatement("SELECT 1 FROM expense WHERE allocation_id=? AND expense_date=?");
		            pst.setInt(1, allocationId);
		            pst.setString(2, expenseDate);
		            rs = pst.executeQuery();
		            if (rs.next()) exists = true;
		        } catch (Exception e) { e.printStackTrace();
		        } finally {
		            try { if (con != null) con.close(); } catch(Exception ex){}
		        }
		        return exists;
			}
			
			//-----------------------------------------------------------------------------
			public static boolean insertExpense(com.election.beans.ExpenseBean eb) {
		        boolean flag = false;
		        try {
		            con = getDbConnection();
		            pst = con.prepareStatement(
		                "INSERT INTO expense(allocation_id, expense_date, category, amount, status) VALUES (?,?,?,?,?)"
		            );
		            pst.setInt(1, eb.getAllocationId());
		            pst.setString(2, eb.getExpenseDate());
		            pst.setString(3, eb.getCategory());
		            pst.setDouble(4, eb.getAmount());
		            pst.setString(5, eb.getStatus() == null ? "PENDING" : eb.getStatus());
		            int rows = pst.executeUpdate();
		            if (rows > 0) flag = true;
		        } catch (Exception e) { e.printStackTrace();
		        } finally {
		            try { if (con != null) con.close(); } catch(Exception ex){}
		        }
		        return flag;
		    }
			//-------------------------------------------------------------------------------------------------------------
			public static ExpenseBean fetchExpenseById(int expenseId) {
		        ExpenseBean eb = null;
		        try {
		            con = getDbConnection();
		            String sql =
		                "SELECT e.*, va.vehicle_id, v.vehicle_no, va.owner_id " +
		                "FROM expense e " +
		                "JOIN vehicle_allocation va ON e.allocation_id = va.allocation_id " +
		                "JOIN vehicle_details v ON va.vehicle_id = v.vehicle_id " +
		                "WHERE e.expense_id = ?";
		            pst = con.prepareStatement(sql);
		            pst.setInt(1, expenseId);
		            rs = pst.executeQuery();
		            if (rs.next()) {
		                eb = new ExpenseBean();
		                eb.setExpenseId(rs.getInt("expense_id"));
		                eb.setAllocationId(rs.getInt("allocation_id"));
		                eb.setExpenseDate(rs.getString("expense_date"));
		                eb.setCategory(rs.getString("category"));
		                eb.setAmount(rs.getDouble("amount"));
		                eb.setStatus(rs.getString("status"));
		                eb.setVehicleNo(rs.getString("vehicle_no"));
		            }
		        } catch (Exception e) { e.printStackTrace();
		        } finally {
		            try { if (con != null) con.close(); } catch(Exception ex){}
		        }
		        return eb;
		    }
//------------------------------------------------------------------------------------------------
			 public static boolean updateExpense(ExpenseBean eb) {
			        boolean flag = false;
			        try {
			            con = getDbConnection();
			            pst = con.prepareStatement(
			                "UPDATE expense SET expense_date=?, category=?, amount=? WHERE expense_id=?"
			            );
			            pst.setString(1, eb.getExpenseDate());
			            pst.setString(2, eb.getCategory());
			            pst.setDouble(3, eb.getAmount());
			            pst.setInt(4, eb.getExpenseId());
			            int rows = pst.executeUpdate();
			            if (rows > 0) flag = true;
			        } catch (Exception e) { e.printStackTrace();
			        } finally {
			            try { if (con != null) con.close(); } catch(Exception ex){}
			        }
			        return flag;
			    }
//----------------------------------------------------------------------------------------------------------------------------------------
			    // Delete
			    public static boolean deleteExpense(int expenseId) {
			        boolean flag = false;
			        try {
			            con = getDbConnection();
			            pst = con.prepareStatement("DELETE FROM expense WHERE expense_id=?");
			            pst.setInt(1, expenseId);
			            int rows = pst.executeUpdate();
			            if (rows > 0) flag = true;
			        } catch (Exception e) { e.printStackTrace();
			        } finally {
			            try { if (con != null) con.close(); } catch(Exception ex){}
			        }
			        return flag;
			    }
			    //----------------------------------------------------------------------------
			    public static List<ExpenseBean> getPendingExpenses() {
			        List<ExpenseBean> list = new ArrayList<>();
			        try {
			            con = getDbConnection();
			             pst = con.prepareStatement(
			               "SELECT * FROM expense WHERE status = 'PENDING'"
			            );

			             rs = pst.executeQuery();
			            while(rs.next()) {
			                ExpenseBean eb = new ExpenseBean();
			                eb.setExpenseId(rs.getInt("expense_id"));
			                eb.setAllocationId(rs.getInt("allocation_id"));
			                eb.setCategory(rs.getString("category"));
			                eb.setAmount(rs.getDouble("amount"));
			                eb.setExpenseDate(rs.getString("expense_date"));
			                eb.setStatus(rs.getString("status"));
			                list.add(eb);
			            }
			        } catch(Exception e) {
			            e.printStackTrace();
			        }
			        return list;
			    }
			 //----------------------------------------------------------------------------------------
			    public static boolean updateExpenseStatus(int expenseId, String status) {
			        boolean flag = false;
			        try {
			            con = getDbConnection();
			            pst = con.prepareStatement(
			                "UPDATE expense SET status = ? WHERE expense_id = ?"
			            );

			            pst.setString(1, status);
			            pst.setInt(2, expenseId);

			            int rows = pst.executeUpdate();
			            flag = (rows > 0);

			        } catch(Exception e) {
			            e.printStackTrace();
			        }
			        return flag;
			    }

}
