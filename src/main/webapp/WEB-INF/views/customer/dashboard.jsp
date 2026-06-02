<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ include file="../header.jsp" %>

<style>
    .dashboard-hero {
        background: linear-gradient(135deg, #198754 0%, #0d6efd 100%);
        border-radius: 1.25rem;
        color: #fff;
        padding: 1.75rem;
        box-shadow: 0 1rem 2.5rem rgba(13, 110, 253, 0.18);
        position: relative;
        overflow: hidden;
    }

    .dashboard-hero::after {
        content: "";
        position: absolute;
        width: 220px;
        height: 220px;
        border-radius: 50%;
        background: rgba(255, 255, 255, 0.12);
        right: -60px;
        top: -80px;
    }

    .dashboard-hero .content {
        position: relative;
        z-index: 2;
    }

    .stat-card {
        border: 0;
        border-radius: 1rem;
        box-shadow: 0 0.75rem 1.5rem rgba(15, 23, 42, 0.08);
        transition: all 0.25s ease;
        overflow: hidden;
    }

    .stat-card:hover {
        transform: translateY(-4px);
        box-shadow: 0 1rem 2rem rgba(15, 23, 42, 0.12);
    }

    .stat-icon {
        width: 48px;
        height: 48px;
        border-radius: 0.85rem;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        font-size: 1.45rem;
    }

    .icon-blue {
        background: rgba(13, 110, 253, 0.12);
        color: #0d6efd;
    }

    .icon-green {
        background: rgba(25, 135, 84, 0.12);
        color: #198754;
    }

    .icon-yellow {
        background: rgba(255, 193, 7, 0.18);
        color: #b58100;
    }

    .icon-red {
        background: rgba(220, 53, 69, 0.12);
        color: #dc3545;
    }

    .icon-purple {
        background: rgba(111, 66, 193, 0.12);
        color: #6f42c1;
    }

    .section-card {
        border: 0;
        border-radius: 1rem;
        box-shadow: 0 0.75rem 1.5rem rgba(15, 23, 42, 0.07);
    }

    .section-card .card-header {
        background: #fff;
        border-bottom: 1px solid rgba(15, 23, 42, 0.08);
        border-radius: 1rem 1rem 0 0;
        padding: 1rem 1.25rem;
    }

    .quick-action {
        border-radius: 0.85rem;
        padding: 0.85rem 1rem;
        font-weight: 600;
        display: flex;
        align-items: center;
        justify-content: space-between;
    }

    .quick-action i {
        font-size: 1.05rem;
    }

    .application-table th {
        font-size: 0.78rem;
        text-transform: uppercase;
        letter-spacing: 0.04em;
        color: #64748b;
        white-space: nowrap;
    }

    .application-table td {
        vertical-align: middle;
        white-space: nowrap;
    }

    .status-badge {
        border-radius: 999px;
        padding: 0.45rem 0.7rem;
        font-size: 0.72rem;
        font-weight: 700;
        letter-spacing: 0.03em;
    }

    .empty-state {
        padding: 3rem 1rem;
        text-align: center;
    }

    .empty-state-icon {
        width: 72px;
        height: 72px;
        margin: 0 auto 1rem;
        border-radius: 50%;
        background: rgba(13, 110, 253, 0.1);
        color: #0d6efd;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 2rem;
    }

    .balance-card {
        background: linear-gradient(135deg, #111827 0%, #334155 100%);
        color: #fff;
        border: 0;
        border-radius: 1rem;
        box-shadow: 0 0.75rem 1.5rem rgba(15, 23, 42, 0.18);
    }

    @media (max-width: 767.98px) {
        .dashboard-hero {
            padding: 1.25rem;
        }

        .dashboard-hero h3 {
            font-size: 1.35rem;
        }

        .stat-card .card-body {
            padding: 1rem;
        }

        .quick-action {
            padding: 0.75rem 0.85rem;
        }

        .application-table {
            font-size: 0.85rem;
        }
    }
</style>

<div class="container-fluid px-0 px-md-2">

    <!-- Hero Section -->
    <div class="dashboard-hero mb-4">
        <div class="content">
            <div class="row align-items-center g-3">
                <div class="col-lg-8">
                    <p class="mb-1 opacity-75">Customer Portal</p>
                    <h3 class="fw-bold mb-2">
                        Welcome back, ${customer.name}!
                    </h3>
                    <p class="mb-0 opacity-75">
                        Track your loan applications, repayments, and account activity from one secure dashboard.
                    </p>
                </div>

                <div class="col-lg-4 text-lg-end">
                    <a href="${pageContext.request.contextPath}/my-loans/apply"
                       class="btn btn-light btn-lg rounded-pill fw-semibold shadow-sm">
                        <i class="bi bi-file-earmark-plus me-2"></i>
                        Apply Now
                    </a>
                </div>
            </div>
        </div>
    </div>

    <!-- Stats -->
    <div class="row g-3 mb-4">

        <div class="col-12 col-sm-6 col-xl-3">
            <div class="card stat-card h-100">
                <div class="card-body d-flex align-items-center gap-3">
                    <div class="stat-icon icon-blue">
                        <i class="bi bi-file-earmark-text"></i>
                    </div>
                    <div>
                        <p class="text-muted small mb-1">Total Applications</p>
                        <h3 class="fw-bold mb-0">${totalApplications}</h3>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-12 col-sm-6 col-xl-3">
            <div class="card stat-card h-100">
                <div class="card-body d-flex align-items-center gap-3">
                    <div class="stat-icon icon-green">
                        <i class="bi bi-check-circle"></i>
                    </div>
                    <div>
                        <p class="text-muted small mb-1">Active Loans</p>
                        <h3 class="fw-bold mb-0">${activeLoans}</h3>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-12 col-sm-6 col-xl-3">
            <div class="card stat-card h-100">
                <div class="card-body d-flex align-items-center gap-3">
                    <div class="stat-icon icon-yellow">
                        <i class="bi bi-hourglass-split"></i>
                    </div>
                    <div>
                        <p class="text-muted small mb-1">Pending</p>
                        <h3 class="fw-bold mb-0">${pendingLoans}</h3>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-12 col-sm-6 col-xl-3">
            <div class="card stat-card h-100">
                <div class="card-body d-flex align-items-center gap-3">
                    <div class="stat-icon icon-red">
                        <i class="bi bi-x-circle"></i>
                    </div>
                    <div>
                        <p class="text-muted small mb-1">Rejected</p>
                        <h3 class="fw-bold mb-0">${rejectedLoans}</h3>
                    </div>
                </div>
            </div>
        </div>

    </div>

    <div class="row g-3">

        <!-- Left Column -->
        <div class="col-lg-4">

            <!-- Outstanding Balance -->
            <div class="card balance-card mb-3">
                <div class="card-body">
                    <div class="d-flex align-items-center justify-content-between mb-3">
                        <div>
                            <p class="mb-1 opacity-75">Outstanding Balance</p>
                            <h3 class="fw-bold mb-0">
                                &#8377;<fmt:formatNumber value="${outstandingBalance}" type="number" minFractionDigits="2" maxFractionDigits="2" />
                            </h3>
                        </div>
                        <div class="stat-icon" style="background: rgba(255,255,255,0.15); color: #fff;">
                            <i class="bi bi-wallet2"></i>
                        </div>
                    </div>

                    <p class="small opacity-75 mb-0">
                        This reflects the remaining payable amount across your active loans.
                    </p>
                </div>
            </div>

            <!-- Quick Actions -->
            <div class="card section-card">
                <div class="card-header">
                    <h6 class="mb-0 fw-bold">
                        <i class="bi bi-lightning-charge me-2 text-warning"></i>
                        Quick Actions
                    </h6>
                </div>

                <div class="card-body d-grid gap-2">
                    <a href="${pageContext.request.contextPath}/my-loans/apply"
                       class="btn btn-success quick-action">
                        <span>
                            <i class="bi bi-file-earmark-plus me-2"></i>
                            Apply for a Loan
                        </span>
                        <i class="bi bi-arrow-right"></i>
                    </a>

                    <a href="${pageContext.request.contextPath}/my-loans/applications"
                       class="btn btn-outline-primary quick-action">
                        <span>
                            <i class="bi bi-folder2-open me-2"></i>
                            My Applications
                        </span>
                        <i class="bi bi-arrow-right"></i>
                    </a>

                    <a href="${pageContext.request.contextPath}/my-loans/profile"
                       class="btn btn-outline-secondary quick-action">
                        <span>
                            <i class="bi bi-person-circle me-2"></i>
                            My Profile
                        </span>
                        <i class="bi bi-arrow-right"></i>
                    </a>
                </div>
            </div>

        </div>

        <!-- Right Column -->
        <div class="col-lg-8">

            <div class="card section-card h-100">
                <div class="card-header d-flex flex-column flex-sm-row justify-content-between align-items-sm-center gap-2">
                    <div>
                        <h6 class="mb-0 fw-bold">
                            <i class="bi bi-clock-history me-2 text-primary"></i>
                            Recent Applications
                        </h6>
                        <small class="text-muted">
                            Latest loan requests submitted from your account
                        </small>
                    </div>

                    <a href="${pageContext.request.contextPath}/my-loans/applications"
                       class="btn btn-sm btn-outline-primary rounded-pill">
                        View All
                    </a>
                </div>

                <div class="card-body p-0">

                    <c:choose>
                        <c:when test="${empty recentApplications}">
                            <div class="empty-state">
                                <div class="empty-state-icon">
                                    <i class="bi bi-file-earmark-plus"></i>
                                </div>
                                <h5 class="fw-bold mb-2">No applications yet</h5>
                                <p class="text-muted mb-3">
                                    Start your loan journey by submitting your first application.
                                </p>
                                <a href="${pageContext.request.contextPath}/my-loans/apply"
                                   class="btn btn-success rounded-pill px-4">
                                    Apply for a Loan
                                </a>
                            </div>
                        </c:when>

                        <c:otherwise>
                            <div class="table-responsive">
                                <table class="table table-hover application-table mb-0">
                                    <thead class="table-light">
                                        <tr>
                                            <th>Application ID</th>
                                            <th>Product</th>
                                            <th>Amount</th>
                                            <th>Date</th>
                                            <th>Status</th>
                                            <th class="text-end">Action</th>
                                        </tr>
                                    </thead>

                                    <tbody>
                                        <c:forEach var="app" items="${recentApplications}">
                                            <tr>
                                                <td class="fw-semibold">
                                                    APP-<fmt:formatNumber value="${app.applicationId}" pattern="000000" />
                                                </td>

                                                <td>
                                                    <div class="fw-semibold">
                                                        ${app.loanProduct.productName}
                                                    </div>
                                                    <small class="text-muted">
                                                        Loan Product
                                                    </small>
                                                </td>

                                                <td class="fw-semibold">
                                                    &#8377;<fmt:formatNumber value="${app.loanAmount}" type="number" minFractionDigits="2" maxFractionDigits="2" />
                                                </td>

                                                <td>
                                                    ${app.applicationDate}
                                                </td>

                                                <td>
                                                    <c:choose>
                                                        <c:when test="${app.approvalStatus == 'APPROVED'}">
                                                            <span class="badge bg-success status-badge">
                                                                <i class="bi bi-check-circle me-1"></i>
                                                                Approved
                                                            </span>
                                                        </c:when>

                                                        <c:when test="${app.approvalStatus == 'REJECTED'}">
                                                            <span class="badge bg-danger status-badge">
                                                                <i class="bi bi-x-circle me-1"></i>
                                                                Rejected
                                                            </span>
                                                        </c:when>

                                                        <c:otherwise>
                                                            <span class="badge bg-warning text-dark status-badge">
                                                                <i class="bi bi-hourglass-split me-1"></i>
                                                                Pending
                                                            </span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>

                                                <td class="text-end">
                                                    <c:choose>
                                                        <c:when test="${app.approvalStatus == 'APPROVED'}">
                                                            <a href="${pageContext.request.contextPath}/my-loans/repayments/${app.applicationId}"
                                                               class="btn btn-sm btn-outline-success rounded-pill">
                                                                Schedule
                                                            </a>
                                                        </c:when>

                                                        <c:otherwise>
                                                            <span class="text-muted small">No action</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </tbody>
                                </table>
                            </div>
                        </c:otherwise>
                    </c:choose>

                </div>
            </div>

        </div>
    </div>
</div>
<%@ include file="../footer.jsp" %>