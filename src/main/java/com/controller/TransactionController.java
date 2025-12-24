package com.controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Date;

import com.dao.TransactionDAO;
import com.dao.GoalDAO;
import com.dao.implementation.TransactionDAOImp;
import com.dao.implementation.GoalDAOimp;
import com.pojo.Transaction;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/TransactionController")
public class TransactionController extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws IOException {

        PrintWriter out = res.getWriter();

        if (req.getSession().getAttribute("userId") == null) {
            out.println("<script>alert('Session expired'); location='login.jsp';</script>");
            return;
        }

        int userId = (int) req.getSession().getAttribute("userId");

        String strDate = req.getParameter("date");
        String type = req.getParameter("type");
        String description = req.getParameter("description");
        String strAmount = req.getParameter("amount");

        if (strDate == null || type == null || strAmount == null ||
            strDate.isEmpty() || type.isEmpty() || strAmount.isEmpty()) {

            out.println("<script>alert('Fill all required fields'); history.back();</script>");
            return;
        }

        Date txnDate = Date.valueOf(strDate);
        Date today = new Date(System.currentTimeMillis());

        if (txnDate.after(today)) {
            out.println("<script>alert('Future date not allowed'); history.back();</script>");
            return;
        }

        GoalDAO gdao = new GoalDAOimp();
        int goalId = gdao.getGoalIdByUserId(userId);

        if (goalId == -1) {
            out.println("<script>alert('Create goal first'); location='goal.jsp';</script>");
            return;
        }

        Transaction t = new Transaction();
        t.setUserId(userId);
        t.setGoalId(goalId);
        t.setDate(txnDate);
        t.setType(type);
        t.setDescription(description);
        t.setAmount(Double.parseDouble(strAmount));

        TransactionDAO dao = new TransactionDAOImp();
        dao.addTransaction(t);

        out.println("<script>alert('Transaction Added'); location='transaction.jsp';</script>");
    }
}
