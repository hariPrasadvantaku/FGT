const form = document.getElementById("loginForm");

const email = document.getElementById("loginEmail");
const password = document.getElementById("loginPassword");

const emailErr = document.getElementById("loginEmailErr");
const passErr = document.getElementById("loginPassErr");


email.addEventListener("blur", () => {
    emailErr.textContent =
        email.value.trim() === "" ? "Email is required" : "";
});


password.addEventListener("blur", () => {
    passErr.textContent =
        password.value.trim() === "" ? "Password is required" : "";
});

form.addEventListener("submit", (e) => {

    emailErr.textContent = "";
    passErr.textContent = "";

    let valid = true;

    if (email.value.trim() === "") {
        emailErr.textContent = "Email is required";
        valid = false;
    }

    if (password.value.trim() === "") {
        passErr.textContent = "Password is required";
        valid = false;
    }

    if (!valid) {
        e.preventDefault();
    }
});
