package com.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Date;

import com.dao.TransactionDAO;
import com.dao.implementation.TransactionDAOImp;
import com.pojo.Transaction;

/**
 * Servlet implementation class EditTransactionController
 */
@WebServlet("/EditTransactionController")
public class EditTransactionController extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
    	
        int id = Integer.parseInt(req.getParameter("transactionId"));
        Date date = Date.valueOf(req.getParameter("date"));
        String type = req.getParameter("type");
        String description = req.getParameter("description");
        double amount = Double.parseDouble(req.getParameter("amount"));

        Transaction t = new Transaction();
        t.setTransactionId(id);
        t.setDate(date);
        t.setType(type);
        t.setDescription(description);
        t.setAmount(amount);

        TransactionDAO dao = new TransactionDAOImp();
        dao.updateTransaction(t);

        res.sendRedirect("transaction.jsp");
    }

}
