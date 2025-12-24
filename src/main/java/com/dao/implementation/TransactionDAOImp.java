package com.dao.implementation;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.dao.TransactionDAO;
import com.db.DBConnection;
import com.pojo.Transaction;

public class TransactionDAOImp implements TransactionDAO {

    private Connection conn;

    public TransactionDAOImp() {
        conn = DBConnection.getConnection();
    }

    @Override
    public void addTransaction(Transaction t) {

    	String query = "INSERT INTO transactions(user_id, goal_id, date, type, description, amount) VALUES (?,?,?,?,?,?)";

        try {
            PreparedStatement ps = conn.prepareStatement(query);

            ps.setInt(1, t.getUserId());
            ps.setInt(2, t.getGoalId());    
            ps.setDate(3, t.getDate());
            ps.setString(4, t.getType());
            ps.setString(5, t.getDescription());
            ps.setDouble(6, t.getAmount());

            int rows = ps.executeUpdate();

            if (rows > 0) {
                System.out.println("Transaction inserted successfully");
            } else {
                System.out.println("Failed to insert transaction");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

	@Override
	public List<Transaction> getTransactionsByUserId(int userId) {
		// TODO Auto-generated method stub
		List<Transaction> list = new ArrayList<>();
		String query = "Select * from transactions where user_id = ?";
		try {
			PreparedStatement ps = conn.prepareStatement(query);
			ps.setInt(1, userId);
			ResultSet rs = ps.executeQuery();
			while(rs.next()) {
				Transaction t = new Transaction();
				t.setTransactionId(rs.getInt("transaction_id"));
				t.setUserId(rs.getInt("user_id"));
				t.setGoalId(rs.getInt("goal_id"));
				t.setDate(rs.getDate("date"));
				t.setType(rs.getString("type"));
				t.setAmount(rs.getDouble("amount"));
				t.setDescription(rs.getString("description"));
				list.add(t);
			}
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return list;
	}

	@Override
	public double getTotalIncome(int userId) {
		// TODO Auto-generated method stub
		double total = 0;
		String query = "Select sum(amount) as total from transactions where user_id = ? and type = 'Income'								";
		try {
			PreparedStatement ps = conn.prepareStatement(query);
			ps.setInt(1, userId);
			ResultSet rs = ps.executeQuery();
			if(rs.next()) {
				total = rs.getDouble("total");
			}
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return total;
	}

	@Override
	public double getTotalExpense(int userId) {
		// TODO Auto-generated method stub
		double total = 0;
		String query = "select sum(amount) as total from transactions where user_id = ? and type = 'Expense'";
		try {
			PreparedStatement ps = conn.prepareStatement(query);
			ps.setInt(1, userId);
			ResultSet rs = ps.executeQuery();
			if(rs.next()) {
				total = rs.getDouble("total");
			}
		}catch(Exception e) {
			e.printStackTrace();
		}
		return total;
	}

	@Override
	public boolean deleteTransaction(int transactionId) {
		String query = "delete from transactions where transaction_id = ?";
		try {
			PreparedStatement ps = conn.prepareStatement(query);
			ps.setInt(1, transactionId);
			return ps.executeUpdate()>0;
		}catch(Exception e) {
			e.printStackTrace();
		}
		return false;
	}

	@Override
	public boolean updateTransaction(Transaction t) {
		// TODO Auto-generated method stub
		String query = "update transactions set date = ?,type=?,description=?,amount=? where transaction_id=?";
		try {
			PreparedStatement ps = conn.prepareStatement(query);
			ps.setDate(1, t.getDate());
			ps.setString(2, t.getType());
			ps.setString(3, t.getDescription());
			ps.setDouble(4, t.getAmount());
			ps.setInt(5, t.getTransactionId());
			return ps.executeUpdate()>0;
		}catch(Exception e) {
			e.printStackTrace();
		}
		return false;
	}

	@Override
	public List<Transaction> filterFromDate(int userId, Date fromDate) {
		// TODO Auto-generated method stub
		List<Transaction> list = new ArrayList<>();
		String query = "Select * from transactions where user_id = ? and date>=?";
		try {
			PreparedStatement ps = conn.prepareStatement(query);
			ps.setInt(1, userId);
			ps.setDate(2, fromDate);
			ResultSet rs = ps.executeQuery();
			while(rs.next()) {
				Transaction t = new Transaction();
				t.setTransactionId(rs.getInt("transaction_id"));
				t.setUserId(rs.getInt("user_id"));
				t.setGoalId(rs.getInt("goal_id"));
				t.setDate(rs.getDate("date"));
				t.setType(rs.getString("type"));
				t.setAmount(rs.getDouble("amount"));
				t.setDescription(rs.getString("description"));
				list.add(t);
			}
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return list;
	}
	@Override
    public List<Transaction> filterAndSort(int userId, Date fromDate, String type, String sort) {

        List<Transaction> list = new ArrayList<>();
        StringBuilder sql = new StringBuilder(
                "SELECT * FROM transactions WHERE user_id=?"
        );

        if (fromDate != null) sql.append(" AND date >= ?");
        if (type != null && !type.isEmpty()) sql.append(" AND type=?");

        if ("amount_desc".equals(sort)) sql.append(" ORDER BY amount DESC");
        else if ("amount_asc".equals(sort)) sql.append(" ORDER BY amount ASC");
        else if ("date_asc".equals(sort)) sql.append(" ORDER BY date ASC");
        else sql.append(" ORDER BY date DESC");

        try (PreparedStatement ps = conn.prepareStatement(sql.toString())) {

            int idx = 1;
            ps.setInt(idx++, userId);

            if (fromDate != null) ps.setDate(idx++, fromDate);
            if (type != null && !type.isEmpty()) ps.setString(idx++, type);

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(map(rs));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    private Transaction map(ResultSet rs) throws Exception {
        Transaction t = new Transaction();
        t.setTransactionId(rs.getInt("transaction_id"));
        t.setUserId(rs.getInt("user_id"));
        t.setGoalId(rs.getInt("goal_id"));
        t.setDate(rs.getDate("date"));
        t.setType(rs.getString("type"));
        t.setAmount(rs.getDouble("amount"));
        t.setDescription(rs.getString("description"));
        return t;
    }
    
    
    @Override
    public double getIncomeBetween(int userId, Date start, Date end) {
        return getSumBetween(userId, start, end, "Income");
    }

    @Override
    public double getExpenseBetween(int userId, Date start, Date end) {
        return getSumBetween(userId, start, end, "Expense");
    }

    private double getSumBetween(int userId, Date start, Date end, String type) {
        double total = 0;
        String sql = """
            SELECT SUM(amount) AS total
            FROM transactions
            WHERE user_id = ?
            AND type = ?
            AND date BETWEEN ? AND ?
        """;

        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setString(2, type);
            ps.setDate(3, start);
            ps.setDate(4, end);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) total = rs.getDouble("total");
        } catch (Exception e) {
            e.printStackTrace();
        }
        return total;
    }
    
    @Override
    public double getMonthlyIncome(int userId, int year, int month) {
        String sql = """
            SELECT SUM(amount) FROM transactions
            WHERE user_id=? AND type='Income'
            AND YEAR(date)=? AND MONTH(date)=?
        """;
        return getSum(sql, userId, year, month);
    }

    @Override
    public double getMonthlyExpense(int userId, int year, int month) {
        String sql = """
            SELECT SUM(amount) FROM transactions
            WHERE user_id=? AND type='Expense'
            AND YEAR(date)=? AND MONTH(date)=?
        """;
        return getSum(sql, userId, year, month);
    }

    @Override
    public double getYearlyIncome(int userId, int year) {
        String sql = """
            SELECT SUM(amount) FROM transactions
            WHERE user_id=? AND type='Income' AND YEAR(date)=?
        """;
        return getSum(sql, userId, year);
    }

    @Override
    public double getYearlyExpense(int userId, int year) {
        String sql = """
            SELECT SUM(amount) FROM transactions
            WHERE user_id=? AND type='Expense' AND YEAR(date)=?
        """;
        return getSum(sql, userId, year);
    }

    private double getSum(String sql, Object... params) {
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            for (int i = 0; i < params.length; i++) {
                ps.setObject(i + 1, params[i]);
            }
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getDouble(1);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return 0;
    }

}
