<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page
	import="java.util.*,java.sql.Date,com.dao.TransactionDAO, com.dao.implementation.TransactionDAOImp,com.dao.GoalDAO, com.dao.implementation.GoalDAOimp, com.pojo.Transaction"%>

<!DOCTYPE html>
<html lang="en">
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
	background-color: #28a745;
}

.expense-card {
	background-color: #dc3545;
}

.balance-card {
	background-color: #0d6efd;
}

.table-container {
	background: white;
	padding: 20px;
	border-radius: 15px;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
}

.form-container {
	position: sticky;
	top: 90px; /* below navbar */
	z-index: 10;
}

.table-scroll {
	max-height: 350px;
	overflow-y: auto;
	border-radius: 10px;
	border: 1px solid #ddd;
}

td {
	vertical-align: middle;
}

.badge-income {
	background-color: #28a745;
}

.badge-expense {
	background-color: #dc3545;
}
</style>

</head>
<body>

	<%@ include file="navbar.jsp"%>

	<div class="container">

		<%
    int userId = (int) session.getAttribute("userId");

    TransactionDAO tdao = new TransactionDAOImp();
    double totalIncome = tdao.getTotalIncome(userId);
    double totalExpense = tdao.getTotalExpense(userId);
    double balance = totalIncome - totalExpense;
    GoalDAO gdao = new GoalDAOimp();
    double savingGoal = gdao.getLatestSavingGoalByUserId(userId);
    double goalProgress = 0;
    if (savingGoal > 0) {
        goalProgress = (balance / savingGoal) * 100;
    }
    List<Transaction> list = tdao.getTransactionsByUserId(userId);
    String fd = request.getParameter("fromDate");
    Date fromDate = null;
    List<Transaction> dlist = null;

    if (fd != null && !fd.trim().isEmpty()) {
        fromDate = Date.valueOf(fd);
        dlist = tdao.filterFromDate(userId, fromDate);
    }

%>

		<div class="row mb-4 text-center">
			<div class="col-md-4 mb-3">
				<div class="card-stat income-card">
					<h4>
						₹
						<%= totalIncome %></h4>
					<p>Total Income</p>
				</div>
			</div>

			<div class="col-md-4 mb-3">
				<div class="card-stat expense-card">
					<h4>
						₹
						<%= totalExpense %></h4>
					<p>Total Expense</p>
				</div>
			</div>

			<div class="col-md-4 mb-3">
				<div class="card-stat balance-card">
					<h4>
						₹
						<%= balance %></h4>
					<p>Balance</p>
				</div>
			</div>
		</div>
		<div class="table-container mb-4">
			<h5 class="mb-3">Goal Progress</h5>

			<p>
				<strong>Savings Goal:</strong> ₹
				<%= savingGoal %></p>
			<p>
				<strong>Current Balance:</strong> ₹
				<%= balance %></p>
			<p>
				<strong>Progress:</strong>
				<%= String.format("%.2f", goalProgress) %>
				%
			</p>

			<div class="progress">
				<div class="progress-bar bg-success" role="progressbar"
					style="width: <%= goalProgress %>%;"></div>
			</div>
		</div>

		<div class="form-container mb-4">
			<h5 class="mb-3">Add Transaction</h5>

			<form action="TransactionController" method="post">
				<div class="row mb-3">
					<div class="col-md-4">
						<label>Date</label> <input type="date" name="date"
							class="form-control" required>
					</div>

					<div class="col-md-4">
						<label>Amount</label> <input type="number" name="amount"
							class="form-control" required>
					</div>

					<div class="col-md-4">
						<label>Type</label> <select class="form-select" name="type"
							required>
							<option value="">Choose</option>
							<option value="Income">Income</option>
							<option value="Expense">Expense</option>
						</select>
					</div>
				</div>

				<div class="mb-3">
					<label>Description</label> <input type="text" name="description"
						class="form-control" placeholder="Optional">
				</div>

				<input type ="submit" class="btn btn-primary w-100" value ="Add Transaction">
			</form>
		</div>
		<form method="get">
			<label>From Date:</label> <input type="date" name="fromDate"
				class="form-control">
			<button class="btn btn-primary mt-2">Apply Filter</button> 
			
		</form>

		<div class="table-container mb-5">
			<h5 class="mb-3">Your Transactions</h5>

			<div class="table-scroll">
				<table class="table table-hover align-middle">
					<thead class="table-light"
						style="position: sticky; top: 0; z-index: 5;">
						<tr>
							<th>Date</th>
							<th>Type</th>
							<th>Description</th>
							<th>Amount (₹)</th>
							<th>Actions</th>
						</tr>
					</thead>

					<tbody>
						<% for(Transaction tr : list) { %>
						<tr>
							<td><%= tr.getDate() %></td>
							<td><span
								class="badge <%= tr.getType().equals("Income") ? "bg-success" : "bg-danger" %>">
									<%= tr.getType() %>
							</span></td>
							<td><%= tr.getDescription() %></td>
							<td><strong>₹ <%= tr.getAmount() %></strong></td>

							<td><a
								href="editTransaction.jsp?id=<%= tr.getTransactionId() %>"
								class="btn btn-warning btn-sm">Edit</a> <a
								href="DeleteTransactionController?id=<%= tr.getTransactionId() %>"
								onclick="return confirm('Delete transaction?');"
								class="btn btn-danger btn-sm">Delete</a></td>
						</tr>
						<% } %>
					</tbody>
				</table>
			</div>
		</div>


	</div>

</body>
</html>
