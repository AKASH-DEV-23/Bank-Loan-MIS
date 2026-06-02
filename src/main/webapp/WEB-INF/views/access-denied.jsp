<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Access Denied - Bank Loan MIS</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">

    <style>
        body {
            min-height: 100vh;
            background:
                radial-gradient(circle at top left, rgba(37,99,235,0.35), transparent 35%),
                linear-gradient(135deg, #0f172a, #111827);
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: "Inter", "Segoe UI", Arial, sans-serif;
        }

        .denied-card {
            width: min(92%, 520px);
            background: rgba(255,255,255,0.96);
            border-radius: 24px;
            padding: 42px;
            text-align: center;
            box-shadow: 0 30px 80px rgba(0,0,0,0.28);
        }

        .icon-box {
            width: 86px;
            height: 86px;
            margin: 0 auto 22px;
            border-radius: 24px;
            background: #fee2e2;
            color: #dc2626;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2.5rem;
        }

        .btn {
            border-radius: 12px;
            font-weight: 700;
            padding: 10px 18px;
        }
    </style>
</head>

<body>
<div class="denied-card">
    <div class="icon-box">
        <i class="bi bi-shield-lock"></i>
    </div>

    <h1 class="fw-bold mb-2">Access Denied</h1>
    <p class="text-muted mb-4">
        You do not have permission to access this page. Please return to your authorized dashboard.
    </p>

    <sec:authorize access="hasRole('ADMIN')">
        <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-primary">
            <i class="bi bi-arrow-left me-2"></i>Back to Admin Dashboard
        </a>
    </sec:authorize>

    <sec:authorize access="hasRole('EMPLOYEE')">
        <a href="${pageContext.request.contextPath}/employee/dashboard" class="btn btn-primary">
            <i class="bi bi-arrow-left me-2"></i>Back to Employee Dashboard
        </a>
    </sec:authorize>

    <sec:authorize access="hasRole('CUSTOMER')">
        <a href="${pageContext.request.contextPath}/my-loans/dashboard" class="btn btn-primary">
            <i class="bi bi-arrow-left me-2"></i>Back to My Portal
        </a>
    </sec:authorize>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>