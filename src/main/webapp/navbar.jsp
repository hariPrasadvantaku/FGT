<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<nav class="navbar navbar-expand-lg navbar-dark bg-primary fixed-top shadow">
    <div class="container-fluid">

        <!-- Brand -->
        <a class="navbar-brand fw-bold" href="transaction.jsp">
             Financial Tracker
        </a>

        <!-- Mobile Toggle -->
        <button class="navbar-toggler" type="button"
                data-bs-toggle="collapse"
                data-bs-target="#navbarNav"
                aria-controls="navbarNav"
                aria-expanded="false"
                aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>

        <!-- Links -->
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">

               

                <li class="nav-item">
                    <a class="nav-link" href="goal.jsp">Goals</a>
                </li>
				 <li class="nav-item">
                    <a class="nav-link" href="transaction.jsp">Transactions</a>
                </li>
                
                <!-- Reports Dropdown -->
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle"
                       href="#"
                       id="reportsDropdown"
                       role="button"
                       data-bs-toggle="dropdown">
                        Reports
                    </a>
                    <ul class="dropdown-menu dropdown-menu-end">
                        <li><a class="dropdown-item" href="monthlyReport.jsp">Monthly</a></li>
                        <li><a class="dropdown-item" href="yearlyReport.jsp">Yearly</a></li>
                        <li><a class="dropdown-item" href="goalHistory.jsp">Goal History</a></li>
                    </ul>
                </li>

                <!-- Logout -->
                <li class="nav-item">
                    <a class="nav-link text-warning"
                       href="LogoutController"
                       onclick="return confirm('Are you sure you want to logout?')">
                        Logout
                    </a>
                </li>

            </ul>
        </div>

    </div>
</nav>

<!-- Bootstrap JS (required for toggle & dropdown) -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
