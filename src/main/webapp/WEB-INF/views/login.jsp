<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login | Bank Loan Management System</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">

    <style>
        :root {
            --primary: #0f172a;
            --secondary: #1d4ed8;
            --accent: #38bdf8;
            --muted: #64748b;
            --card-bg: rgba(255, 255, 255, 0.97);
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
            padding: 24px;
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
            background:
                linear-gradient(145deg, rgba(15, 23, 42, 0.95), rgba(29, 78, 216, 0.88)),
                url("https://images.unsplash.com/photo-1563013544-824ae1b704d3?auto=format&fit=crop&w=1200&q=80");
            background-size: cover;
            background-position: center;
            color: #fff;
            padding: 48px;
            min-height: 650px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .brand-panel::after {
            content: "";
            position: absolute;
            inset: 0;
            background: linear-gradient(180deg, rgba(15, 23, 42, 0.25), rgba(15, 23, 42, 0.75));
            z-index: 0;
        }

        .brand-content,
        .feature-list {
            position: relative;
            z-index: 1;
        }

        .brand-logo {
            width: 58px;
            height: 58px;
            border-radius: 18px;
            background: rgba(255, 255, 255, 0.16);
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 24px;
            box-shadow: inset 0 0 0 1px rgba(255,255,255,0.2);
        }

        .brand-logo i {
            font-size: 1.9rem;
        }

        .brand-panel h1 {
            font-size: clamp(2rem, 4vw, 3.4rem);
            font-weight: 800;
            line-height: 1.08;
            letter-spacing: -1px;
            margin-bottom: 18px;
        }

        .brand-panel p {
            color: rgba(255, 255, 255, 0.78);
            max-width: 460px;
            font-size: 1rem;
            line-height: 1.7;
        }

        .feature-list {
            display: grid;
            gap: 14px;
        }

        .feature-item {
            display: flex;
            align-items: center;
            gap: 12px;
            color: rgba(255, 255, 255, 0.88);
            font-size: 0.95rem;
        }

        .feature-item span {
            width: 34px;
            height: 34px;
            border-radius: 50%;
            background: rgba(255, 255, 255, 0.14);
            display: inline-flex;
            align-items: center;
            justify-content: center;
        }

        .login-panel {
            background: var(--card-bg);
            padding: 48px;
            min-height: 650px;
            display: flex;
            align-items: center;
        }

        .login-box {
            width: 100%;
            max-width: 430px;
            margin: 0 auto;
        }

        .login-title {
            font-weight: 800;
            letter-spacing: -0.6px;
            color: #0f172a;
            margin-bottom: 8px;
        }

        .login-subtitle {
            color: var(--muted);
            font-size: 0.95rem;
            margin-bottom: 28px;
        }

        .alert {
            border: none;
            border-radius: 14px;
            font-size: 0.9rem;
        }

        .alert-danger {
            background: #fef2f2;
            color: #991b1b;
        }

        .alert-success {
            background: #ecfdf5;
            color: #166534;
        }

        .form-label {
            font-size: 0.85rem;
            font-weight: 700;
            color: #334155;
            margin-bottom: 8px;
        }

        .input-group {
            border-radius: 14px;
            box-shadow: 0 8px 24px rgba(15, 23, 42, 0.06);
        }

        .input-group-text {
            border: 1px solid #e2e8f0;
            background: #f8fafc;
            color: #64748b;
            border-radius: 14px 0 0 14px;
            padding-left: 16px;
            padding-right: 14px;
        }

        .form-control {
            border: 1px solid #e2e8f0;
            padding: 13px 14px;
            font-size: 0.95rem;
            border-radius: 0 14px 14px 0;
        }

        .form-control:focus {
            border-color: #2563eb;
            box-shadow: 0 0 0 0.22rem rgba(37, 99, 235, 0.18);
        }

        .password-input {
            border-radius: 0;
        }

        .password-toggle {
            border: 1px solid #e2e8f0;
            border-left: 0;
            background: #fff;
            color: #64748b;
            border-radius: 0 14px 14px 0;
        }

        .password-toggle:hover {
            color: #1d4ed8;
            background: #f8fafc;
        }

        .forgot-link {
            font-size: 0.85rem;
            color: #2563eb;
            text-decoration: none;
            font-weight: 600;
        }

        .forgot-link:hover {
            text-decoration: underline;
        }

        .btn-login {
            width: 100%;
            border: none;
            border-radius: 14px;
            padding: 13px 18px;
            font-weight: 700;
            color: #fff;
            background: linear-gradient(135deg, #1d4ed8, #0f172a);
            box-shadow: 0 14px 26px rgba(29, 78, 216, 0.32);
            transition: all 0.25s ease;
        }

        .btn-login:hover {
            color: #fff;
            transform: translateY(-1px);
            box-shadow: 0 18px 34px rgba(29, 78, 216, 0.42);
            background: linear-gradient(135deg, #2563eb, #111827);
        }

        .secure-note {
            display: flex;
            align-items: center;
            gap: 8px;
            color: #64748b;
            font-size: 0.8rem;
            margin-top: 16px;
            justify-content: center;
        }

        .footer-links {
            margin-top: 32px;
            padding-top: 22px;
            border-top: 1px solid #e2e8f0;
            text-align: center;
        }

        .footer-links p {
            margin-bottom: 8px;
            color: #64748b;
            font-size: 0.88rem;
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
                max-width: 560px;
            }

            .brand-panel {
                display: none;
            }

            .login-panel {
                min-height: auto;
                padding: 42px 28px;
            }
        }

        @media (max-width: 480px) {
            body {
                padding: 14px;
            }

            .auth-wrapper {
                border-radius: 22px;
            }

            .login-panel {
                padding: 34px 20px;
            }

            .login-title {
                font-size: 1.65rem;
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

                    <h1>Smarter Loan Management for Modern Banking</h1>
                    <p>
                        Manage loan applications, customer profiles, approvals, repayments,
                        and employee workflows through a secure digital banking portal.
                    </p>
                </div>

                <div class="feature-list">
                    <div class="feature-item">
                        <span><i class="bi bi-shield-check"></i></span>
                        Secure authentication with role-based access
                    </div>
                    <div class="feature-item">
                        <span><i class="bi bi-graph-up-arrow"></i></span>
                        Track applications and repayment status in real time
                    </div>
                    <div class="feature-item">
                        <span><i class="bi bi-people"></i></span>
                        Dedicated dashboards for Admin, Employee, and Customer
                    </div>
                </div>
            </section>
        </div>

        <!-- Login Panel -->
        <div class="col-lg-6">
            <main class="login-panel">
                <div class="login-box">

                    <div class="mb-4">
                        <h2 class="login-title">Welcome back</h2>
                        <p class="login-subtitle">
                            Sign in to continue to your Bank Loan Management dashboard.
                        </p>
                    </div>

                    <c:if test="${param.error != null}">
                        <div class="alert alert-danger d-flex align-items-center py-3 mb-3">
                            <i class="bi bi-exclamation-triangle-fill me-2"></i>
                            <span>Invalid username or password. Please try again.</span>
                        </div>
                    </c:if>

                    <c:if test="${param.logout != null}">
                        <div class="alert alert-success d-flex align-items-center py-3 mb-3">
                            <i class="bi bi-check-circle-fill me-2"></i>
                            <span>You have been logged out successfully.</span>
                        </div>
                    </c:if>

                    <form method="post" action="${pageContext.request.contextPath}/login">

                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />

                        <div class="mb-3">
                            <label for="username" class="form-label">Username</label>
                            <div class="input-group">
                                <span class="input-group-text">
                                    <i class="bi bi-person"></i>
                                </span>
                                <input
                                    type="text"
                                    id="username"
                                    name="username"
                                    class="form-control"
                                    placeholder="Enter your username"
                                    autocomplete="username"
                                    required
                                    autofocus>
                            </div>
                        </div>

                        <div class="mb-2">
                            <div class="d-flex justify-content-between align-items-center">
                                <label for="password" class="form-label">Password</label>
                                <a href="${pageContext.request.contextPath}/forgot-password" class="forgot-link">
                                    Forgot password?
                                </a>
                            </div>

                            <div class="input-group">
                                <span class="input-group-text">
                                    <i class="bi bi-lock"></i>
                                </span>
                                <input
                                    type="password"
                                    id="password"
                                    name="password"
                                    class="form-control password-input"
                                    placeholder="Enter your password"
                                    autocomplete="current-password"
                                    required>
                                <button
                                    class="btn password-toggle"
                                    type="button"
                                    onclick="togglePassword()"
                                    aria-label="Show or hide password">
                                    <i id="toggleIcon" class="bi bi-eye"></i>
                                </button>
                            </div>
                        </div>

                        <button type="submit" class="btn btn-login mt-4">
                            <i class="bi bi-box-arrow-in-right me-2"></i>
                            Sign In Securely
                        </button>

                        <div class="secure-note">
                            <i class="bi bi-lock-fill"></i>
                            <span>Your session is protected with secure authentication.</span>
                        </div>
                    </form>

                    <!-- Signup and Home Links -->
                    <div class="footer-links">
                        <p>
                            New customer?
                            <a href="${pageContext.request.contextPath}/signup">Create an account</a>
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
    function togglePassword() {
        const passwordInput = document.getElementById("password");
        const toggleIcon = document.getElementById("toggleIcon");

        if (passwordInput.type === "password") {
            passwordInput.type = "text";
            toggleIcon.classList.remove("bi-eye");
            toggleIcon.classList.add("bi-eye-slash");
        } else {
            passwordInput.type = "password";
            toggleIcon.classList.remove("bi-eye-slash");
            toggleIcon.classList.add("bi-eye");
        }
    }
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>