package com.pojo;

import java.sql.Date;

public class Goal {
	private int goalId;
	private int userId;
	private Date goalDate;
	private double monthlyIncome;
	private double savingGoal;
	public Goal() {
		
	}
	public Goal(int userId, Date goalDate, double monthlyIncome, double savingGoal) {
		super();
		this.userId = userId;
		this.goalDate = goalDate;
		this.monthlyIncome = monthlyIncome;
		this.savingGoal = savingGoal;
	}
	public int getGoalId() {
		return goalId;
	}
	public void setGoalId(int goalId) {
		this.goalId = goalId;
	}
	public int getUserId() {
		return userId;
	}
	public void setUserId(int userId) {
		this.userId = userId;
	}
	public Date getGoalDate() {
		return goalDate;
	}
	public void setGoalDate(Date goalDate) {
		this.goalDate = goalDate;
	}
	public double getMonthlyIncome() {
		return monthlyIncome;
	}
	public void setMonthlyIncome(double monthlyIncome) {
		this.monthlyIncome = monthlyIncome;
	}
	public double getSavingGoal() {
		return savingGoal;
	}
	public void setSavingGoal(double savingGoal) {
		this.savingGoal = savingGoal;
	}
	
	
	
}
