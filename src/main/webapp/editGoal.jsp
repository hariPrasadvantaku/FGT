<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.dao.GoalDAO, com.dao.implementation.GoalDAOimp, com.pojo.Goal" %>

<%
    int goalId = Integer.parseInt(request.getParameter("goalId"));
    GoalDAO dao = new GoalDAOimp();
    Goal goal = dao.getLatestGoalByUserId((int)session.getAttribute("userId"));
%>

<!DOCTYPE html>
<html>
<head>
<title>Edit Goal</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>

<div class="container mt-4">
    <h3>Edit Goal</h3>

    <form action="EditGoalController" method="post">
        <input type="hidden" name="goalId" value="<%= goalId %>">

        <div class="mb-3">
            <label>Goal Date</label>
            <input type="date" class="form-control" name="goalDate" value="<%= goal.getGoalDate() %>" required>
        </div>

        <div class="mb-3">
            <label>Monthly Income</label>
            <input type="number" class="form-control" name="monthlyIncome" value="<%= goal.getMonthlyIncome() %>" required>
        </div>

        <div class="mb-3">
            <label>Saving Goal</label>
            <input type="number" class="form-control" name="savingGoal" value="<%= goal.getSavingGoal() %>" required>
        </div>

        <button class="btn btn-primary">Update Goal</button>
    </form>
</div>

</body>
</html>
