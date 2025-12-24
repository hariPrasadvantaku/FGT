package com.controller;

import java.io.IOException;
import java.sql.Date;

import com.dao.GoalDAO;
import com.dao.implementation.GoalDAOimp;
import com.pojo.Goal;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/EditGoalController")
public class EditGoalController extends HttpServlet{
	protected void doPost(HttpServletRequest req,HttpServletResponse res) throws IOException {
		int goalId = Integer.parseInt(req.getParameter("goalId"));
		Date goalDate = Date.valueOf(req.getParameter("goalDate"));
		double monthlyIncome = Double.parseDouble(req.getParameter("monthlyIncome"));
		double savingGoal = Double.parseDouble(req.getParameter("savingGoal"));
		
		Goal goal = new Goal();
		goal.setGoalId(goalId);
		goal.setGoalDate(goalDate);
		goal.setMonthlyIncome(monthlyIncome);
		goal.setSavingGoal(savingGoal);
		
		GoalDAO dao = new GoalDAOimp();
		dao.updateGoal(goal);
		res.sendRedirect("goal.jsp");
	}
}
