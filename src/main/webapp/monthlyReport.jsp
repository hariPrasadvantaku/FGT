<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ page import="
    java.time.*,
    com.dao.TransactionDAO,
    com.dao.implementation.TransactionDAOImp
"%>

<!DOCTYPE html>
<html>
<head>
<title>Monthly Report</title>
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
TransactionDAO dao = new TransactionDAOImp();
int year = LocalDate.now().getYear();
%>

<div class="container">

<h3 class="text-center mb-4">📅 Monthly Financial Report - <%= year %></h3>

<div class="card-box">
<table class="table table-bordered table-hover text-center align-middle">

<thead class="table-dark">
<tr>
    <th>Month</th>
    <th>Income</th>
    <th>Expense</th>
    <th>Savings</th>
</tr>
</thead>

<tbody>
<%
for(int m=1;m<=12;m++){
    double inc = dao.getMonthlyIncome(userId, year, m);
    double exp = dao.getMonthlyExpense(userId, year, m);
    double save = inc-exp;
%>
<tr>
    <td><%= Month.of(m) %></td>
    <td>&#8377; <%= inc %></td>
    <td>&#8377; <%= exp %></td>
    <td class="<%= save>=0?"text-success":"text-danger" %>">
        &#8377; <%= save %>
    </td>
</tr>
<% } %>
</tbody>

</table>
</div>

</div>
</body>
</html>
