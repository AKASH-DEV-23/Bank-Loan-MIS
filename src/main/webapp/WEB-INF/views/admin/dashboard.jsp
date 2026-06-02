<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="../header.jsp" %>

<c:set var="totalProductsDisplay" value="${empty totalProducts ? 0 : totalProducts}" />
<c:set var="totalCustomersDisplay" value="${empty totalCustomers ? 0 : totalCustomers}" />
<c:set var="totalApplicationsDisplay" value="${empty totalApplications ? 0 : totalApplications}" />
<c:set var="approvedLoansDisplay" value="${empty approvedLoans ? 0 : approvedLoans}" />
<c:set var="pendingLoansDisplay" value="${empty pendingLoans ? 0 : pendingLoans}" />
<c:set var="totalEmployeesDisplay" value="${empty totalEmployees ? 0 : totalEmployees}" />

<style>
    .dashboard-shell {
        display: grid;
        gap: 1.5rem;
    }

    .dashboard-hero {
        position: relative;
        overflow: hidden;
        border-radius: 24px;
        padding: 28px;
        background:
            radial-gradient(circle at top right, rgba(56, 189, 248, 0.35), transparent 32%),
            linear-gradient(135deg, #0f172a 0%, #1d4ed8 55%, #0284c7 100%);
        color: #ffffff;
        box-shadow: 0 22px 50px rgba(15, 23, 42, 0.22);
    }

    .dashboard-hero::after {
        content: "";
        position: absolute;
        width: 260px;
        height: 260px;
        border-radius: 50%;
        right: -80px;
        bottom: -100px;
        background: rgba(255, 255, 255, 0.12);
    }

    .dashboard-hero-content {
        position: relative;
        z-index: 2;
        display: flex;
        justify-content: space-between;
        align-items: center;
        gap: 1.5rem;
        flex-wrap: wrap;
    }

    .dashboard-eyebrow {
        display: inline-flex;
        align-items: center;
        gap: 8px;
        padding: 7px 12px;
        border-radius: 999px;
        background: rgba(255, 255, 255, 0.14);
        color: rgba(255, 255, 255, 0.9);
        font-size: 0.78rem;
        font-weight: 800;
        margin-bottom: 14px;
    }

    .dashboard-hero h1 {
        font-size: clamp(1.8rem, 4vw, 3rem);
        font-weight: 900;
        letter-spacing: -1px;
        margin-bottom: 10px;
    }

    .dashboard-hero p {
        max-width: 720px;
        color: rgba(255, 255, 255, 0.78);
        margin-bottom: 0;
        line-height: 1.65;
        font-size: 0.96rem;
    }

    .hero-actions {
        display: flex;
        gap: 10px;
        flex-wrap: wrap;
    }

    .hero-actions .btn {
        border-radius: 13px;
        padding: 11px 16px;
        font-weight: 800;
        white-space: nowrap;
    }

    .btn-hero-light {
        background: #ffffff;
        color: #1d4ed8;
        border: none;
    }

    .btn-hero-light:hover {
        background: #eff6ff;
        color: #1e40af;
    }

    .btn-hero-outline {
        background: rgba(255, 255, 255, 0.12);
        color: #ffffff;
        border: 1px solid rgba(255, 255, 255, 0.28);
    }

    .btn-hero-outline:hover {
        background: rgba(255, 255, 255, 0.2);
        color: #ffffff;
    }

    .kpi-grid {
        display: grid;
        grid-template-columns: repeat(6, minmax(0, 1fr));
        gap: 1rem;
    }

    .kpi-card {
        position: relative;
        overflow: hidden;
        border: 1px solid #e5e7eb;
        border-radius: 20px;
        background: #ffffff;
        padding: 18px;
        box-shadow: 0 12px 28px rgba(15, 23, 42, 0.06);
        transition: all 0.25s ease;
        min-height: 150px;
    }

    .kpi-card:hover {
        transform: translateY(-4px);
        box-shadow: 0 20px 42px rgba(15, 23, 42, 0.11);
    }

    .kpi-card::after {
        content: "";
        position: absolute;
        width: 90px;
        height: 90px;
        right: -34px;
        bottom: -34px;
        border-radius: 50%;
        opacity: 0.12;
    }

    .kpi-card.employees::after {
        background: #dc2626;
    }

    .kpi-card.customers::after {
        background: #2563eb;
    }

    .kpi-card.products::after {
        background: #16a34a;
    }

    .kpi-card.applications::after {
        background: #0891b2;
    }

    .kpi-card.pending::after {
        background: #f59e0b;
    }

    .kpi-card.approved::after {
        background: #22c55e;
    }

    .kpi-top {
        display: flex;
        justify-content: space-between;
        align-items: flex-start;
        gap: 1rem;
        margin-bottom: 18px;
    }

    .kpi-label {
        font-size: 0.75rem;
        font-weight: 850;
        text-transform: uppercase;
        color: #64748b;
        letter-spacing: 0.06em;
        margin-bottom: 8px;
    }

    .kpi-value {
        font-size: 2rem;
        font-weight: 950;
        color: #0f172a;
        line-height: 1;
        margin-bottom: 0;
        letter-spacing: -0.8px;
    }

    .kpi-icon {
        width: 46px;
        height: 46px;
        border-radius: 16px;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        font-size: 1.25rem;
        flex-shrink: 0;
    }

    .kpi-footer {
        font-size: 0.78rem;
        color: #64748b;
        display: flex;
        align-items: center;
        gap: 6px;
        font-weight: 600;
    }

    .dashboard-section-grid {
        display: grid;
        grid-template-columns: 1.25fr 0.75fr;
        gap: 1.25rem;
    }

    .dashboard-card {
        background: #ffffff;
        border: 1px solid #e5e7eb;
        border-radius: 22px;
        box-shadow: 0 12px 30px rgba(15, 23, 42, 0.06);
        overflow: hidden;
    }

    .dashboard-card-header {
        padding: 18px 20px;
        border-bottom: 1px solid #e5e7eb;
        display: flex;
        align-items: center;
        justify-content: space-between;
        gap: 1rem;
        background: linear-gradient(180deg, #ffffff 0%, #f8fafc 100%);
    }

    .dashboard-card-title {
        margin-bottom: 0;
        font-size: 1rem;
        font-weight: 900;
        color: #0f172a;
        display: flex;
        align-items: center;
        gap: 8px;
    }

    .dashboard-card-subtitle {
        margin-bottom: 0;
        color: #64748b;
        font-size: 0.82rem;
        margin-top: 4px;
    }

    .dashboard-card-body {
        padding: 20px;
    }

    .quick-actions-grid {
        display: grid;
        grid-template-columns: repeat(3, minmax(0, 1fr));
        gap: 1rem;
    }

    .quick-action {
        display: flex;
        flex-direction: column;
        justify-content: space-between;
        min-height: 180px;
        padding: 18px;
        border-radius: 18px;
        border: 1px solid #e5e7eb;
        background: #ffffff;
        text-decoration: none;
        transition: all 0.25s ease;
        color: inherit;
    }

    .quick-action:hover {
        transform: translateY(-4px);
        box-shadow: 0 18px 34px rgba(15, 23, 42, 0.10);
        border-color: #cbd5e1;
    }

    .quick-action-icon {
        width: 46px;
        height: 46px;
        border-radius: 16px;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        font-size: 1.25rem;
        margin-bottom: 14px;
    }

    .quick-action-title {
        font-weight: 900;
        color: #0f172a;
        margin-bottom: 6px;
    }

    .quick-action-text {
        color: #64748b;
        font-size: 0.84rem;
        line-height: 1.5;
        margin-bottom: 16px;
    }

    .quick-action-link {
        color: #2563eb;
        font-size: 0.82rem;
        font-weight: 850;
        display: inline-flex;
        align-items: center;
        gap: 6px;
    }

    .ops-list {
        display: grid;
        gap: 14px;
    }

    .ops-item {
        display: flex;
        align-items: center;
        justify-content: space-between;
        gap: 1rem;
        padding: 14px;
        border: 1px solid #e5e7eb;
        border-radius: 16px;
        background: #f8fafc;
    }

    .ops-left {
        display: flex;
        align-items: center;
        gap: 12px;
    }

    .ops-icon {
        width: 40px;
        height: 40px;
        border-radius: 14px;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        font-size: 1.05rem;
        flex-shrink: 0;
    }

    .ops-title {
        font-size: 0.9rem;
        font-weight: 850;
        color: #0f172a;
        margin-bottom: 2px;
    }

    .ops-text {
        color: #64748b;
        font-size: 0.78rem;
    }

    .ops-count {
        font-weight: 950;
        color: #0f172a;
        font-size: 1.05rem;
        white-space: nowrap;
    }

    .health-panel {
        display: grid;
        gap: 16px;
    }

    .health-box {
        border-radius: 18px;
        padding: 18px;
        background:
            radial-gradient(circle at top right, rgba(37, 99, 235, 0.12), transparent 35%),
            #f8fafc;
        border: 1px solid #e5e7eb;
    }

    .health-label {
        font-size: 0.78rem;
        font-weight: 850;
        color: #64748b;
        text-transform: uppercase;
        letter-spacing: 0.06em;
        margin-bottom: 6px;
    }

    .health-value {
        font-size: 1.55rem;
        font-weight: 950;
        color: #0f172a;
        margin-bottom: 5px;
    }

    .health-text {
        color: #64748b;
        font-size: 0.82rem;
        margin-bottom: 0;
        line-height: 1.5;
    }

    .progress-soft {
        height: 9px;
        border-radius: 999px;
        background: #e5e7eb;
        overflow: hidden;
        margin-top: 14px;
    }

    .progress-soft-bar {
        height: 100%;
        border-radius: 999px;
        background: linear-gradient(90deg, #2563eb, #06b6d4);
        width: 70%;
    }

    .recent-table th {
        font-size: 0.75rem;
        text-transform: uppercase;
        letter-spacing: 0.05em;
        color: #64748b;
        background: #f8fafc;
        white-space: nowrap;
    }

    .recent-table td {
        vertical-align: middle;
        font-size: 0.88rem;
    }

    .status-dot {
        width: 9px;
        height: 9px;
        border-radius: 50%;
        display: inline-block;
    }

    .status-dot-success {
        background: #22c55e;
    }

    .status-dot-warning {
        background: #f59e0b;
    }

    .status-dot-info {
        background: #06b6d4;
    }

    .mini-badge {
        display: inline-flex;
        align-items: center;
        gap: 6px;
        border-radius: 999px;
        padding: 6px 10px;
        font-size: 0.75rem;
        font-weight: 850;
    }

    .system-note {
        border-radius: 18px;
        padding: 16px;
        background: #ecfeff;
        color: #155e75;
        border: 1px solid #a5f3fc;
        display: flex;
        gap: 12px;
        align-items: flex-start;
        font-size: 0.85rem;
        line-height: 1.5;
    }

    .system-note i {
        font-size: 1.1rem;
        margin-top: 1px;
    }

    @media (max-width: 1400px) {
        .kpi-grid {
            grid-template-columns: repeat(3, minmax(0, 1fr));
        }
    }

    @media (max-width: 991px) {
        .dashboard-section-grid {
            grid-template-columns: 1fr;
        }

        .quick-actions-grid {
            grid-template-columns: 1fr;
        }

        .dashboard-hero {
            padding: 24px;
        }

        .hero-actions {
            width: 100%;
        }

        .hero-actions .btn {
            flex: 1;
        }
    }

    @media (max-width: 767px) {
        .kpi-grid {
            grid-template-columns: 1fr;
        }

        .dashboard-card-header {
            align-items: flex-start;
            flex-direction: column;
        }

        .hero-actions {
            flex-direction: column;
        }

        .hero-actions .btn {
            width: 100%;
        }

        .dashboard-hero h1 {
            font-size: 1.8rem;
        }

        .dashboard-card-body {
            padding: 16px;
        }

        .quick-action {
            min-height: auto;
        }
    }
</style>

<div class="dashboard-shell">

    <!-- Hero Section -->
    <section class="dashboard-hero">
        <div class="dashboard-hero-content">
            <div>
                <div class="dashboard-eyebrow">
                    <i class="bi bi-shield-check"></i>
                    Admin Control Center
                </div>

                <h1>Welcome to Bank Loan MIS</h1>

                <p>
                    Monitor banking operations, manage employees, track loan applications,
                    review customer activity, and access operational reports from one secure dashboard.
                </p>
            </div>

            <div class="hero-actions">
                <a href="${pageContext.request.contextPath}/admin/employees/new" class="btn btn-hero-light">
                    <i class="bi bi-person-plus me-2"></i>Add Employee
                </a>

                <a href="${pageContext.request.contextPath}/reports/loans" class="btn btn-hero-outline">
                    <i class="bi bi-bar-chart me-2"></i>View Reports
                </a>
            </div>
        </div>
    </section>

    <!-- KPI Cards -->
    <section class="kpi-grid">

        <div class="kpi-card employees">
            <div class="kpi-top">
                <div>
                    <div class="kpi-label">Employees</div>
                    <h2 class="kpi-value">${totalEmployeesDisplay}</h2>
                </div>
                <div class="kpi-icon bg-danger-subtle text-danger">
                    <i class="bi bi-person-badge"></i>
                </div>
            </div>
            <div class="kpi-footer">
                <i class="bi bi-shield-lock"></i>
                Staff access accounts
            </div>
        </div>

        <div class="kpi-card customers">
            <div class="kpi-top">
                <div>
                    <div class="kpi-label">Customers</div>
                    <h2 class="kpi-value">${totalCustomersDisplay}</h2>
                </div>
                <div class="kpi-icon bg-primary-subtle text-primary">
                    <i class="bi bi-people"></i>
                </div>
            </div>
            <div class="kpi-footer">
                <i class="bi bi-person-check"></i>
                Registered profiles
            </div>
        </div>

        <div class="kpi-card products">
            <div class="kpi-top">
                <div>
                    <div class="kpi-label">Loan Products</div>
                    <h2 class="kpi-value">${totalProductsDisplay}</h2>
                </div>
                <div class="kpi-icon bg-success-subtle text-success">
                    <i class="bi bi-grid-3x3-gap"></i>
                </div>
            </div>
            <div class="kpi-footer">
                <i class="bi bi-box-seam"></i>
                Available offerings
            </div>
        </div>

        <div class="kpi-card applications">
            <div class="kpi-top">
                <div>
                    <div class="kpi-label">Applications</div>
                    <h2 class="kpi-value">${totalApplicationsDisplay}</h2>
                </div>
                <div class="kpi-icon bg-info-subtle text-info">
                    <i class="bi bi-file-earmark-text"></i>
                </div>
            </div>
            <div class="kpi-footer">
                <i class="bi bi-files"></i>
                Total loan requests
            </div>
        </div>

        <div class="kpi-card pending">
            <div class="kpi-top">
                <div>
                    <div class="kpi-label">Pending</div>
                    <h2 class="kpi-value">${pendingLoansDisplay}</h2>
                </div>
                <div class="kpi-icon bg-warning-subtle text-warning">
                    <i class="bi bi-hourglass-split"></i>
                </div>
            </div>
            <div class="kpi-footer">
                <i class="bi bi-clock-history"></i>
                Awaiting review
            </div>
        </div>

        <div class="kpi-card approved">
            <div class="kpi-top">
                <div>
                    <div class="kpi-label">Approved</div>
                    <h2 class="kpi-value">${approvedLoansDisplay}</h2>
                </div>
                <div class="kpi-icon bg-success-subtle text-success">
                    <i class="bi bi-check-circle"></i>
                </div>
            </div>
            <div class="kpi-footer">
                <i class="bi bi-patch-check"></i>
                Approved loans
            </div>
        </div>

    </section>

    <!-- Quick Actions + Health Panel -->
    <section class="dashboard-section-grid">

        <div class="dashboard-card">
            <div class="dashboard-card-header">
                <div>
                    <h3 class="dashboard-card-title">
                        <i class="bi bi-lightning-charge text-primary"></i>
                        Quick Actions
                    </h3>
                    <p class="dashboard-card-subtitle">
                        Frequently used administrative and operational shortcuts.
                    </p>
                </div>
            </div>

            <div class="dashboard-card-body">
                <div class="quick-actions-grid">

                    <a href="${pageContext.request.contextPath}/admin/employees" class="quick-action">
                        <div>
                            <div class="quick-action-icon bg-primary-subtle text-primary">
                                <i class="bi bi-person-badge"></i>
                            </div>
                            <div class="quick-action-title">Manage Employees</div>
                            <p class="quick-action-text">
                                Create, edit, activate, deactivate, or remove employee accounts.
                            </p>
                        </div>
                        <span class="quick-action-link">
                            Open Employees <i class="bi bi-arrow-right"></i>
                        </span>
                    </a>

                    <a href="${pageContext.request.contextPath}/loan-applications" class="quick-action">
                        <div>
                            <div class="quick-action-icon bg-warning-subtle text-warning">
                                <i class="bi bi-file-earmark-text"></i>
                            </div>
                            <div class="quick-action-title">Review Applications</div>
                            <p class="quick-action-text">
                                Track and review submitted loan applications across customers.
                            </p>
                        </div>
                        <span class="quick-action-link">
                            View Applications <i class="bi bi-arrow-right"></i>
                        </span>
                    </a>

                    <a href="${pageContext.request.contextPath}/loan-products" class="quick-action">
                        <div>
                            <div class="quick-action-icon bg-success-subtle text-success">
                                <i class="bi bi-grid-3x3-gap"></i>
                            </div>
                            <div class="quick-action-title">Loan Products</div>
                            <p class="quick-action-text">
                                Manage available loan products, rates, and lending options.
                            </p>
                        </div>
                        <span class="quick-action-link">
                            Manage Products <i class="bi bi-arrow-right"></i>
                        </span>
                    </a>

                </div>
            </div>
        </div>

        <div class="dashboard-card">
            <div class="dashboard-card-header">
                <div>
                    <h3 class="dashboard-card-title">
                        <i class="bi bi-activity text-success"></i>
                        Operations Health
                    </h3>
                    <p class="dashboard-card-subtitle">
                        High-level snapshot of current system workload.
                    </p>
                </div>
            </div>

            <div class="dashboard-card-body">
                <div class="health-panel">

                    <div class="health-box">
                        <div class="health-label">Application Pipeline</div>
                        <div class="health-value">${totalApplicationsDisplay}</div>
                        <p class="health-text">
                            Total loan applications recorded in the system.
                        </p>
                        <div class="progress-soft">
                            <div class="progress-soft-bar"></div>
                        </div>
                    </div>

                    <div class="ops-list">
                        <div class="ops-item">
                            <div class="ops-left">
                                <div class="ops-icon bg-warning-subtle text-warning">
                                    <i class="bi bi-hourglass-split"></i>
                                </div>
                                <div>
                                    <div class="ops-title">Pending Reviews</div>
                                    <div class="ops-text">Applications requiring attention</div>
                                </div>
                            </div>
                            <div class="ops-count">${pendingLoansDisplay}</div>
                        </div>

                        <div class="ops-item">
                            <div class="ops-left">
                                <div class="ops-icon bg-success-subtle text-success">
                                    <i class="bi bi-check-circle"></i>
                                </div>
                                <div>
                                    <div class="ops-title">Approved Loans</div>
                                    <div class="ops-text">Successfully approved requests</div>
                                </div>
                            </div>
                            <div class="ops-count">${approvedLoansDisplay}</div>
                        </div>

                        <div class="ops-item">
                            <div class="ops-left">
                                <div class="ops-icon bg-primary-subtle text-primary">
                                    <i class="bi bi-people"></i>
                                </div>
                                <div>
                                    <div class="ops-title">Customer Base</div>
                                    <div class="ops-text">Registered customers</div>
                                </div>
                            </div>
                            <div class="ops-count">${totalCustomersDisplay}</div>
                        </div>
                    </div>

                </div>
            </div>
        </div>

    </section>

    <!-- Reports + Recent Activity -->
    <section class="dashboard-section-grid">

        <div class="dashboard-card">
            <div class="dashboard-card-header">
                <div>
                    <h3 class="dashboard-card-title">
                        <i class="bi bi-bar-chart text-success"></i>
                        Reports & Insights
                    </h3>
                    <p class="dashboard-card-subtitle">
                        Access operational reports for loans, repayments, and outstanding balances.
                    </p>
                </div>

                <span class="mini-badge bg-success-subtle text-success">
                    <span class="status-dot status-dot-success"></span>
                    Reports Ready
                </span>
            </div>

            <div class="dashboard-card-body">
                <div class="row g-3">

                    <div class="col-md-4">
                        <a href="${pageContext.request.contextPath}/reports/loans" class="btn btn-success w-100 py-3">
                            <i class="bi bi-bar-chart me-2"></i>
                            Loan Report
                        </a>
                    </div>

                    <div class="col-md-4">
                        <a href="${pageContext.request.contextPath}/reports/repayments" class="btn btn-outline-success w-100 py-3">
                            <i class="bi bi-cash-stack me-2"></i>
                            Repayment Report
                        </a>
                    </div>

                    <div class="col-md-4">
                        <a href="${pageContext.request.contextPath}/reports/outstanding-loans" class="btn btn-outline-warning w-100 py-3">
                            <i class="bi bi-exclamation-circle me-2"></i>
                            Outstanding Loans
                        </a>
                    </div>

                </div>

                <div class="system-note mt-4">
                    <i class="bi bi-info-circle"></i>
                    <div>
                        Reports help administrators monitor loan performance, repayment progress,
                        pending workload, and outstanding loan exposure.
                    </div>
                </div>
            </div>
        </div>

        <div class="dashboard-card">
            <div class="dashboard-card-header">
                <div>
                    <h3 class="dashboard-card-title">
                        <i class="bi bi-compass text-primary"></i>
                        Navigation Center
                    </h3>
                    <p class="dashboard-card-subtitle">
                        Jump directly to important modules.
                    </p>
                </div>
            </div>

            <div class="dashboard-card-body">
                <div class="d-grid gap-2">
                    <a href="${pageContext.request.contextPath}/customers" class="btn btn-outline-primary text-start py-3">
                        <i class="bi bi-people me-2"></i>
                        Customer Management
                    </a>

                    <a href="${pageContext.request.contextPath}/loan-products/add" class="btn btn-outline-success text-start py-3">
                        <i class="bi bi-plus-circle me-2"></i>
                        Add Loan Product
                    </a>

                    <a href="${pageContext.request.contextPath}/repayments/outstanding" class="btn btn-outline-info text-start py-3">
                        <i class="bi bi-cash-coin me-2"></i>
                        Repayment Operations
                    </a>

                    <a href="${pageContext.request.contextPath}/admin/employees/new" class="btn btn-outline-secondary text-start py-3">
                        <i class="bi bi-person-plus me-2"></i>
                        Create Employee Account
                    </a>
                </div>
            </div>
        </div>

    </section>

</div>

<%@ include file="../footer.jsp" %>