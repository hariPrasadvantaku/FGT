<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ page import="
    java.util.*,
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
<title>Goal History</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
body{padding-top:80px;background:#eef3ff;}
.card-box{background:#fff;padding:20px;border-radius:12px;box-shadow:0 4px 12px rgba(0,0,0,0.1);}
</style>
</head>

<body>

<%@ include file="navbar.jsp" %>

<%
int userId = (int) session.getAttribute("userId");
GoalDAO goalDAO = new GoalDAOimp();
TransactionDAO txnDAO = new TransactionDAOImp();

List<Goal> goals = goalDAO.getAllGoalsByUserId(userId);
%>

<div class="container">

<h3 class="text-center mb-4">🎯 Goal History</h3>

<div class="card-box">
<table class="table table-bordered table-hover text-center align-middle">

<thead class="table-dark">
<tr>
    <th>Month</th>
    <th>Planned Income</th>
    <th>Saving Target</th>
    <th>Saved</th>
    <th>Status</th>
</tr>
</thead>

<tbody>
<%
for(Goal g:goals){
    LocalDate m = g.getGoalDate().toLocalDate();
    LocalDate s = m.withDayOfMonth(1);
    LocalDate e = m.withDayOfMonth(m.lengthOfMonth());

    double inc = txnDAO.getIncomeBetween(userId, Date.valueOf(s), Date.valueOf(e));
    double exp = txnDAO.getExpenseBetween(userId, Date.valueOf(s), Date.valueOf(e));
    double saved = inc-exp;

    boolean achieved = saved >= g.getSavingGoal();
%>
<tr>
    <td><%= m.getMonth() %> <%= m.getYear() %></td>
    <td>&#8377; <%= g.getMonthlyIncome() %></td>
    <td>&#8377; <%= g.getSavingGoal() %></td>
    <td>&#8377; <%= saved %></td>
    <td>
        <span class="badge <%= achieved?"bg-success":"bg-danger" %>">
            <%= achieved?"Achieved":"Failed" %>
        </span>
    </td>
</tr>
<% } %>
</tbody>

</table>
</div>

</div>
</body>
</html>
