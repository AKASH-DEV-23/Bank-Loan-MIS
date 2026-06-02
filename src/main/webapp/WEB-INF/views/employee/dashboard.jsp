<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ include file="../header.jsp" %>

<style>
    .employee-dashboard {
        display: grid;
        gap: 1.5rem;
    }

    .employee-hero {
        position: relative;
        overflow: hidden;
        border-radius: 24px;
        padding: 28px;
        background:
            radial-gradient(circle at top right, rgba(34, 197, 94, 0.25), transparent 34%),
            radial-gradient(circle at bottom left, rgba(59, 130, 246, 0.28), transparent 32%),
            linear-gradient(135deg, #0f172a 0%, #1d4ed8 58%, #0891b2 100%);
        color: #ffffff;
        box-shadow: 0 22px 50px rgba(15, 23, 42, 0.22);
    }

    .employee-hero::after {
        content: "";
        position: absolute;
        width: 260px;
        height: 260px;
        right: -90px;
        bottom: -110px;
        border-radius: 50%;
        background: rgba(255, 255, 255, 0.12);
    }

    .employee-hero-content {
        position: relative;
        z-index: 2;
        display: flex;
        justify-content: space-between;
        align-items: center;
        gap: 1.5rem;
        flex-wrap: wrap;
    }

    .employee-eyebrow {
        display: inline-flex;
        align-items: center;
        gap: 8px;
        padding: 7px 12px;
        border-radius: 999px;
        background: rgba(255, 255, 255, 0.14);
        color: rgba(255, 255, 255, 0.92);
        font-size: 0.78rem;
        font-weight: 900;
        margin-bottom: 14px;
    }

    .employee-hero h1 {
        font-size: clamp(1.8rem, 4vw, 2.8rem);
        font-weight: 950;
        letter-spacing: -1px;
        margin-bottom: 10px;
    }

    .employee-hero p {
        max-width: 720px;
        color: rgba(255, 255, 255, 0.78);
        margin-bottom: 0;
        line-height: 1.65;
        font-size: 0.96rem;
    }

    .employee-hero-actions {
        display: flex;
        gap: 10px;
        flex-wrap: wrap;
    }

    .employee-hero-actions .btn {
        border-radius: 13px;
        padding: 11px 16px;
        font-weight: 850;
        white-space: nowrap;
    }

    .btn-employee-light {
        background: #ffffff;
        color: #1d4ed8;
        border: none;
    }

    .btn-employee-light:hover {
        background: #eff6ff;
        color: #1e40af;
    }

    .btn-employee-outline {
        background: rgba(255, 255, 255, 0.12);
        color: #ffffff;
        border: 1px solid rgba(255, 255, 255, 0.28);
    }

    .btn-employee-outline:hover {
        background: rgba(255, 255, 255, 0.2);
        color: #ffffff;
    }

    .employee-kpi-grid {
        display: grid;
        grid-template-columns: repeat(4, minmax(0, 1fr));
        gap: 1rem;
    }

    .employee-kpi-card {
        position: relative;
        overflow: hidden;
        border: 1px solid #e5e7eb;
        border-radius: 20px;
        background: #ffffff;
        padding: 18px;
        min-height: 150px;
        box-shadow: 0 12px 28px rgba(15, 23, 42, 0.06);
        transition: all 0.25s ease;
    }

    .employee-kpi-card:hover {
        transform: translateY(-4px);
        box-shadow: 0 20px 42px rgba(15, 23, 42, 0.11);
    }

    .employee-kpi-card::after {
        content: "";
        position: absolute;
        width: 92px;
        height: 92px;
        right: -34px;
        bottom: -34px;
        border-radius: 50%;
        opacity: 0.12;
    }

    .employee-kpi-card.customers::after {
        background: #2563eb;
    }

    .employee-kpi-card.applications::after {
        background: #0891b2;
    }

    .employee-kpi-card.pending::after {
        background: #f59e0b;
    }

    .employee-kpi-card.approved::after {
        background: #16a34a;
    }

    .employee-kpi-top {
        display: flex;
        justify-content: space-between;
        align-items: flex-start;
        gap: 1rem;
        margin-bottom: 18px;
    }

    .employee-kpi-label {
        font-size: 0.75rem;
        font-weight: 900;
        text-transform: uppercase;
        color: #64748b;
        letter-spacing: 0.06em;
        margin-bottom: 8px;
    }

    .employee-kpi-value {
        font-size: 2rem;
        font-weight: 950;
        color: #0f172a;
        line-height: 1;
        margin-bottom: 0;
        letter-spacing: -0.8px;
    }

    .employee-kpi-icon {
        width: 46px;
        height: 46px;
        border-radius: 16px;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        font-size: 1.25rem;
        flex-shrink: 0;
    }

    .employee-kpi-footer {
        color: #64748b;
        font-size: 0.78rem;
        font-weight: 650;
        display: flex;
        align-items: center;
        gap: 6px;
    }

    .employee-main-grid {
        display: grid;
        grid-template-columns: 0.85fr 1.15fr;
        gap: 1.25rem;
    }

    .employee-card {
        background: #ffffff;
        border: 1px solid #e5e7eb;
        border-radius: 22px;
        box-shadow: 0 12px 30px rgba(15, 23, 42, 0.06);
        overflow: hidden;
    }

    .employee-card-header {
        padding: 18px 20px;
        border-bottom: 1px solid #e5e7eb;
        background: linear-gradient(180deg, #ffffff 0%, #f8fafc 100%);
        display: flex;
        justify-content: space-between;
        align-items: center;
        gap: 1rem;
        flex-wrap: wrap;
    }

    .employee-card-title {
        margin-bottom: 0;
        color: #0f172a;
        font-size: 1rem;
        font-weight: 950;
        display: flex;
        align-items: center;
        gap: 8px;
    }

    .employee-card-subtitle {
        margin-top: 4px;
        margin-bottom: 0;
        color: #64748b;
        font-size: 0.82rem;
    }

    .employee-card-body {
        padding: 20px;
    }

    .quick-action-grid {
        display: grid;
        gap: 12px;
    }

    .quick-action-card {
        display: flex;
        align-items: center;
        gap: 14px;
        padding: 15px;
        border: 1px solid #e5e7eb;
        border-radius: 17px;
        background: #ffffff;
        color: inherit;
        text-decoration: none;
        transition: all 0.22s ease;
    }

    .quick-action-card:hover {
        transform: translateY(-3px);
        border-color: #cbd5e1;
        box-shadow: 0 16px 32px rgba(15, 23, 42, 0.09);
    }

    .quick-action-icon {
        width: 44px;
        height: 44px;
        border-radius: 15px;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        font-size: 1.15rem;
        flex-shrink: 0;
    }

    .quick-action-title {
        color: #0f172a;
        font-weight: 900;
        margin-bottom: 2px;
    }

    .quick-action-text {
        color: #64748b;
        font-size: 0.8rem;
        line-height: 1.45;
    }

    .quick-action-arrow {
        margin-left: auto;
        color: #94a3b8;
        flex-shrink: 0;
    }

    .pending-table {
        min-width: 900px;
    }

    .pending-table th {
        font-size: 0.75rem;
        text-transform: uppercase;
        letter-spacing: 0.05em;
        color: #64748b;
        background: #f8fafc;
        white-space: nowrap;
    }

    .pending-table td {
        vertical-align: middle;
        font-size: 0.88rem;
    }

    .customer-cell {
        display: flex;
        align-items: center;
        gap: 10px;
        min-width: 180px;
    }

    .customer-avatar {
        width: 38px;
        height: 38px;
        border-radius: 13px;
        background: linear-gradient(135deg, #f59e0b, #2563eb);
        color: #ffffff;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        font-weight: 900;
        flex-shrink: 0;
    }

    .customer-name {
        font-weight: 850;
        color: #0f172a;
    }

    .customer-subtext {
        color: #64748b;
        font-size: 0.75rem;
    }

    .amount-text {
        font-weight: 900;
        color: #0f172a;
        white-space: nowrap;
    }

    .product-pill {
        display: inline-flex;
        align-items: center;
        gap: 6px;
        border-radius: 999px;
        padding: 5px 10px;
        background: #f8fafc;
        border: 1px solid #e5e7eb;
        color: #334155;
        font-size: 0.78rem;
        font-weight: 800;
        white-space: nowrap;
    }

    .pending-mobile-list {
        display: none;
    }

    .pending-mobile-card {
        border: 1px solid #e5e7eb;
        border-radius: 17px;
        padding: 15px;
        background: #ffffff;
        box-shadow: 0 8px 22px rgba(15, 23, 42, 0.04);
        margin-bottom: 0.85rem;
    }

    .pending-mobile-meta {
        display: grid;
        gap: 0.55rem;
        padding-top: 0.85rem;
        margin-top: 0.85rem;
        border-top: 1px solid #e5e7eb;
    }

    .pending-mobile-row {
        display: flex;
        justify-content: space-between;
        gap: 1rem;
        font-size: 0.84rem;
    }

    .pending-mobile-row span:first-child {
        color: #64748b;
        font-weight: 850;
        flex-shrink: 0;
    }

    .application-id-badge {
        display: inline-flex;
        align-items: center;
        color: #1d4ed8;
        background: #eff6ff;
        border: 1px solid #bfdbfe;
        border-radius: 999px;
        padding: 0.35rem 0.65rem;
        font-size: 0.78rem;
        font-weight: 800;
        letter-spacing: 0.03em;
        white-space: nowrap;
    }

    .pending-mobile-row span:last-child {
        color: #0f172a;
        font-weight: 750;
        text-align: right;
        word-break: break-word;
    }

    .empty-state {
        padding: 3rem 1rem;
        text-align: center;
        color: #64748b;
    }

    .empty-state i {
        display: block;
        font-size: 2.5rem;
        color: #94a3b8;
        margin-bottom: 0.75rem;
    }

    .workload-panel {
        display: grid;
        gap: 14px;
    }

    .workload-box {
        border-radius: 18px;
        padding: 18px;
        background:
            radial-gradient(circle at top right, rgba(245, 158, 11, 0.14), transparent 35%),
            #f8fafc;
        border: 1px solid #e5e7eb;
    }

    .workload-label {
        color: #64748b;
        font-size: 0.76rem;
        font-weight: 900;
        text-transform: uppercase;
        letter-spacing: 0.06em;
        margin-bottom: 7px;
    }

    .workload-value {
        color: #0f172a;
        font-size: 1.55rem;
        font-weight: 950;
        margin-bottom: 4px;
    }

    .workload-text {
        color: #64748b;
        font-size: 0.82rem;
        line-height: 1.5;
        margin-bottom: 0;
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
        background: linear-gradient(90deg, #f59e0b, #2563eb);
        width: 72%;
    }

    @media (max-width: 1200px) {
        .employee-kpi-grid {
            grid-template-columns: repeat(2, minmax(0, 1fr));
        }

        .employee-main-grid {
            grid-template-columns: 1fr;
        }
    }

    @media (max-width: 767px) {
        .employee-hero {
            padding: 22px;
            border-radius: 20px;
        }

        .employee-hero-actions {
            width: 100%;
            flex-direction: column;
        }

        .employee-hero-actions .btn {
            width: 100%;
        }

        .employee-kpi-grid {
            grid-template-columns: 1fr;
        }

        .employee-card-header {
            align-items: flex-start;
            flex-direction: column;
        }

        .desktop-pending-table {
            display: none;
        }

        .pending-mobile-list {
            display: block;
        }

        .employee-card-body {
            padding: 16px;
        }
    }

    @media (max-width: 480px) {
        .employee-hero h1 {
            font-size: 1.75rem;
        }

        .employee-kpi-card {
            min-height: auto;
        }

        .quick-action-card {
            align-items: flex-start;
        }

        .quick-action-arrow {
            display: none;
        }
    }
</style>

<c:set var="totalCustomersDisplay" value="${empty totalCustomers ? 0 : totalCustomers}" />
<c:set var="totalApplicationsDisplay" value="${empty totalApplications ? 0 : totalApplications}" />
<c:set var="pendingApplicationsDisplay" value="${empty pendingApplications ? 0 : pendingApplications}" />
<c:set var="approvedApplicationsDisplay" value="${empty approvedApplications ? 0 : approvedApplications}" />

<div class="employee-dashboard">

    <section class="employee-hero">
        <div class="employee-hero-content">
            <div>
                <div class="employee-eyebrow">
                    <i class="bi bi-person-badge"></i>
                    Employee Workspace
                </div>

                <h1>Employee Dashboard</h1>

                <p>
                    Manage customers, create loan applications, review pending requests,
                    and keep daily loan operations moving efficiently.
                </p>
            </div>

            <div class="employee-hero-actions">
                <a href="${pageContext.request.contextPath}/customers/register" class="btn btn-employee-light">
                    <i class="bi bi-person-plus me-2"></i>Register Customer
                </a>

                <a href="${pageContext.request.contextPath}/loan-applications/apply" class="btn btn-employee-outline">
                    <i class="bi bi-file-earmark-plus me-2"></i>New Application
                </a>
            </div>
        </div>
    </section>

    <section class="employee-kpi-grid">

        <div class="employee-kpi-card customers">
            <div class="employee-kpi-top">
                <div>
                    <div class="employee-kpi-label">Customers</div>
                    <h2 class="employee-kpi-value">${totalCustomersDisplay}</h2>
                </div>

                <div class="employee-kpi-icon bg-primary-subtle text-primary">
                    <i class="bi bi-people"></i>
                </div>
            </div>

            <div class="employee-kpi-footer">
                <i class="bi bi-person-check"></i>
                Registered customer profiles
            </div>
        </div>

        <div class="employee-kpi-card applications">
            <div class="employee-kpi-top">
                <div>
                    <div class="employee-kpi-label">Applications</div>
                    <h2 class="employee-kpi-value">${totalApplicationsDisplay}</h2>
                </div>

                <div class="employee-kpi-icon bg-info-subtle text-info">
                    <i class="bi bi-file-earmark-text"></i>
                </div>
            </div>

            <div class="employee-kpi-footer">
                <i class="bi bi-files"></i>
                Total loan requests
            </div>
        </div>

        <div class="employee-kpi-card pending">
            <div class="employee-kpi-top">
                <div>
                    <div class="employee-kpi-label">Pending Review</div>
                    <h2 class="employee-kpi-value">${pendingApplicationsDisplay}</h2>
                </div>

                <div class="employee-kpi-icon bg-warning-subtle text-warning">
                    <i class="bi bi-hourglass-split"></i>
                </div>
            </div>

            <div class="employee-kpi-footer">
                <i class="bi bi-clock-history"></i>
                Requires processing
            </div>
        </div>

        <div class="employee-kpi-card approved">
            <div class="employee-kpi-top">
                <div>
                    <div class="employee-kpi-label">Approved Loans</div>
                    <h2 class="employee-kpi-value">${approvedApplicationsDisplay}</h2>
                </div>

                <div class="employee-kpi-icon bg-success-subtle text-success">
                    <i class="bi bi-check-circle"></i>
                </div>
            </div>

            <div class="employee-kpi-footer">
                <i class="bi bi-patch-check"></i>
                Successfully approved
            </div>
        </div>

    </section>

    <section class="employee-main-grid">

        <div class="employee-card">
            <div class="employee-card-header">
                <div>
                    <h3 class="employee-card-title">
                        <i class="bi bi-lightning-charge text-primary"></i>
                        Quick Actions
                    </h3>
                    <p class="employee-card-subtitle">
                        Frequently used employee operations.
                    </p>
                </div>
            </div>

            <div class="employee-card-body">
                <div class="quick-action-grid">

                    <a href="${pageContext.request.contextPath}/customers/register" class="quick-action-card">
                        <div class="quick-action-icon bg-primary-subtle text-primary">
                            <i class="bi bi-person-plus"></i>
                        </div>
                        <div>
                            <div class="quick-action-title">Register New Customer</div>
                            <div class="quick-action-text">
                                Create a verified customer profile for future loan applications.
                            </div>
                        </div>
                        <i class="bi bi-arrow-right quick-action-arrow"></i>
                    </a>

                    <a href="${pageContext.request.contextPath}/loan-applications/apply" class="quick-action-card">
                        <div class="quick-action-icon bg-success-subtle text-success">
                            <i class="bi bi-file-earmark-plus"></i>
                        </div>
                        <div>
                            <div class="quick-action-title">Create Loan Application</div>
                            <div class="quick-action-text">
                                Start a new loan request for an eligible customer.
                            </div>
                        </div>
                        <i class="bi bi-arrow-right quick-action-arrow"></i>
                    </a>

                    <a href="${pageContext.request.contextPath}/customers" class="quick-action-card">
                        <div class="quick-action-icon bg-info-subtle text-info">
                            <i class="bi bi-people"></i>
                        </div>
                        <div>
                            <div class="quick-action-title">View Customers</div>
                            <div class="quick-action-text">
                                Search, review, and manage registered customer details.
                            </div>
                        </div>
                        <i class="bi bi-arrow-right quick-action-arrow"></i>
                    </a>

                    <a href="${pageContext.request.contextPath}/loan-applications" class="quick-action-card">
                        <div class="quick-action-icon bg-warning-subtle text-warning">
                            <i class="bi bi-file-earmark-text"></i>
                        </div>
                        <div>
                            <div class="quick-action-title">All Applications</div>
                            <div class="quick-action-text">
                                Track submitted applications and review approval status.
                            </div>
                        </div>
                        <i class="bi bi-arrow-right quick-action-arrow"></i>
                    </a>

                </div>
            </div>
        </div>

        <div class="employee-card">
            <div class="employee-card-header">
                <div>
                    <h3 class="employee-card-title">
                        <i class="bi bi-hourglass-split text-warning"></i>
                        Pending Applications
                    </h3>
                    <p class="employee-card-subtitle">
                        Latest applications waiting for review.
                    </p>
                </div>

                <a href="${pageContext.request.contextPath}/loan-applications?status=PENDING"
                   class="btn btn-sm btn-outline-primary">
                    View All
                </a>
            </div>

            <div class="card-body p-0">
                <c:choose>
                    <c:when test="${empty recentApplications}">
                        <div class="empty-state">
                            <i class="bi bi-inbox"></i>
                            <h5 class="fw-bold mb-1">No pending applications</h5>
                            <p class="mb-0">All applications are currently processed.</p>
                        </div>
                    </c:when>

                    <c:otherwise>

                        <!-- Desktop Table -->
                        <div class="table-responsive desktop-pending-table">
                            <table class="table table-hover mb-0 pending-table">
                                <thead>
                                    <tr>
                                        <th>Application ID</th>
                                        <th>Customer</th>
                                        <th>Product</th>
                                        <th>Amount</th>
                                        <th>Date</th>
                                        <th class="text-end">Action</th>
                                    </tr>
                                </thead>

                                <tbody>
                                    <c:forEach var="app" items="${recentApplications}" end="4">
                                        <tr>
                                            <td>
                                                <span class="application-id-badge">
                                                    APP-<fmt:formatNumber value="${app.applicationId}" pattern="000000" />
                                                </span>
                                            </td>

                                            <td>
                                                <div class="customer-cell">
                                                    <div class="customer-avatar">
                                                        <c:choose>
                                                            <c:when test="${not empty app.customer.name}">
                                                                ${app.customer.name.substring(0,1).toUpperCase()}
                                                            </c:when>
                                                            <c:otherwise>C</c:otherwise>
                                                        </c:choose>
                                                    </div>

                                                    <div>
                                                        <div class="customer-name">${app.customer.name}</div>
                                                        <div class="customer-subtext">${app.customer.email}</div>
                                                    </div>
                                                </div>
                                            </td>

                                            <td>
                                                <span class="product-pill">
                                                    <i class="bi bi-credit-card"></i>
                                                    ${app.loanProduct.productName}
                                                </span>
                                            </td>

                                            <td>
                                                <span class="amount-text">&#8377; ${app.loanAmount}</span>
                                            </td>

                                            <td>${app.applicationDate}</td>

                                            <td class="text-end">
                                                <a href="${pageContext.request.contextPath}/loan-applications/${app.applicationId}/status"
                                                   class="btn btn-sm btn-warning">
                                                    <i class="bi bi-gear me-1"></i>Process
                                                </a>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>

                        <!-- Mobile Cards -->
                        <div class="pending-mobile-list">
                            <c:forEach var="app" items="${recentApplications}" end="4">
                                <div class="pending-mobile-card">
                                    <div class="d-flex align-items-start justify-content-between gap-3">
                                        <div class="customer-cell">
                                            <div class="customer-avatar">
                                                <c:choose>
                                                    <c:when test="${not empty app.customer.name}">
                                                        ${app.customer.name.substring(0,1).toUpperCase()}
                                                    </c:when>
                                                    <c:otherwise>C</c:otherwise>
                                                </c:choose>
                                            </div>

                                            <div>
                                                <div class="customer-name">${app.customer.name}</div>
                                                <div class="customer-subtext">
                                                    APP-<fmt:formatNumber value="${app.applicationId}" pattern="000000" />
                                                </div>
                                            </div>
                                        </div>

                                        <span class="badge bg-warning-subtle text-warning">Pending</span>
                                    </div>

                                    <div class="pending-mobile-meta">
                                        <div class="pending-mobile-row">
                                            <span>Product</span>
                                            <span>${app.loanProduct.productName}</span>
                                        </div>

                                        <div class="pending-mobile-row">
                                            <span>Amount</span>
                                            <span>&#8377; ${app.loanAmount}</span>
                                        </div>

                                        <div class="pending-mobile-row">
                                            <span>Date</span>
                                            <span>${app.applicationDate}</span>
                                        </div>
                                    </div>

                                    <a href="${pageContext.request.contextPath}/loan-applications/${app.applicationId}/status"
                                       class="btn btn-warning w-100 mt-3">
                                        <i class="bi bi-gear me-2"></i>Process Application
                                    </a>
                                </div>
                            </c:forEach>
                        </div>

                    </c:otherwise>
                </c:choose>
            </div>
        </div>

    </section>

    <section class="employee-card">
        <div class="employee-card-header">
            <div>
                <h3 class="employee-card-title">
                    <i class="bi bi-activity text-success"></i>
                    Workload Summary
                </h3>
                <p class="employee-card-subtitle">
                    High-level snapshot of employee loan processing workload.
                </p>
            </div>
        </div>

        <div class="employee-card-body">
            <div class="workload-panel">
                <div class="workload-box">
                    <div class="workload-label">Pending Queue</div>
                    <div class="workload-value">${pendingApplicationsDisplay}</div>
                    <p class="workload-text">
                        Applications currently waiting for review and processing.
                    </p>

                    <div class="progress-soft">
                        <div class="progress-soft-bar"></div>
                    </div>
                </div>
            </div>
        </div>
    </section>

</div>

<%@ include file="../footer.jsp" %>