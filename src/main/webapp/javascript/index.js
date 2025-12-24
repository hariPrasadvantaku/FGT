const nameField = document.getElementById("name");
const emailField = document.getElementById("email");
const passField = document.getElementById("password");
const confirmField = document.getElementById("confirmPassword");
const phoneField = document.getElementById("phone");
const form = document.getElementById("signupForm");

const nameErr = document.getElementById("nameErr");
const emailErr = document.getElementById("emailErr");
const passErr = document.getElementById("passErr");
const confirmErr = document.getElementById("confirmErr");
const phoneErr = document.getElementById("phoneErr");


nameField.addEventListener("blur", () => {
    nameErr.textContent =
        nameField.value.trim().length < 3 ? "Minimum 3 characters required" : "";
});


emailField.addEventListener("blur", () => {
    const pattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    emailErr.textContent =
        pattern.test(emailField.value) ? "" : "Invalid email format";
});


emailField.addEventListener("keyup", () => {
    const email = emailField.value.trim();
    if (email === "") return;

    fetch("CheckEmailController?email=" + encodeURIComponent(email))
        .then(res => res.text())
        .then(data => {
            emailErr.textContent = data === "exists"
                ? "Email already registered"
                : "";
        });
});


passField.addEventListener("keyup", () => {
    passErr.textContent =
        passField.value.length < 6 ? "Minimum 6 characters required" : "";
});


confirmField.addEventListener("blur", () => {
    confirmErr.textContent =
        passField.value !== confirmField.value ? "Passwords do not match" : "";
});


phoneField.addEventListener("keydown", e => {
    if (!/[0-9]/.test(e.key) && e.key !== "Backspace" && e.key !== "Tab") {
        e.preventDefault();
    }
});


form.addEventListener("submit", e => {
    if (nameErr.textContent || emailErr.textContent ||
        passErr.textContent || confirmErr.textContent || phoneErr.textContent) {
        e.preventDefault();
        alert("Please fix errors before submitting");
    }
});
