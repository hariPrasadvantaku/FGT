<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ page import="
    java.time.LocalDate,
    com.dao.TransactionDAO,
    com.dao.implementation.TransactionDAOImp
"%>

<!DOCTYPE html>
<html>
<head>
<title>Yearly Report</title>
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

double income = dao.getYearlyIncome(userId, year);
double expense = dao.getYearlyExpense(userId, year);
double savings = income-expense;
%>

<div class="container">

<h3 class="text-center mb-4">📆 Yearly Financial Report - <%= year %></h3>

<div class="row g-4">

<div class="col-md-4">
<div class="card-box text-center">
<h6>Total Income</h6>
<h4 class="text-success">&#8377; <%= income %></h4>
</div>
</div>

<div class="col-md-4">
<div class="card-box text-center">
<h6>Total Expense</h6>
<h4 class="text-danger">&#8377; <%= expense %></h4>
</div>
</div>

<div class="col-md-4">
<div class="card-box text-center">
<h6>Total Savings</h6>
<h4 class="text-primary">&#8377; <%= savings %></h4>
</div>
</div>

</div>
</div>
</body>
</html>
