document.addEventListener("DOMContentLoaded", () => {

    /* ================= ELEMENTS ================= */

    const form        = document.getElementById("txnForm");
    const dateField   = document.getElementById("txnDate");
    const amountField = document.getElementById("txnAmount");
    const typeField   = document.getElementById("txnType");
    const descField   = document.getElementById("txnDesc");

    const dateErr     = document.getElementById("dateErr");
    const amountErr   = document.getElementById("amountErr");

    // Create description error dynamically
    const descErr = document.createElement("small");
    descErr.className = "error";
    descField.parentNode.appendChild(descErr);

    /* ================= DATE VALIDATION ================= */

    function validateDate() {
        if (!dateField.value) {
            dateErr.textContent = "Date is required";
            return false;
        }

        const selectedDate = new Date(dateField.value);
        const today = new Date();

        // Remove time part (IMPORTANT)
        selectedDate.setHours(0, 0, 0, 0);
        today.setHours(0, 0, 0, 0);

        // Allow TODAY, block FUTURE
        if (selectedDate > today) {
            dateErr.textContent = "Future date not allowed";
            return false;
        }

        dateErr.textContent = "";
        return true;
    }

    dateField.addEventListener("blur", validateDate);
    dateField.addEventListener("change", validateDate);

    /* ================= AMOUNT VALIDATION ================= */

    // Allow only numbers
    amountField.addEventListener("keydown", e => {
        if (
            !/[0-9]/.test(e.key) &&
            e.key !== "Backspace" &&
            e.key !== "Tab" &&
            e.key !== "ArrowLeft" &&
            e.key !== "ArrowRight"
        ) {
            e.preventDefault();
        }
    });

    // Validate value
    amountField.addEventListener("keyup", () => {
        if (!amountField.value || amountField.value <= 0) {
            amountErr.textContent = "Amount must be greater than 0";
        } else {
            amountErr.textContent = "";
        }
    });

    /* ================= TYPE CHANGE UX ================= */

    typeField.addEventListener("change", () => {
        if (typeField.value === "Income") {
            amountField.style.borderBottom = "2px solid green";
        } else if (typeField.value === "Expense") {
            amountField.style.borderBottom = "2px solid red";
        } else {
            amountField.style.borderBottom = "";
        }
    });

    /* ================= DESCRIPTION VALIDATION ================= */

    descField.addEventListener("blur", () => {
        if (descField.value.trim() === "") {
            descErr.textContent = "Description is required";
        } else {
            descErr.textContent = "";
        }
    });

    // UX helper (length warning)
    descField.addEventListener("keyup", () => {
        if (descField.value.length > 50) {
            descField.style.borderColor = "orange";
            descField.title = "Keep description short";
        } else {
            descField.style.borderColor = "";
            descField.title = "";
        }
    });

    /* ================= FORM SUBMIT ================= */

    form.addEventListener("submit", e => {

        let valid = true;

        if (!validateDate()) valid = false;

        if (!amountField.value || amountField.value <= 0) {
            amountErr.textContent = "Enter valid amount";
            valid = false;
        }

        if (typeField.value === "") {
            alert("Please select transaction type");
            valid = false;
        }

        if (descField.value.trim() === "") {
            descErr.textContent = "Description is required";
            valid = false;
        }

        if (!valid) {
            e.preventDefault();
            alert("Fix errors before submitting");
        }
    });

    /* ================= DELETE CONFIRM ================= */

    document.querySelectorAll(".delete-btn").forEach(btn => {
        btn.addEventListener("click", e => {
            if (!confirm("Delete this transaction?")) {
                e.preventDefault();
            }
        });
    });

    /* ================= AUTO FILTER ================= */

    const fromDate = document.getElementById("fromDate");
    if (fromDate) {
        fromDate.addEventListener("change", () => {
            fromDate.form.submit();
        });
    }

});
