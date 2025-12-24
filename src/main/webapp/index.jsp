<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Signup | Financial Goal Tracker</title>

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

<div class="card card-auth p-4" style="width:420px">
    <h4 class="text-center mb-1">Financial Goal Tracker</h4>
    <p class="text-center text-warning mb-4">Create your account</p>

    <form id="signupForm" action="RegisterController" method="post" novalidate>

        <div class="mb-3">
            <input type="text" id="name" name="name" class="form-control" placeholder="Full Name">
            <div id="nameErr" class="small-error"></div>
        </div>

        <div class="mb-3">
            <input type="email" id="email" name="email" class="form-control" placeholder="Email">
            <div id="emailErr" class="small-error"></div>
        </div>

        <div class="mb-3">
            <input type="password" id="password" name="password" class="form-control" placeholder="Password">
            <div id="passErr" class="small-error"></div>
        </div>

        <div class="mb-3">
            <input type="password" id="confirmPassword" name="confirmPassword"
                   class="form-control" placeholder="Confirm Password">
            <div id="confirmErr" class="small-error"></div>
        </div>

        <div class="mb-3">
            <input type="text" id="phone" name="phone" class="form-control"
                   placeholder="Phone (10 digits)" maxlength="10">
            <div id="phoneErr" class="small-error"></div>
        </div>

        <button class="btn btn-warning w-100">Signup</button>

        <p class="text-center mt-3">
            Already have an account?
            <a href="login.jsp" class="text-warning text-decoration-none">Login</a>
        </p>
    </form>
</div>

</div>

<script src="javascript/index.js"></script>
</body>
</html>
