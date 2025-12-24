package com.dao;

import java.sql.Date;
import java.util.List;

import com.pojo.Transaction;

public interface TransactionDAO {
	void addTransaction(Transaction t);

	List<Transaction> getTransactionsByUserId(int userId);

	double getTotalIncome(int userId);

	double getTotalExpense(int userId);

	boolean deleteTransaction(int transactionId);

	boolean updateTransaction(Transaction t);

	List<Transaction> filterFromDate(int userId, Date fromDate);

	List<Transaction> filterAndSort(int userId, Date fromDate, String type, String sort);

	double getIncomeBetween(int userId, Date start, Date end);

	double getExpenseBetween(int userId, Date start, Date end);
	double getMonthlyIncome(int userId, int year, int month);
	double getMonthlyExpense(int userId, int year, int month);

	double getYearlyIncome(int userId, int year);
	double getYearlyExpense(int userId, int year);
}
