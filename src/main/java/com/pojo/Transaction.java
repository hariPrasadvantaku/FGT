package com.pojo;

import java.sql.Date;

public class Transaction {
	private int transactionId;
    private int userId;
    private int goalId;
    private Date date;
    private String type;
    private String description;
    private double amount;

    public Transaction() {
    	
    }

	public Transaction(int userId,int goalId, Date date, String type, String description, double amount) {
		super();
		this.userId = userId;
		this.goalId = goalId;
		this.date = date;
		this.type = type;
		this.description = description;
		this.amount = amount;
	}

	public int getTransactionId() {
		return transactionId;
	}

	public void setTransactionId(int transactionId) {
		this.transactionId = transactionId;
	}

	public int getUserId() {
		return userId;
	}

	public void setUserId(int userId) {
		this.userId = userId;
	}
	public int getGoalId() {
        return goalId;
    }

    public void setGoalId(int goalId) {
        this.goalId = goalId;
    }
	public Date getDate() {
		return date;
	}

	public void setDate(Date date) {
		this.date = date;
	}

	public String getType() {
		return type;
	}

	public void setType(String type) {
		this.type = type;
	}

	public String getDescription() {
		return description;
	}

	public void setDescription(String description) {
		this.description = description;
	}

	public double getAmount() {
		return amount;
	}

	public void setAmount(double amount) {
		this.amount = amount;
	}
    
}
