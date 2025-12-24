<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page
	import="
    java.util.List,
    java.sql.Date,
    java.time.LocalDate,
    com.dao.TransactionDAO,
    com.dao.implementation.TransactionDAOImp,
    com.dao.GoalDAO,
    com.dao.implementation.GoalDAOimp,
    com.pojo.Transaction,
    com.pojo.Goal
"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Transactions</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
body {
	background: #eef3ff;
	padding-top: 80px;
	font-family: 'Segoe UI', sans-serif;
}

.card-stat {
	border-radius: 15px;
	padding: 18px;
	text-align: center;
	color: white;
}

.income-card {
	background: #28a745;
}

.expense-card {
	background: #dc3545;
}

.balance-card {
	background: #0d6efd;
}

.table-container {
	background: #fff;
	padding: 20px;
	border-radius: 15px;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
}

.table-scroll {
	max-height: 350px;
	overflow-y: auto;
	border-radius: 10px;
	border: 1px solid #ddd;
}
</style>
</head>

<body>

	<%@ include file="navbar.jsp"%>

	<div class="container">

		<%
int userId = (int) session.getAttribute("userId");
    if (session.getAttribute("userId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    

    TransactionDAO tdao = new TransactionDAOImp();
    GoalDAO gdao = new GoalDAOimp();

    
    double totalIncome = tdao.getTotalIncome(userId);
    double totalExpense = tdao.getTotalExpense(userId);
    double balance = totalIncome - totalExpense;

    
    Goal goal = gdao.getLatestGoalByUserId(userId);
    double goalTarget = (goal != null) ? goal.getSavingGoal() : 0;

    String fd = request.getParameter("fromDate");
    String type = request.getParameter("type");
    String sort = request.getParameter("sort");

    Date fromDate = null;
    if (fd != null && !fd.isEmpty()) {
        fromDate = Date.valueOf(fd);
    }

    List<Transaction> list = tdao.filterAndSort(userId, fromDate, type, sort);
%>

		<div class="row mb-4 text-center">
			<div class="col-md-4">
				<div class="card-stat income-card">
					₹
					<%= totalIncome %>
					<p>Total Income</p>
				</div>
			</div>
			<div class="col-md-4">
				<div class="card-stat expense-card">
					₹
					<%= totalExpense %>
					<p>Total Expense</p>
				</div>
			</div>
			<div class="col-md-4">
				<div class="card-stat balance-card">
					₹
					<%= balance %>
					<p>Balance</p>
				</div>
			</div>
		</div>


		<% if (goal != null) { 
   double progress = goalTarget > 0 ? (balance / goalTarget) * 100 : 0;
%>
		<div class="table-container mb-4">
			<h5>Goal Progress</h5>
			<p>
				Target: ₹
				<%= goalTarget %></p>
			<div class="progress">
				<div class="progress-bar bg-success"
					style="width:<%= Math.min(progress,100) %>%">
					<%= String.format("%.2f", progress) %>%
				</div>
			</div>
		</div>
		<% } %>


		<div class="table-container mb-4">
			<h5>Add Transaction</h5>

			<form id="txnForm" action="TransactionController" method="post">

				<div class="row mb-3">

					<div class="col-md-4">
						<label>Date</label> <input type="date" id="txnDate" name="date"
							class="form-control" max="<%= LocalDate.now() %>" required>
						<small id="dateErr" class="text-danger"></small>
					</div>

					<div class="col-md-4">
						<label>Amount</label> <input type="number" id="txnAmount"
							name="amount" class="form-control" min="1" required> <small
							id="amountErr" class="text-danger"></small>
					</div>

					<div class="col-md-4">
						<label>Type</label> <select id="txnType" name="type"
							class="form-select" required>
							<option value="">Choose</option>
							<option value="Income">Income</option>
							<option value="Expense">Expense</option>
						</select>
					</div>

				</div>

				<div class="mb-3">
					<label>Description</label> <input type="text" id="txnDesc"
						name="description" class="form-control" maxlength="100" required>
				</div>

				<button class="btn btn-primary w-100">Add Transaction</button>
			</form>
		</div>

		<form method="get" class="table-container mb-4">
			<h5>Filter & Sort</h5>

			<div class="row g-3">
				<div class="col-md-3">
					<label>From Date</label> <input type="date" id="fromDate"
						name="fromDate" class="form-control">
				</div>

				<div class="col-md-3">
					<label>Type</label> <select name="type" class="form-select">
						<option value="">All</option>
						<option value="Income">Income</option>
						<option value="Expense">Expense</option>
					</select>
				</div>

				<div class="col-md-3">
					<label>Sort</label> <select name="sort" class="form-select">
						<option value="">Latest</option>
						<option value="date_asc">Oldest</option>
						<option value="amount_desc">Amount ↓</option>
						<option value="amount_asc">Amount ↑</option>
					</select>
				</div>

				<div class="col-md-3 d-flex align-items-end">
					<button class="btn btn-primary w-100">Apply</button>
				</div>
			</div>
		</form>

		<div class="table-container">
			<h5>Your Transactions</h5>

			<div class="table-scroll">
				<table class="table table-hover align-middle">
					<thead>
						<tr>
							<th>Date</th>
							<th>Type</th>
							<th>Description</th>
							<th>Amount</th>
							<th>Action</th>
						</tr>
					</thead>

					<tbody>
						<% for (Transaction t : list) { %>
						<tr>
							<td><%= t.getDate() %></td>
							<td><span
								class="badge <%= t.getType().equals("Income") ? "bg-success" : "bg-danger" %>">
									<%= t.getType() %>
							</span></td>
							<td><%= t.getDescription() %></td>
							<td>₹ <%= t.getAmount() %></td>
							<td><a
								href="editTransaction.jsp?id=<%= t.getTransactionId() %>"
								class="btn btn-warning btn-sm">Edit</a> <a
								href="DeleteTransactionController?id=<%= t.getTransactionId() %>"
								class="btn btn-danger btn-sm delete-btn">Delete</a></td>
						</tr>
						<% } %>
					</tbody>
				</table>
			</div>
		</div>

	</div>

	<script src="javascript/transaction.js"></script>
</body>
</html>
