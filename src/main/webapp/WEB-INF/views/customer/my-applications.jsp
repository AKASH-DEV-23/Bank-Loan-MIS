<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ include file="../header.jsp" %>

<style>
    .applications-page {
        animation: fadeIn 0.25s ease-in-out;
    }

    @keyframes fadeIn {
        from {
            opacity: 0;
            transform: translateY(6px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }

    .page-hero {
        background: linear-gradient(135deg, #0d6efd 0%, #198754 100%);
        color: #fff;
        border-radius: 1.25rem;
        padding: 1.75rem;
        box-shadow: 0 1rem 2.5rem rgba(13, 110, 253, 0.18);
        position: relative;
        overflow: hidden;
    }

    .page-hero::before {
        content: "";
        position: absolute;
        width: 220px;
        height: 220px;
        border-radius: 50%;
        background: rgba(255, 255, 255, 0.12);
        right: -70px;
        top: -80px;
    }

    .page-hero::after {
        content: "";
        position: absolute;
        width: 140px;
        height: 140px;
        border-radius: 50%;
        background: rgba(255, 255, 255, 0.08);
        left: -45px;
        bottom: -60px;
    }

    .page-hero-content {
        position: relative;
        z-index: 2;
    }

    .summary-card {
        border: 0;
        border-radius: 1rem;
        box-shadow: 0 0.75rem 1.5rem rgba(15, 23, 42, 0.08);
        transition: all 0.25s ease;
        height: 100%;
    }

    .summary-card:hover {
        transform: translateY(-4px);
        box-shadow: 0 1rem 2rem rgba(15, 23, 42, 0.12);
    }

    .summary-icon {
        width: 46px;
        height: 46px;
        border-radius: 0.85rem;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        font-size: 1.35rem;
    }

    .icon-total {
        background: rgba(13, 110, 253, 0.12);
        color: #0d6efd;
    }

    .icon-approved {
        background: rgba(25, 135, 84, 0.12);
        color: #198754;
    }

    .icon-pending {
        background: rgba(255, 193, 7, 0.18);
        color: #b58100;
    }

    .icon-rejected {
        background: rgba(220, 53, 69, 0.12);
        color: #dc3545;
    }

    .applications-card {
        border: 0;
        border-radius: 1rem;
        box-shadow: 0 0.75rem 1.5rem rgba(15, 23, 42, 0.08);
        overflow: hidden;
    }

    .applications-card .card-header {
        background: #fff;
        border-bottom: 1px solid rgba(15, 23, 42, 0.08);
        padding: 1rem 1.25rem;
    }

    .applications-table {
        margin-bottom: 0;
    }

    .applications-table thead th {
        background: #f8fafc;
        color: #64748b;
        font-size: 0.76rem;
        text-transform: uppercase;
        letter-spacing: 0.04em;
        font-weight: 700;
        border-bottom: 1px solid #e2e8f0;
        white-space: nowrap;
        padding: 0.9rem 1rem;
    }

    .applications-table tbody td {
        vertical-align: middle;
        padding: 1rem;
        white-space: nowrap;
        border-color: #eef2f7;
    }

    .application-id {
        font-weight: 700;
        color: #0f172a;
    }

    .product-name {
        font-weight: 700;
        color: #0f172a;
    }

    .product-subtitle {
        font-size: 0.78rem;
        color: #64748b;
    }

    .amount-text {
        font-weight: 700;
        color: #111827;
    }

    .status-badge {
        border-radius: 999px;
        padding: 0.45rem 0.75rem;
        font-size: 0.72rem;
        font-weight: 700;
        letter-spacing: 0.03em;
    }

    .action-btn {
        border-radius: 999px;
        font-weight: 600;
        padding: 0.35rem 0.75rem;
    }

    .empty-state {
        padding: 4rem 1rem;
        text-align: center;
    }

    .empty-state-icon {
        width: 78px;
        height: 78px;
        margin: 0 auto 1rem;
        border-radius: 50%;
        background: rgba(13, 110, 253, 0.1);
        color: #0d6efd;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 2.2rem;
    }

    .mobile-application-card {
        display: none;
    }

    @media (max-width: 767.98px) {
        .page-hero {
            padding: 1.25rem;
        }

        .page-hero h3 {
            font-size: 1.35rem;
        }

        .desktop-table-wrapper {
            display: none;
        }

        .mobile-application-card {
            display: block;
        }

        .mobile-app-item {
            border-bottom: 1px solid #eef2f7;
            padding: 1rem;
        }

        .mobile-app-item:last-child {
            border-bottom: 0;
        }

        .summary-card .card-body {
            padding: 1rem;
        }
    }
</style>

<div class="applications-page container-fluid px-0 px-md-2">

    <!-- Hero -->
    <div class="page-hero mb-4">
        <div class="page-hero-content">
            <div class="row align-items-center g-3">
                <div class="col-lg-8">
                    <p class="mb-1 opacity-75">Customer Portal</p>
                    <h3 class="fw-bold mb-2">
                        <i class="bi bi-file-earmark-text me-2"></i>
                        My Loan Applications
                    </h3>
                    <p class="mb-0 opacity-75">
                        View, track, and manage all your loan applications in one place.
                    </p>
                </div>

                <div class="col-lg-4 text-lg-end">
                    <a href="${pageContext.request.contextPath}/my-loans/apply"
                       class="btn btn-light btn-lg rounded-pill fw-semibold shadow-sm">
                        <i class="bi bi-file-earmark-plus me-2"></i>
                        Apply for Loan
                    </a>
                </div>
            </div>
        </div>
    </div>

    <!-- Summary Cards -->
    <div class="row g-3 mb-4">

        <div class="col-6 col-xl-3">
            <div class="card summary-card">
                <div class="card-body d-flex align-items-center gap-3">
                    <div class="summary-icon icon-total">
                        <i class="bi bi-folder2-open"></i>
                    </div>
                    <div>
                        <p class="text-muted small mb-1">Total</p>
                        <h4 class="fw-bold mb-0">${totalApplications}</h4>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-6 col-xl-3">
            <div class="card summary-card">
                <div class="card-body d-flex align-items-center gap-3">
                    <div class="summary-icon icon-approved">
                        <i class="bi bi-check-circle"></i>
                    </div>
                    <div>
                        <p class="text-muted small mb-1">Approved</p>
                        <h4 class="fw-bold mb-0">${approvedCount}</h4>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-6 col-xl-3">
            <div class="card summary-card">
                <div class="card-body d-flex align-items-center gap-3">
                    <div class="summary-icon icon-pending">
                        <i class="bi bi-hourglass-split"></i>
                    </div>
                    <div>
                        <p class="text-muted small mb-1">Pending</p>
                        <h4 class="fw-bold mb-0">${pendingCount}</h4>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-6 col-xl-3">
            <div class="card summary-card">
                <div class="card-body d-flex align-items-center gap-3">
                    <div class="summary-icon icon-rejected">
                        <i class="bi bi-x-circle"></i>
                    </div>
                    <div>
                        <p class="text-muted small mb-1">Rejected</p>
                        <h4 class="fw-bold mb-0">${rejectedCount}</h4>
                    </div>
                </div>
            </div>
        </div>

    </div>

    <!-- Applications -->
    <div class="card applications-card">
        <div class="card-header d-flex flex-column flex-sm-row justify-content-between align-items-sm-center gap-2">
            <div>
                <h6 class="mb-0 fw-bold">
                    <i class="bi bi-list-ul me-2 text-primary"></i>
                    All Applications
                </h6>
                <small class="text-muted">
                    Complete history of your submitted loan requests
                </small>
            </div>

            <a href="${pageContext.request.contextPath}/my-loans/apply"
               class="btn btn-sm btn-success rounded-pill">
                <i class="bi bi-plus-circle me-1"></i>
                New Application
            </a>
        </div>

        <div class="card-body p-0">

            <c:choose>
                <c:when test="${empty applications}">
                    <div class="empty-state">
                        <div class="empty-state-icon">
                            <i class="bi bi-file-earmark-plus"></i>
                        </div>

                        <h5 class="fw-bold mb-2">No loan applications found</h5>
                        <p class="text-muted mb-3">
                            You have not applied for any loan yet. Start by submitting a new application.
                        </p>

                        <a href="${pageContext.request.contextPath}/my-loans/apply"
                           class="btn btn-success rounded-pill px-4">
                            <i class="bi bi-file-earmark-plus me-2"></i>
                            Apply Now
                        </a>
                    </div>
                </c:when>

                <c:otherwise>

                    <!-- Desktop / Tablet Table -->
                    <div class="table-responsive desktop-table-wrapper">
                        <table class="table table-hover applications-table">
                            <thead>
                                <tr>
                                    <th>Application ID</th>
                                    <th>Loan Product</th>
                                    <th>Amount</th>
                                    <th>Application Date</th>
                                    <th>Status</th>
                                    <th class="text-end">Actions</th>
                                </tr>
                            </thead>

                            <tbody>
                                <c:forEach var="app" items="${applications}">
                                    <tr>
                                        <td>
                                            <span class="application-id">APP-<fmt:formatNumber value="${app.applicationId}" pattern="000000" /></span>
                                        </td>

                                        <td>
                                            <div class="product-name">
                                                ${app.loanProduct.productName}
                                            </div>
                                            <div class="product-subtitle">
                                                Loan Product
                                            </div>
                                        </td>

                                        <td>
                                            <span class="amount-text">
                                                &#8377;<fmt:formatNumber value="${app.loanAmount}" type="number" minFractionDigits="2" maxFractionDigits="2" />
                                            </span>
                                        </td>

                                        <td>
                                            <span class="text-muted">
                                                ${app.applicationDate}
                                            </span>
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
                                                       class="btn btn-sm btn-outline-success action-btn">
                                                        <i class="bi bi-calendar3 me-1"></i>
                                                        Repayments
                                                    </a>
                                                </c:when>

                                                <c:when test="${app.approvalStatus == 'PENDING'}">
                                                    <span class="text-muted small">
                                                        <i class="bi bi-hourglass me-1"></i>
                                                        Under Review
                                                    </span>
                                                </c:when>

                                                <c:otherwise>
                                                    <a href="${pageContext.request.contextPath}/my-loans/apply"
                                                       class="btn btn-sm btn-outline-primary action-btn">
                                                        <i class="bi bi-arrow-repeat me-1"></i>
                                                        Re-apply
                                                    </a>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>

                    <!-- Mobile Cards -->
                    <div class="mobile-application-card">
                        <c:forEach var="app" items="${applications}">
                            <div class="mobile-app-item">
                                <div class="d-flex justify-content-between align-items-start gap-2 mb-2">
                                    <div>
                                        <div class="application-id mb-1">
                                            APP-<fmt:formatNumber value="${app.applicationId}" pattern="000000" />
                                        </div>
                                        <div class="product-name">
                                            ${app.loanProduct.productName}
                                        </div>
                                        <div class="product-subtitle">
                                            Applied on ${app.applicationDate}
                                        </div>
                                    </div>

                                    <div>
                                        <c:choose>
                                            <c:when test="${app.approvalStatus == 'APPROVED'}">
                                                <span class="badge bg-success status-badge">
                                                    Approved
                                                </span>
                                            </c:when>

                                            <c:when test="${app.approvalStatus == 'REJECTED'}">
                                                <span class="badge bg-danger status-badge">
                                                    Rejected
                                                </span>
                                            </c:when>

                                            <c:otherwise>
                                                <span class="badge bg-warning text-dark status-badge">
                                                    Pending
                                                </span>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                </div>

                                <div class="d-flex justify-content-between align-items-center mt-3">
                                    <div>
                                        <small class="text-muted d-block">Loan Amount</small>
                                        <span class="amount-text">
                                            &#8377;<fmt:formatNumber value="${app.loanAmount}" type="number" minFractionDigits="2" maxFractionDigits="2" />
                                        </span>
                                    </div>

                                    <div>
                                        <c:choose>
                                            <c:when test="${app.approvalStatus == 'APPROVED'}">
                                                <a href="${pageContext.request.contextPath}/my-loans/repayments/${app.applicationId}"
                                                   class="btn btn-sm btn-outline-success action-btn">
                                                    Repayments
                                                </a>
                                            </c:when>

                                            <c:when test="${app.approvalStatus == 'PENDING'}">
                                                <span class="text-muted small">
                                                    Under Review
                                                </span>
                                            </c:when>

                                            <c:otherwise>
                                                <a href="${pageContext.request.contextPath}/my-loans/apply"
                                                   class="btn btn-sm btn-outline-primary action-btn">
                                                    Re-apply
                                                </a>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </div>

                </c:otherwise>
            </c:choose>

        </div>
    </div>

</div>

<%@ include file="../footer.jsp" %>