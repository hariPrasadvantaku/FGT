<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page
	import="
    java.time.*,
    java.sql.Date,
    com.dao.GoalDAO,
    com.dao.TransactionDAO,
    com.dao.implementation.GoalDAOimp,
    com.dao.implementation.TransactionDAOImp,
    com.pojo.Goal
"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Goal Management</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
body {
	background: #eef3ff;
	padding-top: 80px;
}

.card-box {
	background: white;
	padding: 20px;
	border-radius: 12px;
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
}
</style>
</head>

<body>

	<%@ include file="navbar.jsp"%>

	<div class="container mt-4">

		<%
		
		
int userId = (int) session.getAttribute("userId");
		if (session.getAttribute("userId") == null) {
		    response.sendRedirect("login.jsp");
		    return;
		}
GoalDAO goalDAO = new GoalDAOimp();
TransactionDAO txnDAO = new TransactionDAOImp();

/* 1️⃣ AUTO CREATE NEXT GOAL IF EXPIRED */
goalDAO.autoCreateNextGoalIfExpired(userId);

/* 2️⃣ FETCH LATEST GOAL */
Goal goal = goalDAO.getLatestGoalByUserId(userId);

double savedAmount = 0;
double progress = 0;
boolean goalExpired = false;
boolean goalAchieved = false;

double plannedIncome = 0;
double actualIncome = 0;
double actualExpense = 0;
double maxExpenseAllowed = 0;
double remainingExpenseLimit = 0;

LocalDate startDate = null;
LocalDate endDate = null;

if (goal != null) {

    plannedIncome = goal.getMonthlyIncome();

    LocalDate goalDate = goal.getGoalDate().toLocalDate();
    startDate = goalDate.withDayOfMonth(1);
    endDate = goalDate.withDayOfMonth(goalDate.lengthOfMonth());

    Date sqlStart = Date.valueOf(startDate);
    Date sqlEnd = Date.valueOf(endDate);

    actualIncome = txnDAO.getIncomeBetween(userId, sqlStart, sqlEnd);
    actualExpense = txnDAO.getExpenseBetween(userId, sqlStart, sqlEnd);

    savedAmount = actualIncome - actualExpense;

    if (goal.getSavingGoal() > 0) {
        progress = (savedAmount / goal.getSavingGoal()) * 100;
    }

    if (LocalDate.now().isAfter(endDate)) {
        goalExpired = true;
    }

    if (savedAmount >= goal.getSavingGoal()) {
        goalAchieved = true;
    }

    maxExpenseAllowed = plannedIncome - goal.getSavingGoal();
    remainingExpenseLimit = maxExpenseAllowed - actualExpense;
}
%>


		<h3 class="mb-4 text-center">🎯 Financial Goal</h3>

		<!-- ADD / UPDATE GOAL -->
		<div class="card-box mb-4">
			<h5>Add / Update Goal</h5>

			<form action="GoalController" method="post">
				<div class="row mb-3">
					<div class="col-md-4">
						<label>Goal Month</label> <input type="date" name="goalDate"
							class="form-control" min="<%=LocalDate.now()%>" required>
					</div>

					<div class="col-md-4">
						<label>Monthly Income</label> <input type="number"
							name="monthlyIncome" class="form-control" min="1" required>
					</div>

					<div class="col-md-4">
						<label>Saving Target</label> <input type="number"
							name="savingGoal" class="form-control" min="1" required>
					</div>
				</div>

				<button class="btn btn-primary w-100">Save Goal</button>
			</form>
		</div>

		<%
		if (goal != null) {
		%>

		<!-- GOAL SUMMARY -->
		<div class="card-box mb-4">
			<h5>Current Goal Summary</h5>
			<hr>

			<p>
				<strong>Goal Period:</strong>
				<%=startDate%>
				to
				<%=endDate%></p>
			<p>
				<strong>Planned Monthly Income:</strong> ₹
				<%=plannedIncome%></p>
			<p>
				<strong>Saving Target:</strong> ₹
				<%=goal.getSavingGoal()%></p>
			<p>
				<strong>Saved So Far:</strong> ₹
				<%=savedAmount%></p>

			<div class="progress mb-3">
				<div class="progress-bar bg-success"
					style="width:<%=Math.min(progress, 100)%>%">
					<%=String.format("%.2f", progress)%>%
				</div>
			</div>

			<%
			if (goalAchieved) {
			%>
			<div class="alert alert-success">🎉 Goal Achieved!</div>
			<%
			} else if (goalExpired) {
			%>
			<div class="alert alert-danger">⏰ Goal period ended. Create a
				new goal.</div>
			<%
			} else {
			%>
			<div class="alert alert-info">📈 Goal in progress</div>
			<%
			}
			%>

			<div class="d-flex mt-3">
				<a href="editGoal.jsp?goalId=<%=goal.getGoalId()%>"
					class="btn btn-warning me-3">Edit</a> <a
					href="DeleteGoalController?goalId=<%=goal.getGoalId()%>"
					class="btn btn-danger"
					onclick="return confirm('Delete this goal?')">Delete</a>
			</div>
		</div>

		<!-- MONTHLY PLAN ANALYSIS -->
		<div class="card-box">
			<h6>📊 Monthly Plan Analysis</h6>

			<p>
				<strong>Planned Income:</strong> ₹
				<%=plannedIncome%></p>
			<p>
				<strong>Actual Income:</strong> ₹
				<%=actualIncome%></p>
			<p>
				<strong>Actual Expense:</strong> ₹
				<%=actualExpense%></p>

			<p>
				<strong>Max Allowed Expense:</strong> ₹
				<%=maxExpenseAllowed%></p>

			<%
			if (remainingExpenseLimit < 0) {
			%>
			<div class="alert alert-danger">
				⚠ You exceeded planned expenses by ₹
				<%=Math.abs(remainingExpenseLimit)%>
			</div>
			<%
			} else {
			%>
			<div class="alert alert-success">
				Remaining expense limit: ₹
				<%=remainingExpenseLimit%>
			</div>
			<% } %>
		</div>

		<% } else { %>

		<p class="text-center text-muted">No active goal found. Create
			your first financial goal.</p>

		<% } %>

	</div>
</body>
</html>
