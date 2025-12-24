package com.controller;

import java.io.IOException;
import java.io.PrintWriter;

import com.dao.GoalDAO;
import com.dao.implementation.GoalDAOimp;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/DeleteGoalController")
public class DeleteGoalController extends HttpServlet {
	protected void doGet(HttpServletRequest req,HttpServletResponse res) throws IOException {
		res.setContentType("text/html");
		PrintWriter out = res.getWriter();
		int goalId = Integer.parseInt(req.getParameter("goalId"));
		GoalDAO dao = new GoalDAOimp();
		if(dao.deleteGoal(goalId)) {
			res.sendRedirect("goal.jsp");
		}
		else {
			out.println("<script>alert('Failed to delete goal'); location='goal.jsp';</script>");
		}
	}
}
