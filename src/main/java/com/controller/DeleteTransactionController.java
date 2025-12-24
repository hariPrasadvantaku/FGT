package com.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import com.dao.TransactionDAO;
import com.dao.implementation.TransactionDAOImp;

/**
 * Servlet implementation class DeleteTransactionController
 */
@WebServlet("/DeleteTransactionController")
public class DeleteTransactionController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		// TODO Auto-generated method stub
		int id = Integer.parseInt(req.getParameter("id"));
		TransactionDAO dao = new TransactionDAOImp();
		dao.deleteTransaction(id);
		res.sendRedirect("transaction.jsp");
	}

}
