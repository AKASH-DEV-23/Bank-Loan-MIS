<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>

<c:set var="currentUri" value="${pageContext.request.requestURI}" />

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bank Loan MIS</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">

    <style>
        :root {
            --primary-dark: #111827;
            --primary-blue: #1d4ed8;
            --primary-blue-light: #2563eb;
            --sidebar-width: 270px;
            --sidebar-bg: #0f172a;
            --sidebar-hover: rgba(255, 255, 255, 0.08);
            --sidebar-active: rgba(37, 99, 235, 0.28);
            --page-bg: #f5f7fb;
            --card-border: #e5e7eb;
            --text-muted: #6b7280;
            --danger: #dc2626;
            --success: #16a34a;
            --warning: #f59e0b;
            --info: #0891b2;
        }

        * {
            box-sizing: border-box;
        }

        html,
        body {
            max-width: 100%;
            overflow-x: hidden;
        }

        body {
            background: var(--page-bg);
            font-family: "Inter", "Segoe UI", Arial, sans-serif;
            color: #111827;
            min-height: 100vh;
            margin: 0;
        }

        body.sidebar-active {
            overflow: hidden;
        }

        .layout-wrapper {
            min-height: 100vh;
            display: flex;
            background: var(--page-bg);
        }

        /* =========================
           Sidebar
           ========================= */

        .sidebar {
            width: var(--sidebar-width);
            min-height: 100vh;
            height: 100vh;
            background:
                radial-gradient(circle at top left, rgba(37,99,235,0.28), transparent 35%),
                linear-gradient(180deg, #0f172a 0%, #111827 100%);
            color: white;
            position: fixed;
            left: 0;
            top: 0;
            bottom: 0;
            z-index: 1000;
            display: flex;
            flex-direction: column;
            border-right: 1px solid rgba(255,255,255,0.08);
            box-shadow: 12px 0 32px rgba(15, 23, 42, 0.16);
            transition: transform 0.28s ease;
        }

        .brand {
            height: 72px;
            display: flex;
            align-items: center;
            padding: 0 22px;
            border-bottom: 1px solid rgba(255,255,255,0.08);
            flex-shrink: 0;
        }

        .brand-icon {
            width: 38px;
            height: 38px;
            border-radius: 12px;
            background: linear-gradient(135deg, #2563eb, #06b6d4);
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 12px;
            box-shadow: 0 12px 28px rgba(37,99,235,0.35);
            flex-shrink: 0;
        }

        .brand-title {
            font-size: 1rem;
            font-weight: 800;
            letter-spacing: 0.2px;
            margin-bottom: 0;
            line-height: 1.2;
        }

        .brand-subtitle {
            font-size: 0.72rem;
            color: rgba(255,255,255,0.55);
            margin-bottom: 0;
            line-height: 1.2;
        }

        .sidebar-menu {
            flex: 1;
            overflow-y: auto;
            padding: 16px 12px 110px;
        }

        .sidebar-menu::-webkit-scrollbar {
            width: 6px;
        }

        .sidebar-menu::-webkit-scrollbar-track {
            background: transparent;
        }

        .sidebar-menu::-webkit-scrollbar-thumb {
            background: rgba(255,255,255,0.18);
            border-radius: 999px;
        }

        .section-label {
            color: rgba(255,255,255,0.42);
            font-size: 0.68rem;
            font-weight: 700;
            padding: 14px 12px 6px;
            letter-spacing: 1.2px;
            text-transform: uppercase;
        }

        .sidebar .nav-link {
            color: rgba(255,255,255,0.78);
            padding: 10px 12px;
            border-radius: 12px;
            margin: 3px 0;
            font-size: 0.91rem;
            display: flex;
            align-items: center;
            gap: 10px;
            transition: all 0.2s ease;
            text-decoration: none;
        }

        .sidebar .nav-link i {
            width: 20px;
            font-size: 1rem;
            opacity: 0.9;
            flex-shrink: 0;
        }

        .sidebar .nav-link:hover {
            background: var(--sidebar-hover);
            color: #fff;
            transform: translateX(2px);
        }

        .sidebar .nav-link.active {
            background: var(--sidebar-active);
            color: #fff;
            box-shadow: inset 3px 0 0 #38bdf8;
        }

        .sidebar-footer {
            position: absolute;
            bottom: 0;
            width: 100%;
            padding: 14px;
            background: rgba(15, 23, 42, 0.96);
            border-top: 1px solid rgba(255,255,255,0.08);
        }

        .user-box {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 12px;
            min-width: 0;
        }

        .user-avatar {
            width: 36px;
            height: 36px;
            border-radius: 50%;
            background: linear-gradient(135deg, #2563eb, #22c55e);
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 800;
            color: white;
            flex-shrink: 0;
        }

        .user-name {
            color: #fff;
            font-size: 0.86rem;
            font-weight: 700;
            line-height: 1.2;
            word-break: break-word;
        }

        .user-role {
            font-size: 0.68rem;
            color: rgba(255,255,255,0.55);
            margin-top: 3px;
        }

        .role-pill {
            border-radius: 999px;
            padding: 3px 8px;
            font-size: 0.62rem;
            font-weight: 800;
            letter-spacing: 0.4px;
            display: inline-flex;
            align-items: center;
        }

        .role-admin {
            background: rgba(220,38,38,0.18);
            color: #fecaca;
        }

        .role-employee {
            background: rgba(37,99,235,0.18);
            color: #bfdbfe;
        }

        .role-customer {
            background: rgba(22,163,74,0.18);
            color: #bbf7d0;
        }

        /* =========================
           Mobile Sidebar Overlay
           ========================= */

        .sidebar-overlay {
            position: fixed;
            inset: 0;
            background: rgba(15, 23, 42, 0.58);
            backdrop-filter: blur(2px);
            z-index: 998;
            opacity: 0;
            visibility: hidden;
            transition: all 0.25s ease;
        }

        .sidebar-overlay.show {
            opacity: 1;
            visibility: visible;
        }

        /* =========================
           Main Layout
           ========================= */

        .main-wrapper {
            margin-left: var(--sidebar-width);
            width: calc(100% - var(--sidebar-width));
            min-height: 100vh;
            min-width: 0;
        }

        .topbar {
            height: 72px;
            background: rgba(255,255,255,0.86);
            backdrop-filter: blur(12px);
            border-bottom: 1px solid var(--card-border);
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 28px;
            position: sticky;
            top: 0;
            z-index: 900;
        }

        .topbar-left {
            display: flex;
            align-items: center;
            gap: 14px;
            min-width: 0;
        }

        .topbar-title {
            font-size: 0.86rem;
            color: var(--text-muted);
            margin-bottom: 2px;
            line-height: 1.2;
        }

        .topbar-heading {
            font-size: 1.1rem;
            font-weight: 800;
            margin-bottom: 0;
            line-height: 1.2;
            color: #111827;
        }

        .sidebar-toggle {
            width: 44px;
            height: 44px;
            border: none;
            border-radius: 14px;
            background: #eff6ff;
            color: #1d4ed8;
            display: none;
            align-items: center;
            justify-content: center;
            font-size: 1.35rem;
            transition: all 0.2s ease;
            flex-shrink: 0;
        }

        .sidebar-toggle:hover {
            background: #dbeafe;
            color: #1e40af;
        }

        .main-content {
            padding: 28px;
            min-width: 0;
        }

        /* =========================
           Common UI Styles
           ========================= */

        .page-title {
            font-size: 1.7rem;
            font-weight: 850;
            letter-spacing: -0.5px;
            margin-bottom: 4px;
        }

        .page-subtitle {
            color: var(--text-muted);
            font-size: 0.94rem;
            margin-bottom: 0;
        }

        .card {
            border: 1px solid var(--card-border);
            border-radius: 18px;
            box-shadow: 0 10px 26px rgba(15, 23, 42, 0.06);
        }

        .card-header {
            background: #fff;
            color: #111827;
            border-bottom: 1px solid var(--card-border);
            border-radius: 18px 18px 0 0 !important;
            padding: 16px 18px;
            font-weight: 800;
        }

        .stat-card {
            overflow: hidden;
            position: relative;
            transition: all 0.22s ease;
        }

        .stat-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 18px 36px rgba(15, 23, 42, 0.10);
        }

        .stat-icon {
            width: 48px;
            height: 48px;
            border-radius: 16px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.35rem;
        }

        .stat-value {
            font-size: 1.85rem;
            font-weight: 900;
            letter-spacing: -0.7px;
            margin-bottom: 0;
        }

        .stat-label {
            color: var(--text-muted);
            font-size: 0.86rem;
            margin-bottom: 0;
        }

        .action-card .btn {
            border-radius: 11px;
            font-weight: 700;
            padding-top: 9px;
            padding-bottom: 9px;
        }

        .btn {
            border-radius: 10px;
            font-weight: 700;
        }

        .table {
            vertical-align: middle;
        }

        .table thead th {
            background: #f8fafc;
            color: #475569;
            font-size: 0.78rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            border-bottom: 1px solid var(--card-border);
            padding: 14px;
        }

        .table tbody td {
            padding: 14px;
            border-color: #eef2f7;
        }

        .badge {
            border-radius: 999px;
            padding: 6px 10px;
            font-weight: 800;
        }

        .form-control,
        .form-select {
            border-radius: 11px;
            border-color: #d1d5db;
            padding: 10px 12px;
        }

        .form-control:focus,
        .form-select:focus {
            border-color: #2563eb;
            box-shadow: 0 0 0 0.22rem rgba(37,99,235,0.12);
        }

        .employee-avatar {
            width: 38px;
            height: 38px;
            border-radius: 13px;
            background: linear-gradient(135deg, #2563eb, #06b6d4);
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 900;
        }

        .table-responsive {
            width: 100%;
            overflow-x: auto;
        }

        /* =========================
           Custom Notification Alert
           ========================= */

        .app-alert {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 14px;
            border: none;
            border-radius: 16px;
            padding: 16px 18px;
            margin-bottom: 24px;
            box-shadow: 0 12px 26px rgba(15, 23, 42, 0.08);
            animation: slideDownFade 0.25s ease;
        }

        .app-alert-content {
            display: flex;
            align-items: center;
            gap: 10px;
            font-weight: 600;
            line-height: 1.4;
        }

        .app-alert-icon {
            font-size: 1.15rem;
            flex-shrink: 0;
        }

        .app-alert-close {
            width: 34px;
            height: 34px;
            border-radius: 10px;
            border: none;
            background: rgba(255, 255, 255, 0.45);
            color: #111827;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-size: 1.35rem;
            line-height: 1;
            transition: all 0.2s ease;
            flex-shrink: 0;
        }

        .app-alert-close:hover {
            background: rgba(255, 255, 255, 0.8);
            transform: scale(1.04);
        }

        .app-alert-success {
            background: #d1fae5;
            color: #065f46;
        }

        .app-alert-danger {
            background: #fee2e2;
            color: #991b1b;
        }

        .app-alert-warning {
            background: #fef3c7;
            color: #92400e;
        }

        .app-alert-info {
            background: #cffafe;
            color: #155e75;
        }

        .app-alert.hide-alert {
            opacity: 0;
            transform: translateY(-8px);
            transition: all 0.22s ease;
        }

        @keyframes slideDownFade {
            from {
                opacity: 0;
                transform: translateY(-8px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* =========================
           Responsive
           ========================= */

        @media (max-width: 991px) {
            .layout-wrapper {
                display: block;
            }

            .sidebar {
                width: 280px;
                max-width: 86vw;
                transform: translateX(-105%);
                z-index: 999;
                box-shadow: 18px 0 45px rgba(15, 23, 42, 0.28);
            }

            .sidebar.sidebar-open {
                transform: translateX(0);
            }

            .sidebar-menu {
                padding-bottom: 130px;
            }

            .sidebar-footer {
                position: absolute;
                bottom: 0;
                left: 0;
            }

            .main-wrapper {
                margin-left: 0;
                width: 100%;
            }

            .topbar {
                height: 70px;
                padding: 0 18px;
            }

            .sidebar-toggle {
                display: inline-flex;
            }

            .main-content {
                padding: 20px;
            }
        }

        @media (max-width: 576px) {
            .sidebar {
                width: 265px;
                max-width: 88vw;
            }

            .brand {
                height: 68px;
                padding: 0 16px;
            }

            .brand-icon {
                width: 36px;
                height: 36px;
                border-radius: 12px;
            }

            .brand-title {
                font-size: 0.95rem;
            }

            .brand-subtitle {
                font-size: 0.68rem;
            }

            .topbar {
                height: 66px;
                padding: 0 14px;
            }

            .topbar-title {
                font-size: 0.74rem;
            }

            .topbar-heading {
                font-size: 0.95rem;
            }

            .main-content {
                padding: 14px;
            }

            .sidebar-toggle {
                width: 42px;
                height: 42px;
                border-radius: 13px;
                font-size: 1.25rem;
            }

            .app-alert {
                padding: 14px;
                align-items: flex-start;
            }

            .app-alert-content {
                align-items: flex-start;
                font-size: 0.9rem;
            }
        }
    </style>
</head>

<body>
<div class="layout-wrapper">

    <div class="sidebar-overlay" id="sidebarOverlay"></div>

    <aside class="sidebar" id="appSidebar">
        <div class="brand">
            <div class="brand-icon">
                <i class="bi bi-bank2"></i>
            </div>
            <div>
                <p class="brand-title">Bank Loan MIS</p>
                <p class="brand-subtitle">Management Console</p>
            </div>
        </div>

        <div class="sidebar-menu">

            <sec:authorize access="hasRole('ADMIN')">
                <nav class="nav flex-column">
                    <div class="section-label">Main</div>

                    <a class="nav-link ${fn:contains(currentUri, '/admin/dashboard') ? 'active' : ''}"
                       href="${pageContext.request.contextPath}/admin/dashboard">
                        <i class="bi bi-speedometer2"></i>Dashboard
                    </a>

                    <div class="section-label">Administration</div>

                    <a class="nav-link ${fn:contains(currentUri, '/admin/employees') ? 'active' : ''}"
                       href="${pageContext.request.contextPath}/admin/employees">
                        <i class="bi bi-person-badge"></i>Employees
                    </a>

                    <div class="section-label">Loan Operations</div>

                    <a class="nav-link ${fn:contains(currentUri, '/customers') ? 'active' : ''}"
                       href="${pageContext.request.contextPath}/customers">
                        <i class="bi bi-people"></i>Customers
                    </a>

                    <a class="nav-link ${fn:contains(currentUri, '/loan-products') ? 'active' : ''}"
                       href="${pageContext.request.contextPath}/loan-products">
                        <i class="bi bi-grid-3x3-gap"></i>Loan Products
                    </a>

                    <a class="nav-link ${fn:contains(currentUri, '/loan-applications') ? 'active' : ''}"
                       href="${pageContext.request.contextPath}/loan-applications">
                        <i class="bi bi-file-earmark-text"></i>Applications
                    </a>

                   <a class="nav-link ${fn:contains(currentUri, '/repayments') ? 'active' : ''}"
                      href="${pageContext.request.contextPath}/loan-applications?status=APPROVED">
                       <i class="bi bi-cash-coin"></i>Repayments
                   </a>

                    <div class="section-label">Reports</div>

                    <a class="nav-link ${fn:contains(currentUri, '/reports/loans') ? 'active' : ''}"
                       href="${pageContext.request.contextPath}/reports/loans">
                        <i class="bi bi-bar-chart"></i>Loan Report
                    </a>

                    <a class="nav-link ${fn:contains(currentUri, '/reports/repayments') ? 'active' : ''}"
                       href="${pageContext.request.contextPath}/reports/repayments">
                        <i class="bi bi-cash-stack"></i>Repayment Report
                    </a>

                    <a class="nav-link ${fn:contains(currentUri, '/reports/outstanding-loans') ? 'active' : ''}"
                       href="${pageContext.request.contextPath}/reports/outstanding-loans">
                        <i class="bi bi-exclamation-circle"></i>Outstanding
                    </a>
                </nav>
            </sec:authorize>

            <sec:authorize access="hasRole('EMPLOYEE')">
                <nav class="nav flex-column">
                    <div class="section-label">Main</div>

                    <a class="nav-link ${fn:contains(currentUri, '/employee/dashboard') ? 'active' : ''}"
                       href="${pageContext.request.contextPath}/employee/dashboard">
                        <i class="bi bi-speedometer2"></i>Dashboard
                    </a>

                    <div class="section-label">My Work</div>

                    <a class="nav-link ${fn:contains(currentUri, '/customers') ? 'active' : ''}"
                       href="${pageContext.request.contextPath}/customers">
                        <i class="bi bi-people"></i>Customers
                    </a>

                    <a class="nav-link ${fn:contains(currentUri, '/customers/register') ? 'active' : ''}"
                       href="${pageContext.request.contextPath}/customers/register">
                        <i class="bi bi-person-plus"></i>Register Customer
                    </a>

                    <a class="nav-link ${fn:contains(currentUri, '/loan-applications') ? 'active' : ''}"
                       href="${pageContext.request.contextPath}/loan-applications">
                        <i class="bi bi-file-earmark-text"></i>Applications
                    </a>

                    <a class="nav-link ${fn:contains(currentUri, '/loan-applications/apply') ? 'active' : ''}"
                       href="${pageContext.request.contextPath}/loan-applications/apply">
                        <i class="bi bi-file-earmark-plus"></i>New Application
                    </a>

                    <a class="nav-link ${fn:contains(currentUri, '/loan-products') ? 'active' : ''}"
                       href="${pageContext.request.contextPath}/loan-products">
                        <i class="bi bi-grid-3x3-gap"></i>Loan Products
                    </a>
                </nav>
            </sec:authorize>

            <sec:authorize access="hasRole('CUSTOMER')">
                <nav class="nav flex-column">
                    <div class="section-label">My Portal</div>

                    <a class="nav-link ${fn:contains(currentUri, '/my-loans/dashboard') ? 'active' : ''}"
                       href="${pageContext.request.contextPath}/my-loans/dashboard">
                        <i class="bi bi-speedometer2"></i>My Dashboard
                    </a>

                    <a class="nav-link ${fn:contains(currentUri, '/my-loans/applications') ? 'active' : ''}"
                       href="${pageContext.request.contextPath}/my-loans/applications">
                        <i class="bi bi-file-earmark-text"></i>My Applications
                    </a>

                    <a class="nav-link ${fn:contains(currentUri, '/my-loans/apply') ? 'active' : ''}"
                       href="${pageContext.request.contextPath}/my-loans/apply">
                        <i class="bi bi-file-earmark-plus"></i>Apply for Loan
                    </a>

                    <a class="nav-link ${fn:contains(currentUri, '/my-loans/profile') ? 'active' : ''}"
                       href="${pageContext.request.contextPath}/my-loans/profile">
                        <i class="bi bi-person-circle"></i>My Profile
                    </a>
                </nav>
            </sec:authorize>

        </div>

        <div class="sidebar-footer">
            <sec:authentication property="name" var="loggedUser" />

            <div class="user-box">
                <div class="user-avatar">
                    <i class="bi bi-person-fill"></i>
                </div>

                <div class="flex-grow-1">
                    <div class="user-name">${loggedUser}</div>

                    <div class="user-role">
                        <sec:authorize access="hasRole('ADMIN')">
                            <span class="role-pill role-admin">ADMIN</span>
                        </sec:authorize>

                        <sec:authorize access="hasRole('EMPLOYEE')">
                            <span class="role-pill role-employee">EMPLOYEE</span>
                        </sec:authorize>

                        <sec:authorize access="hasRole('CUSTOMER')">
                            <span class="role-pill role-customer">CUSTOMER</span>
                        </sec:authorize>
                    </div>
                </div>
            </div>

            <form method="post" action="${pageContext.request.contextPath}/logout">
                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />

                <button type="submit" class="btn btn-outline-light btn-sm w-100">
                    <i class="bi bi-box-arrow-right me-1"></i>Logout
                </button>
            </form>
        </div>
    </aside>

    <main class="main-wrapper">
        <div class="topbar">
            <div class="topbar-left">
                <button type="button" class="sidebar-toggle" id="sidebarToggle" aria-label="Open menu">
                    <i class="bi bi-list"></i>
                </button>

                <div>
                    <div class="topbar-title">Secure Banking Operations</div>
                    <p class="topbar-heading">Loan Management Console</p>
                </div>
            </div>

            <div class="d-none d-md-flex align-items-center gap-2 text-muted small">
                <i class="bi bi-shield-check text-success"></i>
                Authenticated Session
            </div>
        </div>

        <div class="main-content">

            <c:if test="${not empty success}">
                <div class="app-alert app-alert-success js-app-alert" role="alert">
                    <div class="app-alert-content">
                        <i class="bi bi-check-circle app-alert-icon"></i>
                        <span>${success}</span>
                    </div>

                    <button type="button" class="app-alert-close js-alert-close" aria-label="Close notification">
                        <i class="bi bi-x"></i>
                    </button>
                </div>
            </c:if>

            <c:if test="${not empty error}">
                <div class="app-alert app-alert-danger js-app-alert" role="alert">
                    <div class="app-alert-content">
                        <i class="bi bi-exclamation-triangle app-alert-icon"></i>
                        <span>${error}</span>
                    </div>

                    <button type="button" class="app-alert-close js-alert-close" aria-label="Close notification">
                        <i class="bi bi-x"></i>
                    </button>
                </div>
            </c:if>

            <c:if test="${not empty warning}">
                <div class="app-alert app-alert-warning js-app-alert" role="alert">
                    <div class="app-alert-content">
                        <i class="bi bi-exclamation-circle app-alert-icon"></i>
                        <span>${warning}</span>
                    </div>

                    <button type="button" class="app-alert-close js-alert-close" aria-label="Close notification">
                        <i class="bi bi-x"></i>
                    </button>
                </div>
            </c:if>

            <c:if test="${not empty info}">
                <div class="app-alert app-alert-info js-app-alert" role="alert">
                    <div class="app-alert-content">
                        <i class="bi bi-info-circle app-alert-icon"></i>
                        <span>${info}</span>
                    </div>

                    <button type="button" class="app-alert-close js-alert-close" aria-label="Close notification">
                        <i class="bi bi-x"></i>
                    </button>
                </div>
            </c:if>

            <script>
                document.addEventListener("DOMContentLoaded", function () {
                    const closeButtons = document.querySelectorAll(".js-alert-close");

                    closeButtons.forEach(function (button) {
                        button.addEventListener("click", function () {
                            const alertBox = button.closest(".js-app-alert");

                            if (alertBox) {
                                alertBox.classList.add("hide-alert");

                                setTimeout(function () {
                                    alertBox.remove();
                                }, 220);
                            }
                        });
                    });

                    const alertBoxes = document.querySelectorAll(".js-app-alert");

                    alertBoxes.forEach(function (alertBox) {
                        setTimeout(function () {
                            if (alertBox && document.body.contains(alertBox)) {
                                alertBox.classList.add("hide-alert");

                                setTimeout(function () {
                                    alertBox.remove();
                                }, 220);
                            }
                        }, 5000);
                    });

                    const sidebar = document.getElementById("appSidebar");
                    const toggle = document.getElementById("sidebarToggle");
                    const overlay = document.getElementById("sidebarOverlay");

                    if (!sidebar || !toggle || !overlay) {
                        return;
                    }

                    function openSidebar() {
                        sidebar.classList.add("sidebar-open");
                        overlay.classList.add("show");
                        document.body.classList.add("sidebar-active");
                        toggle.setAttribute("aria-label", "Close menu");
                    }

                    function closeSidebar() {
                        sidebar.classList.remove("sidebar-open");
                        overlay.classList.remove("show");
                        document.body.classList.remove("sidebar-active");
                        toggle.setAttribute("aria-label", "Open menu");
                    }

                    toggle.addEventListener("click", function () {
                        if (sidebar.classList.contains("sidebar-open")) {
                            closeSidebar();
                        } else {
                            openSidebar();
                        }
                    });

                    overlay.addEventListener("click", closeSidebar);

                    document.addEventListener("keydown", function (event) {
                        if (event.key === "Escape") {
                            closeSidebar();
                        }
                    });

                    const sidebarLinks = sidebar.querySelectorAll(".nav-link");

                    sidebarLinks.forEach(function (link) {
                        link.addEventListener("click", function () {
                            if (window.innerWidth <= 991) {
                                closeSidebar();
                            }
                        });
                    });

                    window.addEventListener("resize", function () {
                        if (window.innerWidth > 991) {
                            closeSidebar();
                        }
                    });
                });
            </script>