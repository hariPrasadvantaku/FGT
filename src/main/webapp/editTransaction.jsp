<%@ page import="java.util.*,com.dao.TransactionDAO, com.dao.implementation.TransactionDAOImp, com.pojo.Transaction" %>

<%
    int id = Integer.parseInt(request.getParameter("id"));
    TransactionDAO dao = new TransactionDAOImp();
    int userId = (int)session.getAttribute("userId");
    List<Transaction> list = dao.getTransactionsByUserId(userId);

    Transaction tr = null;
    for(Transaction t : list) {
        if(t.getTransactionId() == id) {
            tr = t;
            break;
        }
    }

    if (tr == null) {
        out.println("<script>alert('Transaction not found'); location='transaction.jsp';</script>");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<title>Edit Transaction</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>

<%@ include file="navbar.jsp" %>

<div class="container mt-4">
    <h3>Edit Transaction</h3>

    <form action="EditTransactionController" method="post">
        <input type="hidden" name="transactionId" value="<%= tr.getTransactionId() %>">

        <div class="mb-3">
            <label>Date</label>
            <input type="date" name="date" class="form-control" value="<%= tr.getDate() %>" required>
        </div>

        <div class="mb-3">
            <label>Type</label>
            <select name="type" class="form-select" required>
                <option value="Income" <%= tr.getType().equals("Income") ? "selected" : "" %>>Income</option>
                <option value="Expense" <%= tr.getType().equals("Expense") ? "selected" : "" %>>Expense</option>
            </select>
        </div>

        <div class="mb-3">
            <label>Description</label>
            <input type="text" name="description" class="form-control" value="<%= tr.getDescription() %>">
        </div>

        <div class="mb-3">
            <label>Amount</label>
            <input type="number" name="amount" class="form-control" value="<%= tr.getAmount() %>" required>
        </div>

        <button class="btn btn-primary">Update</button>
    </form>
</div>

</body>
</html>
