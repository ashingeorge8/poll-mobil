package com.election.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.election.beans.PaymentBean;

public class PaymnetDao {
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
		
	public static int getTotalKm(int vehicleId) {
        int km = 0;
        try {
            con = getDbConnection();
            String sql = "SELECT SUM(actual_kilometer) FROM daily_route WHERE vehicle_id=?";
            pst = con.prepareStatement(sql);
            pst.setInt(1, vehicleId);
            ResultSet rs = pst.executeQuery();

            if (rs.next()) {
                km = rs.getInt(1);
            }

        } catch (Exception e) { e.printStackTrace(); }
        return km;
    }

	//----------------------------------------------------------------------------------------------------------------	

    // 2 Fetch Approved Expense
    public static double getApprovedExpense(int vehicleId) {
        double exp = 0;
        try {
            con = getDbConnection();
            String sql = "SELECT SUM(e.amount) "
            		+ "FROM expense e "
            		+ "JOIN vehicle_allocation va "
            		+ "ON e.allocation_id = va.allocation_id "
            		+ "WHERE va.vehicle_id = ? "
            		+ "AND e.status = 'APPROVED';";
            pst = con.prepareStatement(sql);
            pst.setInt(1, vehicleId);
            ResultSet rs = pst.executeQuery();

            if (rs.next()) exp = rs.getDouble(1);

        } catch (Exception e) { e.printStackTrace(); }
        return exp;
    }


    // 3️⃣ Fetch KM Rate from km_rate_master (assuming only 1 active rate)
    public static double getKmRate() {
        double rate = 0;
        try {
            con = getDbConnection();
            String sql = "SELECT rate_per_km FROM km_rate_master ORDER BY rate_id DESC LIMIT 1";
             pst = con.prepareStatement(sql);
             rs = pst.executeQuery();

            if (rs.next()) rate = rs.getDouble("rate_per_km");

        } catch (Exception e) { e.printStackTrace(); }
        return rate;
    }


    // 4️⃣ Fetch previous payable (remaining amount from last billing)
    public static double getPreviousPayable(int vehicleId) {
        double remain = 0;
        try {
            Connection con = getDbConnection();
            String sql = "SELECT remaining FROM billing_master WHERE vehicle_id=? ORDER BY billing_id DESC LIMIT 1";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, vehicleId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) remain = rs.getDouble("remaining");

        } catch (Exception e) { e.printStackTrace(); }
        return remain;
    }


    // 5️⃣ Fetch total paid amount
    public static double getTotalPaid(int vehicleId) {
        double paid = 0;
        try {
            con = getDbConnection();
            String sql = "SELECT SUM(paid_amount) FROM billing_history WHERE vehicle_id=?";
            pst = con.prepareStatement(sql);
            pst.setInt(1, vehicleId);
            rs = pst.executeQuery();

            if (rs.next()) paid = rs.getDouble(1);

        } catch (Exception e) { e.printStackTrace(); }
        return paid;
    }


    // 6️⃣ Calculate Full Billing
    public static PaymentBean calculateBilling(int vehicleId) {
        
    	PaymentBean b = new PaymentBean();

        int totalKm = getTotalKm(vehicleId);
        double kmRate = getKmRate();
        double kmAmount = totalKm * kmRate;

        double expense = getApprovedExpense(vehicleId);
        double previous = getPreviousPayable(vehicleId);

        double payable = previous + expense + kmAmount;
        double paid = getTotalPaid(vehicleId);
        double remain = payable - paid;

        b.setVehicleId(vehicleId);
        b.setTotalKm(totalKm);
        b.setKmRate(kmRate);
        b.setKmAmount(kmAmount);
        b.setExpenseAmount(expense);
        b.setPreviousPayable(previous);
        b.setTotalPayable(payable);
        b.setPaidAmount(paid);
        b.setRemainingAmount(remain);

        return b;
    }


    // 7️⃣ Save Payment (billingProcess.jsp)
    public static boolean savePayment(int vehicleId, double paidAmount, double remaining, String date) {
        boolean flag = false;
        try {
            con = getDbConnection();

            // Insert into history
            String sqlMaster = "INSERT INTO billing_master(vehicle_id, remaining) VALUES (?, ?)";
            PreparedStatement psMaster = con.prepareStatement(sqlMaster, Statement.RETURN_GENERATED_KEYS);
            psMaster.setInt(1, vehicleId);
            psMaster.setDouble(2, remaining);
            psMaster.executeUpdate();

            // Get generated billing_id
            ResultSet generatedKeys = psMaster.getGeneratedKeys();
            int billingId = 0;
            if (generatedKeys.next()) {
                billingId = generatedKeys.getInt(1);
            }

            // 2️⃣ Insert into billing_history
            String sqlHistory = "INSERT INTO billing_history(billing_id, vehicle_id, paid_amount, payment_date) VALUES (?, ?, ?, ?)";
            PreparedStatement psHistory = con.prepareStatement(sqlHistory);
            psHistory.setInt(1, billingId);
            psHistory.setInt(2, vehicleId);
            psHistory.setDouble(3, paidAmount);
            psHistory.setString(4, date);
            psHistory.executeUpdate();

            flag = true;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return flag;
    }

    // 8️⃣ Show Billing History
    public static List<PaymentBean> getBillingHistory(int vehicleId) {

        List<PaymentBean> list = new ArrayList<>();

        try {
            con = getDbConnection();
            String sql = "SELECT bh.billing_id, bh.vehicle_id, bh.paid_amount, bh.payment_date, vd.vehicle_no "
            		+ "FROM billing_history bh "
            		+ "JOIN vehicle_details vd ON bh.vehicle_id = vd.vehicle_id "
            		+ "WHERE bh.vehicle_id = ? "
            		+ "ORDER BY bh.billing_id DESC";
            pst = con.prepareStatement(sql);
            pst.setInt(1, vehicleId);
            ResultSet rs = pst.executeQuery();

            while (rs.next()) {
            	PaymentBean pb = new PaymentBean();
                pb.setBillingId(rs.getInt("billing_id"));
                pb.setVehicleId(rs.getInt("vehicle_id"));
                pb.setVehicleNo(rs.getString("vehicle_no"));
                pb.setPaidAmount(rs.getDouble("paid_amount"));
                pb.setPaymentDate(rs.getString("payment_date"));

                list.add(pb);
            }

        } catch (Exception e) { e.printStackTrace(); }

        return list;
    }
    
}
    
