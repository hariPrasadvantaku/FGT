<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Reports</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

<style>
body {
    background: #eef3ff;
    padding-top: 80px;
    font-family: 'Segoe UI', sans-serif;
}

.report-card {
    background: white;
    border-radius: 15px;
    padding: 25px;
    text-align: center;
    box-shadow: 0 4px 15px rgba(0,0,0,0.1);
    transition: transform 0.2s ease;
}

.report-card:hover {
    transform: translateY(-5px);
}

.report-icon {
    font-size: 40px;
    margin-bottom: 15px;
}

.monthly { color: #0d6efd; }
.yearly  { color: #198754; }
.goal    { color: #fd7e14; }
</style>
</head>

<body>

<%@ include file="navbar.jsp" %>

<div class="container">

    <h3 class="text-center mb-4">📊 Reports Dashboard</h3>

    <div class="row g-4">

        <!-- MONTHLY REPORT -->
        <div class="col-md-4">
            <div class="report-card">
                <div class="report-icon monthly">📅</div>
                <h5>Monthly Report</h5>
                <p class="text-muted">
                    View income, expenses, savings, and goal performance for a month.
                </p>
                <a href="monthlyReport.jsp" class="btn btn-primary w-100">
                    View Monthly Report
                </a>
            </div>
        </div>

        <!-- YEARLY REPORT -->
        <div class="col-md-4">
            <div class="report-card">
                <div class="report-icon yearly">📆</div>
                <h5>Yearly Report</h5>
                <p class="text-muted">
                    Analyze your finances across the entire year.
                </p>
                <a href="yearlyReport.jsp" class="btn btn-success w-100">
                    View Yearly Report
                </a>
            </div>
        </div>

        <!-- GOAL HISTORY -->
        <div class="col-md-4">
            <div class="report-card">
                <div class="report-icon goal">🎯</div>
                <h5>Goal History</h5>
                <p class="text-muted">
                    Track achieved and missed goals over time.
                </p>
                <a href="goalHistory.jsp" class="btn btn-warning w-100">
                    View Goal History
                </a>
            </div>
        </div>

    </div>

</div>

</body>
</html>
	