<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://www.springframework.org/tags" prefix="spring" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create Account | Bank Loan Management System</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">

    <style>
        :root {
            --primary: #0f172a;
            --secondary: #1d4ed8;
            --accent: #38bdf8;
            --muted: #64748b;
            --border: #e2e8f0;
            --card-bg: rgba(255, 255, 255, 0.97);
            --success: #16a34a;
            --danger: #dc2626;
        }

        * {
            box-sizing: border-box;
        }

        body {
            min-height: 100vh;
            margin: 0;
            font-family: "Segoe UI", system-ui, -apple-system, BlinkMacSystemFont, sans-serif;
            background:
                radial-gradient(circle at top left, rgba(56, 189, 248, 0.22), transparent 32%),
                radial-gradient(circle at bottom right, rgba(29, 78, 216, 0.35), transparent 35%),
                linear-gradient(135deg, #020617 0%, #0f172a 48%, #1e3a8a 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 18px;
            color: #0f172a;
        }

        .auth-wrapper {
            width: 100%;
            max-width: 1120px;
            min-height: 650px;
            background: rgba(255, 255, 255, 0.08);
            border: 1px solid rgba(255, 255, 255, 0.18);
            border-radius: 28px;
            overflow: hidden;
            backdrop-filter: blur(18px);
            box-shadow: 0 30px 90px rgba(0, 0, 0, 0.42);
        }

        .brand-panel {
            position: relative;
            min-height: 650px;
            padding: 42px;
            color: #fff;
            background:
                linear-gradient(145deg, rgba(15, 23, 42, 0.95), rgba(29, 78, 216, 0.88)),
                url("https://images.unsplash.com/photo-1563013544-824ae1b704d3?auto=format&fit=crop&w=1200&q=80");
            background-size: cover;
            background-position: center;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .brand-panel::after {
            content: "";
            position: absolute;
            inset: 0;
            background: linear-gradient(180deg, rgba(15, 23, 42, 0.25), rgba(15, 23, 42, 0.78));
            z-index: 0;
        }

        .brand-content,
        .feature-list {
            position: relative;
            z-index: 1;
        }

        .brand-logo {
            width: 56px;
            height: 56px;
            border-radius: 18px;
            background: rgba(255, 255, 255, 0.16);
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 22px;
            box-shadow: inset 0 0 0 1px rgba(255,255,255,0.2);
        }

        .brand-logo i {
            font-size: 1.85rem;
        }

        .brand-panel h1 {
            font-size: clamp(2rem, 4vw, 3.15rem);
            font-weight: 800;
            line-height: 1.08;
            letter-spacing: -1px;
            margin-bottom: 16px;
        }

        .brand-panel p {
            color: rgba(255, 255, 255, 0.78);
            max-width: 460px;
            font-size: 0.98rem;
            line-height: 1.65;
        }

        .feature-list {
            display: grid;
            gap: 13px;
        }

        .feature-item {
            display: flex;
            align-items: center;
            gap: 12px;
            color: rgba(255, 255, 255, 0.88);
            font-size: 0.93rem;
        }

        .feature-item span {
            width: 34px;
            height: 34px;
            border-radius: 50%;
            background: rgba(255, 255, 255, 0.14);
            display: inline-flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }

        .signup-panel {
            min-height: 650px;
            background: var(--card-bg);
            padding: 28px 34px;
            display: flex;
            align-items: center;
        }

        .signup-box {
            width: 100%;
            max-width: 500px;
            margin: 0 auto;
        }

        .signup-title {
            font-weight: 800;
            letter-spacing: -0.6px;
            color: #0f172a;
            margin-bottom: 6px;
            font-size: 1.75rem;
        }

        .signup-subtitle {
            color: var(--muted);
            font-size: 0.9rem;
            margin-bottom: 16px;
        }

        .alert {
            border: none;
            border-radius: 14px;
            font-size: 0.86rem;
        }

        .alert-danger {
            background: #fef2f2;
            color: #991b1b;
        }

        .alert-success {
            background: #ecfdf5;
            color: #166534;
        }

        .client-error {
            display: none;
            background: #fef2f2;
            color: #991b1b;
            border-radius: 14px;
            padding: 10px 12px;
            font-size: 0.83rem;
            margin-bottom: 13px;
        }

        .client-error.show {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            column-gap: 14px;
            row-gap: 10px;
        }

        .form-group {
            margin-bottom: 0;
        }

        .form-label {
            font-size: 0.78rem;
            font-weight: 700;
            color: #334155;
            margin-bottom: 5px;
        }

        .form-control {
            border: 1px solid var(--border);
            border-radius: 12px;
            padding: 10px 13px;
            font-size: 0.88rem;
            background: #fff;
            transition: all 0.2s ease;
            box-shadow: 0 6px 18px rgba(15, 23, 42, 0.04);
        }

        .form-control:focus {
            border-color: #2563eb;
            box-shadow: 0 0 0 0.22rem rgba(37, 99, 235, 0.16);
        }

        .input-with-icon {
            position: relative;
        }

        .input-with-icon .field-icon {
            position: absolute;
            left: 13px;
            top: 50%;
            transform: translateY(-50%);
            color: #64748b;
            font-size: 0.95rem;
            pointer-events: none;
        }

        .input-with-icon .form-control {
            padding-left: 38px;
        }

        .password-field .form-control {
            padding-right: 44px;
        }

        .password-toggle {
            position: absolute;
            right: 9px;
            top: 50%;
            transform: translateY(-50%);
            border: none;
            background: transparent;
            color: #64748b;
            padding: 4px 6px;
            line-height: 1;
        }

        .password-toggle:hover {
            color: #1d4ed8;
        }

        .password-requirements {
            background: #f8fafc;
            border: 1px solid var(--border);
            border-radius: 13px;
            padding: 9px 11px;
            margin: 12px 0;
        }

        .password-requirements-header {
            display: flex;
            align-items: center;
            gap: 6px;
            color: #334155;
            font-size: 0.76rem;
            font-weight: 800;
            margin-bottom: 8px;
        }

        .password-requirements-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 6px 10px;
        }

        .requirement {
            display: flex;
            align-items: center;
            gap: 6px;
            font-size: 0.74rem;
            color: #64748b;
            line-height: 1.2;
            margin: 0;
        }

        .requirement i {
            min-width: 14px;
            font-size: 0.7rem;
        }

        .requirement.met {
            color: #15803d;
        }

        .requirement.unmet {
            color: #991b1b;
        }

        .terms-box {
            display: flex;
            gap: 9px;
            align-items: flex-start;
            margin-bottom: 13px;
            color: #475569;
            font-size: 0.78rem;
            line-height: 1.4;
        }

        .terms-box input {
            margin-top: 3px;
            flex-shrink: 0;
        }

        .terms-box a {
            color: #2563eb;
            font-weight: 700;
            text-decoration: none;
        }

        .terms-box a:hover {
            text-decoration: underline;
        }

        .btn-signup {
            width: 100%;
            border: none;
            border-radius: 14px;
            padding: 11px 18px;
            font-weight: 700;
            color: #fff;
            background: linear-gradient(135deg, #1d4ed8, #0f172a);
            box-shadow: 0 14px 26px rgba(29, 78, 216, 0.32);
            transition: all 0.25s ease;
        }

        .btn-signup:hover {
            color: #fff;
            transform: translateY(-1px);
            box-shadow: 0 18px 34px rgba(29, 78, 216, 0.42);
            background: linear-gradient(135deg, #2563eb, #111827);
        }

        .btn-signup:disabled {
            opacity: 0.65;
            cursor: not-allowed;
            transform: none;
            box-shadow: none;
        }

        .secure-note {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            color: #64748b;
            font-size: 0.74rem;
            margin-top: 10px;
        }

        .footer-links {
            margin-top: 14px;
            padding-top: 13px;
            border-top: 1px solid var(--border);
            text-align: center;
        }

        .footer-links p {
            margin-bottom: 5px;
            color: #64748b;
            font-size: 0.82rem;
        }

        .footer-links a {
            color: #2563eb;
            text-decoration: none;
            font-weight: 700;
        }

        .footer-links a:hover {
            text-decoration: underline;
        }

        @media (max-width: 991px) {
            .auth-wrapper {
                max-width: 620px;
                min-height: auto;
            }

            .brand-panel {
                display: none;
            }

            .signup-panel {
                min-height: auto;
                padding: 34px 28px;
            }
        }

        @media (max-width: 600px) {
            body {
                padding: 14px;
                align-items: flex-start;
            }

            .auth-wrapper {
                border-radius: 22px;
            }

            .signup-panel {
                padding: 28px 20px;
            }

            .signup-title {
                font-size: 1.55rem;
            }

            .form-grid {
                grid-template-columns: 1fr;
                gap: 12px;
            }

            .password-requirements-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>

<body>

<div class="auth-wrapper">
    <div class="row g-0">

        <!-- Left Branding Panel -->
        <div class="col-lg-6">
            <section class="brand-panel">
                <div class="brand-content">
                    <div class="brand-logo">
                        <i class="bi bi-bank2"></i>
                    </div>

                    <h1>Start your digital loan journey</h1>
                    <p>
                        Create your secure banking profile to apply for loans, track application status,
                        and manage your repayments from one trusted portal.
                    </p>
                </div>

                <div class="feature-list">
                    <div class="feature-item">
                        <span><i class="bi bi-shield-check"></i></span>
                        Secure customer onboarding
                    </div>
                    <div class="feature-item">
                        <span><i class="bi bi-file-earmark-lock"></i></span>
                        Protected application and loan records
                    </div>
                    <div class="feature-item">
                        <span><i class="bi bi-speedometer2"></i></span>
                        Personalized customer dashboard access
                    </div>
                </div>
            </section>
        </div>

        <!-- Signup Panel -->
        <div class="col-lg-6">
            <main class="signup-panel">
                <div class="signup-box">

                    <div class="mb-3">
                        <h2 class="signup-title">Create your account</h2>
                        <p class="signup-subtitle">
                            Enter your details to register as a customer.
                        </p>
                    </div>

                    <!-- Server Error Message -->
                    <c:if test="${not empty error}">
                        <div class="alert alert-danger d-flex align-items-center py-2 mb-3" role="alert">
                            <i class="bi bi-exclamation-triangle-fill me-2"></i>
                            <span>${error}</span>
                        </div>
                    </c:if>

                    <!-- Server Success Message -->
                    <c:if test="${not empty successMessage}">
                        <div class="alert alert-success d-flex align-items-center py-2 mb-3" role="alert">
                            <i class="bi bi-check-circle-fill me-2"></i>
                            <span>${successMessage}</span>
                        </div>
                    </c:if>

                    <!-- Client Validation Error -->
                    <div class="client-error" id="clientError">
                        <i class="bi bi-exclamation-circle-fill"></i>
                        <span id="clientErrorText"></span>
                    </div>

                    <!-- Registration Form -->
                    <form action="${pageContext.request.contextPath}/register" method="POST" id="signupForm" novalidate>

                        <!-- CSRF Token -->
                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />

                        <div class="form-grid">

                            <div class="form-group">
                                <label for="fullName" class="form-label">Full Name</label>
                                <div class="input-with-icon">
                                    <i class="bi bi-person field-icon"></i>
                                    <input
                                        type="text"
                                        class="form-control"
                                        id="fullName"
                                        name="fullName"
                                        placeholder="Enter full name"
                                        autocomplete="name"
                                        minlength="3"
                                        maxlength="80"
                                        required>
                                </div>
                            </div>

                            <div class="form-group">
                                <label for="email" class="form-label">Email Address</label>
                                <div class="input-with-icon">
                                    <i class="bi bi-envelope field-icon"></i>
                                    <input
                                        type="email"
                                        class="form-control"
                                        id="email"
                                        name="email"
                                        placeholder="Enter email address"
                                        autocomplete="email"
                                        maxlength="120"
                                        required>
                                </div>
                            </div>

                            <div class="form-group">
                                <label for="username" class="form-label">Username</label>
                                <div class="input-with-icon">
                                    <i class="bi bi-person-badge field-icon"></i>
                                    <input
                                        type="text"
                                        class="form-control"
                                        id="username"
                                        name="username"
                                        placeholder="Choose username"
                                        autocomplete="username"
                                        minlength="4"
                                        maxlength="40"
                                        pattern="^[A-Za-z0-9_]{4,40}$"
                                        required>
                                </div>
                            </div>

                            <div class="form-group">
                                <label for="phone" class="form-label">Phone Number</label>
                                <div class="input-with-icon">
                                    <i class="bi bi-telephone field-icon"></i>
                                    <input
                                        type="tel"
                                        class="form-control"
                                        id="phone"
                                        name="phone"
                                        placeholder="Enter phone number"
                                        autocomplete="tel"
                                        pattern="^[0-9+\-\s()]{8,20}$"
                                        maxlength="20"
                                        required>
                                </div>
                            </div>

                            <div class="form-group">
                                <label for="password" class="form-label">Password</label>
                                <div class="input-with-icon password-field">
                                    <i class="bi bi-lock field-icon"></i>
                                    <input
                                        type="password"
                                        class="form-control"
                                        id="password"
                                        name="password"
                                        placeholder="Create password"
                                        autocomplete="new-password"
                                        required>
                                    <button
                                        type="button"
                                        class="password-toggle"
                                        onclick="togglePassword('password', 'passwordIcon')"
                                        aria-label="Show or hide password">
                                        <i id="passwordIcon" class="bi bi-eye"></i>
                                    </button>
                                </div>
                            </div>

                            <div class="form-group">
                                <label for="confirmPassword" class="form-label">Confirm Password</label>
                                <div class="input-with-icon password-field">
                                    <i class="bi bi-lock-check field-icon"></i>
                                    <input
                                        type="password"
                                        class="form-control"
                                        id="confirmPassword"
                                        name="confirmPassword"
                                        placeholder="Re-enter password"
                                        autocomplete="new-password"
                                        required>
                                    <button
                                        type="button"
                                        class="password-toggle"
                                        onclick="togglePassword('confirmPassword', 'confirmPasswordIcon')"
                                        aria-label="Show or hide confirm password">
                                        <i id="confirmPasswordIcon" class="bi bi-eye"></i>
                                    </button>
                                </div>
                            </div>

                        </div>

                        <!-- Compact Password Requirements -->
                        <div class="password-requirements" id="passwordRequirements">
                            <div class="password-requirements-header">
                                <i class="bi bi-shield-lock"></i>
                                <span>Password requirements</span>
                            </div>

                            <div class="password-requirements-grid">
                                <div class="requirement unmet" id="reqLength">
                                    <i class="bi bi-circle-fill"></i>
                                    <span>8+ characters</span>
                                </div>

                                <div class="requirement unmet" id="reqUpper">
                                    <i class="bi bi-circle-fill"></i>
                                    <span>Uppercase letter</span>
                                </div>

                                <div class="requirement unmet" id="reqLower">
                                    <i class="bi bi-circle-fill"></i>
                                    <span>Lowercase letter</span>
                                </div>

                                <div class="requirement unmet" id="reqNumber">
                                    <i class="bi bi-circle-fill"></i>
                                    <span>Number</span>
                                </div>

                                <div class="requirement unmet" id="reqSpecial">
                                    <i class="bi bi-circle-fill"></i>
                                    <span>Special character</span>
                                </div>

                                <div class="requirement unmet" id="reqMatch">
                                    <i class="bi bi-circle-fill"></i>
                                    <span>Passwords match</span>
                                </div>
                            </div>
                        </div>

                        <div class="terms-box">
                            <input type="checkbox" id="termsAccepted" name="termsAccepted" required>
                            <label for="termsAccepted">
                                I confirm that the information provided is accurate and agree to the
                                <a href="${pageContext.request.contextPath}/terms">Terms</a> and
                                <a href="${pageContext.request.contextPath}/privacy">Privacy Policy</a>.
                            </label>
                        </div>

                        <button type="submit" class="btn btn-signup" id="submitBtn">
                            <i class="bi bi-person-plus me-2"></i>
                            Create Secure Account
                        </button>

                        <div class="secure-note">
                            <i class="bi bi-lock-fill"></i>
                            <span>Your information is processed securely.</span>
                        </div>
                    </form>

                    <div class="footer-links">
                        <p>
                            Already have an account?
                            <a href="${pageContext.request.contextPath}/login">Sign in</a>
                        </p>
                        <p>
                            <a href="${pageContext.request.contextPath}/">
                                <i class="bi bi-arrow-left me-1"></i>
                                Back to Home
                            </a>
                        </p>
                    </div>

                </div>
            </main>
        </div>

    </div>
</div>

<script>
    const signupForm = document.getElementById("signupForm");

    const fullNameInput = document.getElementById("fullName");
    const emailInput = document.getElementById("email");
    const usernameInput = document.getElementById("username");
    const phoneInput = document.getElementById("phone");
    const passwordInput = document.getElementById("password");
    const confirmPasswordInput = document.getElementById("confirmPassword");
    const termsAccepted = document.getElementById("termsAccepted");

    const clientError = document.getElementById("clientError");
    const clientErrorText = document.getElementById("clientErrorText");

    const requirements = {
        length: document.getElementById("reqLength"),
        upper: document.getElementById("reqUpper"),
        lower: document.getElementById("reqLower"),
        number: document.getElementById("reqNumber"),
        special: document.getElementById("reqSpecial"),
        match: document.getElementById("reqMatch")
    };

    function togglePassword(inputId, iconId) {
        const input = document.getElementById(inputId);
        const icon = document.getElementById(iconId);

        if (input.type === "password") {
            input.type = "text";
            icon.classList.remove("bi-eye");
            icon.classList.add("bi-eye-slash");
        } else {
            input.type = "password";
            icon.classList.remove("bi-eye-slash");
            icon.classList.add("bi-eye");
        }
    }

    function updateRequirement(element, isValid) {
        const icon = element.querySelector("i");

        if (isValid) {
            element.classList.remove("unmet");
            element.classList.add("met");
            icon.className = "bi bi-check-circle-fill";
        } else {
            element.classList.remove("met");
            element.classList.add("unmet");
            icon.className = "bi bi-circle-fill";
        }
    }

    function validatePasswordRules() {
        const password = passwordInput.value;
        const confirmPassword = confirmPasswordInput.value;

        const hasLength = password.length >= 8;
        const hasUpper = /[A-Z]/.test(password);
        const hasLower = /[a-z]/.test(password);
        const hasNumber = /[0-9]/.test(password);
        const hasSpecial = /[^A-Za-z0-9]/.test(password);
        const passwordsMatch = password !== "" && password === confirmPassword;

        updateRequirement(requirements.length, hasLength);
        updateRequirement(requirements.upper, hasUpper);
        updateRequirement(requirements.lower, hasLower);
        updateRequirement(requirements.number, hasNumber);
        updateRequirement(requirements.special, hasSpecial);
        updateRequirement(requirements.match, passwordsMatch);

        return hasLength && hasUpper && hasLower && hasNumber && hasSpecial && passwordsMatch;
    }

    function showClientError(message) {
        clientErrorText.textContent = message;
        clientError.classList.add("show");
    }

    function hideClientError() {
        clientErrorText.textContent = "";
        clientError.classList.remove("show");
    }

    passwordInput.addEventListener("input", validatePasswordRules);
    confirmPasswordInput.addEventListener("input", validatePasswordRules);

    signupForm.addEventListener("submit", function (event) {
        hideClientError();

        const usernamePattern = /^[A-Za-z0-9_]{4,40}$/;
        const phonePattern = /^[0-9+\-\s()]{8,20}$/;

        if (fullNameInput.value.trim().length < 3) {
            event.preventDefault();
            showClientError("Please enter a valid full name.");
            fullNameInput.focus();
            return;
        }

        if (!emailInput.checkValidity()) {
            event.preventDefault();
            showClientError("Please enter a valid email address.");
            emailInput.focus();
            return;
        }

        if (!usernamePattern.test(usernameInput.value.trim())) {
            event.preventDefault();
            showClientError("Username must be 4 to 40 characters and can contain only letters, numbers, and underscore.");
            usernameInput.focus();
            return;
        }

        if (!phonePattern.test(phoneInput.value.trim())) {
            event.preventDefault();
            showClientError("Please enter a valid phone number.");
            phoneInput.focus();
            return;
        }

        if (!validatePasswordRules()) {
            event.preventDefault();
            showClientError("Please create a stronger password and make sure both passwords match.");
            passwordInput.focus();
            return;
        }

        if (!termsAccepted.checked) {
            event.preventDefault();
            showClientError("Please accept the terms and privacy policy to continue.");
            termsAccepted.focus();
        }
    });
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>