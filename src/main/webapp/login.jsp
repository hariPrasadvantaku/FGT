<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Login | Financial Goal Tracker</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body {
    background: url("images/firstimg.jpeg") center/cover no-repeat;
    min-height: 100vh;
    font-family: "Segoe UI", sans-serif;
}
.overlay {
    background: rgba(0,0,0,0.6);
    min-height: 100vh;
}
.card-auth {
    background: #2f363d;
    color: #fff;
    border-radius: 12px;
}
.form-control {
    background: transparent;
    border: none;
    border-bottom: 1px solid #ffc107;
    color: #fff;
}
.form-control::placeholder {
    color: #cfd4da;
    opacity: 1;
}
.small-error {
    font-size: 0.8rem;
    color: #ff6b6b;
}
</style>
</head>

<body>

<div class="overlay d-flex justify-content-center align-items-center">

<div class="card card-auth p-4" style="width:400px">
    <h4 class="text-center mb-1">Welcome Back</h4>
    <p class="text-center text-warning mb-4">Login to continue</p>

    <% if ("invalid".equals(request.getParameter("error"))) { %>
        <div class="alert alert-danger text-center py-2">
            Invalid email or password
        </div>
    <% } %>

    <form id="loginForm" action="LoginController" method="post" novalidate>

        <div class="mb-3">
            <input type="email" id="loginEmail" name="email" class="form-control" placeholder="Email">
            <div id="loginEmailErr" class="small-error"></div>
        </div>

        <div class="mb-3">
            <input type="password" id="loginPassword" name="password" class="form-control" placeholder="Password">
            <div id="loginPassErr" class="small-error"></div>
        </div>

        <button class="btn btn-warning w-100">Login</button>

        <p class="text-center mt-3">
            Don't have an account?
            <a href="index.jsp" class="text-warning text-decoration-none">Signup</a>
        </p>
    </form>
</div>

</div>

<script src="javascript/login.js"></script>
</body>
</html>
