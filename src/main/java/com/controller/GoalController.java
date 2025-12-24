package com.controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Date;
import java.time.LocalDate;

import com.dao.GoalDAO;
import com.dao.implementation.GoalDAOimp;
import com.pojo.Goal;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/GoalController")
public class GoalController extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        res.setContentType("text/html");
        PrintWriter out = res.getWriter();

        // Session check
        if (req.getSession().getAttribute("userId") == null) {
            out.println("<script>alert('Session expired. Login again'); location='login.jsp';</script>");
            return;
        }

        int userId = (int) req.getSession().getAttribute("userId");

        String goalDateStr = req.getParameter("goalDate");
        String monthlyIncomeStr = req.getParameter("monthlyIncome");
        String savingGoalStr = req.getParameter("savingGoal");

        // Basic validation
        if (goalDateStr == null || goalDateStr.isEmpty()
                || monthlyIncomeStr == null || monthlyIncomeStr.isEmpty()
                || savingGoalStr == null || savingGoalStr.isEmpty()) {

            out.println("<script>alert('Enter all fields'); history.back();</script>");
            return;
        }

        double monthlyIncome = Double.parseDouble(monthlyIncomeStr);
        double savingGoal = Double.parseDouble(savingGoalStr);

        // Logical validation
        if (savingGoal > monthlyIncome) {
            out.println("<script>alert('Saving goal cannot be greater than monthly income'); history.back();</script>");
            return;
        }

        LocalDate goalDate = LocalDate.parse(goalDateStr);

        Goal goal = new Goal();
        goal.setUserId(userId);
        goal.setGoalDate(Date.valueOf(goalDate));
        goal.setMonthlyIncome(monthlyIncome);
        goal.setSavingGoal(savingGoal);

        GoalDAO dao = new GoalDAOimp();
        dao.addGoal(goal);

        res.sendRedirect("goal.jsp");
    }
}
