<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ include file="../header.jsp" %>

<c:set var="displayApplicationId" value="${empty application.applicationId ? application.id : application.applicationId}" />

<style>
    .repayment-page {
        display: grid;
        gap: 1.5rem;
    }

    .repayment-hero {
        position: relative;
        overflow: hidden;
        border-radius: 24px;
        padding: 28px;
        background:
            radial-gradient(circle at top right, rgba(34, 197, 94, 0.22), transparent 34%),
            radial-gradient(circle at bottom left, rgba(59, 130, 246, 0.28), transparent 32%),
            linear-gradient(135deg, #0f172a 0%, #1d4ed8 58%, #0891b2 100%);
        color: #ffffff;
        box-shadow: 0 22px 50px rgba(15, 23, 42, 0.22);
    }

    .repayment-hero::after {
        content: "";
        position: absolute;
        width: 260px;
        height: 260px;
        right: -90px;
        bottom: -120px;
        border-radius: 50%;
        background: rgba(255, 255, 255, 0.12);
    }

    .repayment-hero-content {
        position: relative;
        z-index: 2;
        display: flex;
        justify-content: space-between;
        align-items: flex-end;
        gap: 1.5rem;
        flex-wrap: wrap;
    }

    .repayment-eyebrow {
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

    .repayment-title {
        font-size: clamp(1.7rem, 4vw, 2.55rem);
        font-weight: 950;
        letter-spacing: -0.9px;
        margin-bottom: 8px;
    }

    .repayment-subtitle {
        max-width: 760px;
        color: rgba(255, 255, 255, 0.78);
        margin-bottom: 0;
        line-height: 1.65;
        font-size: 0.95rem;
    }

    .repayment-hero-actions {
        display: flex;
        gap: 10px;
        flex-wrap: wrap;
    }

    .repayment-hero-actions .btn {
        border-radius: 13px;
        padding: 11px 16px;
        font-weight: 850;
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

    .repayment-stat-grid {
        display: grid;
        grid-template-columns: repeat(4, minmax(0, 1fr));
        gap: 1rem;
    }

    .repayment-stat-card {
        position: relative;
        overflow: hidden;
        border: 1px solid #e5e7eb;
        border-radius: 20px;
        background: #ffffff;
        padding: 18px;
        min-height: 145px;
        box-shadow: 0 12px 28px rgba(15, 23, 42, 0.06);
        transition: all 0.25s ease;
    }

    .repayment-stat-card:hover {
        transform: translateY(-4px);
        box-shadow: 0 20px 42px rgba(15, 23, 42, 0.11);
    }

    .repayment-stat-card::after {
        content: "";
        position: absolute;
        width: 92px;
        height: 92px;
        right: -34px;
        bottom: -34px;
        border-radius: 50%;
        opacity: 0.12;
    }

    .repayment-stat-card.customer::after {
        background: #2563eb;
    }

    .repayment-stat-card.product::after {
        background: #16a34a;
    }

    .repayment-stat-card.amount::after {
        background: #0891b2;
    }

    .repayment-stat-card.outstanding::after {
        background: #dc2626;
    }

    .stat-top {
        display: flex;
        justify-content: space-between;
        align-items: flex-start;
        gap: 1rem;
        margin-bottom: 16px;
    }

    .stat-label {
        color: #64748b;
        font-size: 0.75rem;
        font-weight: 900;
        text-transform: uppercase;
        letter-spacing: 0.06em;
        margin-bottom: 8px;
    }

    .stat-value {
        color: #0f172a;
        font-size: 1.15rem;
        font-weight: 950;
        line-height: 1.25;
        margin-bottom: 0;
        word-break: break-word;
    }

    .stat-value.money {
        font-size: 1.35rem;
        letter-spacing: -0.4px;
    }

    .stat-value.info {
        color: #0369a1;
    }

    .stat-value.danger {
        color: #dc2626;
    }

    .stat-icon {
        width: 46px;
        height: 46px;
        border-radius: 16px;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        font-size: 1.2rem;
        flex-shrink: 0;
    }

    .stat-footer {
        color: #64748b;
        font-size: 0.78rem;
        font-weight: 650;
        display: flex;
        align-items: center;
        gap: 6px;
    }

    .repayment-card {
        background: #ffffff;
        border: 1px solid #e5e7eb;
        border-radius: 22px;
        box-shadow: 0 12px 30px rgba(15, 23, 42, 0.06);
        overflow: hidden;
    }

    .repayment-card-header {
        padding: 18px 20px;
        border-bottom: 1px solid #e5e7eb;
        background: linear-gradient(180deg, #ffffff 0%, #f8fafc 100%);
        display: flex;
        justify-content: space-between;
        align-items: center;
        gap: 1rem;
        flex-wrap: wrap;
    }

    .repayment-card-title {
        margin-bottom: 0;
        color: #0f172a;
        font-size: 1rem;
        font-weight: 950;
        display: flex;
        align-items: center;
        gap: 8px;
    }

    .repayment-card-subtitle {
        color: #64748b;
        font-size: 0.82rem;
        margin-top: 4px;
        margin-bottom: 0;
    }

    .schedule-count-badge {
        display: inline-flex;
        align-items: center;
        gap: 6px;
        color: #1d4ed8;
        background: #eff6ff;
        border: 1px solid #bfdbfe;
        border-radius: 999px;
        padding: 0.4rem 0.72rem;
        font-size: 0.78rem;
        font-weight: 850;
        white-space: nowrap;
    }

    .schedule-table {
        min-width: 980px;
    }

    .schedule-table th {
        background: #f8fafc;
        color: #64748b;
        font-size: 0.75rem;
        font-weight: 900;
        text-transform: uppercase;
        letter-spacing: 0.05em;
        white-space: nowrap;
        padding: 14px 16px;
        border-bottom: 1px solid #e5e7eb;
    }

    .schedule-table td {
        vertical-align: middle;
        padding: 16px;
        font-size: 0.9rem;
        border-bottom: 1px solid #f1f5f9;
    }

    .schedule-table tbody tr:hover {
        background: #f8fafc;
    }

    .repayment-id-badge {
        display: inline-flex;
        align-items: center;
        color: #475569;
        background: #f8fafc;
        border: 1px solid #e5e7eb;
        border-radius: 999px;
        padding: 0.35rem 0.65rem;
        font-size: 0.78rem;
        font-weight: 850;
        white-space: nowrap;
    }

    .emi-title {
        color: #0f172a;
        font-weight: 950;
        margin-bottom: 2px;
    }

    .emi-subtitle {
        color: #64748b;
        font-size: 0.76rem;
    }

    .amount-due {
        color: #0f172a;
        font-weight: 950;
        white-space: nowrap;
    }

    .status-badge {
        display: inline-flex;
        align-items: center;
        gap: 6px;
        border-radius: 999px;
        padding: 0.42rem 0.72rem;
        font-size: 0.78rem;
        font-weight: 900;
        white-space: nowrap;
    }

    .status-completed {
        background: #dcfce7;
        color: #15803d;
    }

    .status-pending {
        background: #fef3c7;
        color: #92400e;
    }

    .status-other {
        background: #f1f5f9;
        color: #475569;
    }

    .paid-chip {
        display: inline-flex;
        align-items: center;
        gap: 6px;
        border-radius: 999px;
        padding: 0.42rem 0.72rem;
        font-size: 0.78rem;
        font-weight: 900;
        background: #dcfce7;
        color: #15803d;
        white-space: nowrap;
    }

    .schedule-table .btn {
        border-radius: 11px;
        font-weight: 850;
        white-space: nowrap;
    }

    .empty-state {
        padding: 3.5rem 1rem;
        text-align: center;
        color: #64748b;
    }

    .empty-state i {
        display: block;
        font-size: 2.6rem;
        color: #94a3b8;
        margin-bottom: 0.75rem;
    }

    .mobile-schedule-list {
        display: none;
        padding: 16px;
    }

    .mobile-schedule-card {
        border: 1px solid #e5e7eb;
        border-radius: 18px;
        background: #ffffff;
        box-shadow: 0 8px 22px rgba(15, 23, 42, 0.04);
        padding: 15px;
        margin-bottom: 12px;
    }

    .mobile-schedule-head {
        display: flex;
        justify-content: space-between;
        align-items: flex-start;
        gap: 1rem;
        margin-bottom: 12px;
    }

    .mobile-schedule-meta {
        display: grid;
        gap: 0.55rem;
        padding-top: 0.85rem;
        margin-top: 0.85rem;
        border-top: 1px solid #e5e7eb;
    }

    .mobile-row {
        display: flex;
        justify-content: space-between;
        gap: 1rem;
        font-size: 0.84rem;
    }

    .mobile-row span:first-child {
        color: #64748b;
        font-weight: 850;
        flex-shrink: 0;
    }

    .mobile-row span:last-child {
        color: #0f172a;
        font-weight: 750;
        text-align: right;
        word-break: break-word;
    }

    .pagination-wrapper {
        padding: 16px 20px;
        border-top: 1px solid #e5e7eb;
        background: #ffffff;
        display: flex;
        align-items: center;
        justify-content: space-between;
        gap: 1rem;
        flex-wrap: wrap;
    }

    .pagination-info {
        color: #64748b;
        font-size: 0.84rem;
        font-weight: 750;
    }

    .pagination {
        margin-bottom: 0;
        gap: 4px;
        flex-wrap: wrap;
    }

    .pagination .page-link {
        border-radius: 10px;
        font-weight: 850;
        color: #1d4ed8;
        border-color: #dbeafe;
        min-width: 38px;
        text-align: center;
    }

    .pagination .page-item.active .page-link {
        background: #1d4ed8;
        border-color: #1d4ed8;
        color: #ffffff;
    }

    .pagination .page-item.disabled .page-link {
        color: #94a3b8;
        background: #f8fafc;
        border-color: #e5e7eb;
    }

    @media (max-width: 1200px) {
        .repayment-stat-grid {
            grid-template-columns: repeat(2, minmax(0, 1fr));
        }
    }

    @media (max-width: 767px) {
        .repayment-hero {
            padding: 22px;
            border-radius: 20px;
        }

        .repayment-hero-content {
            align-items: stretch;
            flex-direction: column;
        }

        .repayment-hero-actions {
            width: 100%;
            flex-direction: column;
        }

        .repayment-hero-actions .btn {
            width: 100%;
        }

        .repayment-stat-grid {
            grid-template-columns: 1fr;
        }

        .repayment-card-header {
            align-items: flex-start;
            flex-direction: column;
        }

        .desktop-schedule-table {
            display: none;
        }

        .mobile-schedule-list {
            display: block;
        }

        .pagination-wrapper {
            align-items: stretch;
            flex-direction: column;
        }

        .pagination {
            justify-content: center;
        }
    }

    @media (max-width: 480px) {
        .repayment-title {
            font-size: 1.65rem;
        }

        .stat-value.money {
            font-size: 1.18rem;
        }
    }
</style>

<div class="repayment-page">

    <section class="repayment-hero">
        <div class="repayment-hero-content">
            <div>
                <div class="repayment-eyebrow">
                    <i class="bi bi-calendar3"></i>
                    Repayment Management
                </div>

                <h1 class="repayment-title">Repayment Schedule</h1>

                <p class="repayment-subtitle">
                    Track EMI due dates, installment status, payment dates, and outstanding repayment obligations
                    for application APP-<fmt:formatNumber value="${displayApplicationId}" pattern="000000" />.
                </p>
            </div>

            <div class="repayment-hero-actions">
                <a href="${pageContext.request.contextPath}/repayments/outstanding/${displayApplicationId}"
                   class="btn btn-hero-light">
                    <i class="bi bi-wallet2 me-2"></i>Outstanding Balance
                </a>

                <a href="${pageContext.request.contextPath}/loan-applications"
                   class="btn btn-hero-outline">
                    <i class="bi bi-arrow-left me-2"></i>Back to Applications
                </a>
            </div>
        </div>
    </section>

    <section class="repayment-stat-grid">

        <div class="repayment-stat-card customer">
            <div class="stat-top">
                <div>
                    <div class="stat-label">Customer</div>
                    <h2 class="stat-value">
                        <c:choose>
                            <c:when test="${not empty application.customer.name}">
                                <c:out value="${application.customer.name}" />
                            </c:when>
                            <c:otherwise>Not available</c:otherwise>
                        </c:choose>
                    </h2>
                </div>

                <div class="stat-icon bg-primary-subtle text-primary">
                    <i class="bi bi-person"></i>
                </div>
            </div>

            <div class="stat-footer">
                <i class="bi bi-hash"></i>
                APP-<fmt:formatNumber value="${displayApplicationId}" pattern="000000" />
            </div>
        </div>

        <div class="repayment-stat-card product">
            <div class="stat-top">
                <div>
                    <div class="stat-label">Loan Product</div>
                    <h2 class="stat-value">
                        <c:choose>
                            <c:when test="${not empty application.loanProduct.productName}">
                                <c:out value="${application.loanProduct.productName}" />
                            </c:when>
                            <c:otherwise>Not available</c:otherwise>
                        </c:choose>
                    </h2>
                </div>

                <div class="stat-icon bg-success-subtle text-success">
                    <i class="bi bi-grid-3x3-gap"></i>
                </div>
            </div>

            <div class="stat-footer">
                <i class="bi bi-link-45deg"></i>
                Linked loan scheme
            </div>
        </div>

        <div class="repayment-stat-card amount">
            <div class="stat-top">
                <div>
                    <div class="stat-label">Loan Amount</div>
                    <h2 class="stat-value money info">
                        &#8377;
                        <fmt:formatNumber value="${application.loanAmount}" type="number" minFractionDigits="2" maxFractionDigits="2" />
                    </h2>
                </div>

                <div class="stat-icon bg-info-subtle text-info">
                    <i class="bi bi-cash-stack"></i>
                </div>
            </div>

            <div class="stat-footer">
                <i class="bi bi-bank"></i>
                Sanctioned amount
            </div>
        </div>

        <div class="repayment-stat-card outstanding">
            <div class="stat-top">
                <div>
                    <div class="stat-label">Outstanding</div>
                    <h2 class="stat-value money danger">
                        &#8377;
                        <fmt:formatNumber value="${outstandingBalance}" type="number" minFractionDigits="2" maxFractionDigits="2" />
                    </h2>
                </div>

                <div class="stat-icon bg-danger-subtle text-danger">
                    <i class="bi bi-exclamation-circle"></i>
                </div>
            </div>

            <div class="stat-footer">
                <i class="bi bi-clock-history"></i>
                Remaining repayment
            </div>
        </div>

    </section>

    <section class="repayment-card">
        <div class="repayment-card-header">
            <div>
                <h2 class="repayment-card-title">
                    <i class="bi bi-table text-primary"></i>
                    EMI Schedule
                </h2>
                <p class="repayment-card-subtitle">
                    Showing installment records with payment status and actions.
                </p>
            </div>

            <span class="schedule-count-badge">
                <i class="bi bi-list-ol"></i>
                ${totalItems} installments
            </span>
        </div>

        <c:choose>
            <c:when test="${empty schedule}">
                <div class="empty-state">
                    <i class="bi bi-calendar-x"></i>
                    <h5 class="fw-bold mb-1">No repayment schedule found</h5>
                    <p class="mb-0">There are no EMI records available for this application.</p>
                </div>
            </c:when>

            <c:otherwise>

                <div class="table-responsive desktop-schedule-table">
                    <table class="table table-hover mb-0 schedule-table">
                        <thead>
                        <tr>
                            <th>Repayment ID</th>
                            <th>EMI</th>
                            <th>Due Date</th>
                            <th>Amount Due</th>
                            <th>Payment Date</th>
                            <th>Status</th>
                            <th class="text-end">Action</th>
                        </tr>
                        </thead>

                        <tbody>
                        <c:forEach var="r" items="${schedule}" varStatus="loop">
                            <tr>
                                <td>
                                    <span class="repayment-id-badge">
                                        REP-<fmt:formatNumber value="${r.repaymentId}" pattern="000000" />
                                    </span>
                                </td>

                                <td>
                                    <div class="emi-title">
                                        EMI ${startItem + loop.index}
                                    </div>
                                    <div class="emi-subtitle">Installment</div>
                                </td>

                                <td>
                                    <span class="fw-semibold">
                                        <c:out value="${r.dueDate}" />
                                    </span>
                                </td>

                                <td>
                                    <span class="amount-due">
                                        &#8377;
                                        <fmt:formatNumber value="${r.amountDue}" type="number" minFractionDigits="2" maxFractionDigits="2" />
                                    </span>
                                </td>

                                <td>
                                    <c:choose>
                                        <c:when test="${r.paymentDate != null}">
                                            <span class="fw-semibold text-success">
                                                <c:out value="${r.paymentDate}" />
                                            </span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="text-muted">Not paid</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>

                                <td>
                                    <c:choose>
                                        <c:when test="${r.paymentStatus == 'COMPLETED'}">
                                            <span class="status-badge status-completed">
                                                <i class="bi bi-check-circle"></i>Completed
                                            </span>
                                        </c:when>

                                        <c:when test="${r.paymentStatus == 'PENDING'}">
                                            <span class="status-badge status-pending">
                                                <i class="bi bi-hourglass-split"></i>Pending
                                            </span>
                                        </c:when>

                                        <c:otherwise>
                                            <span class="status-badge status-other">
                                                <c:out value="${r.paymentStatus}" />
                                            </span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>

                                <td class="text-end">
                                    <c:choose>
                                        <c:when test="${r.paymentStatus == 'PENDING'}">
                                            <form method="post"
                                                  action="${pageContext.request.contextPath}/repayments/${r.repaymentId}/pay"
                                                  class="d-inline"
                                                  onsubmit="return confirm('Mark EMI ${startItem + loop.index} as paid?')">

                                                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                                                <input type="hidden" name="applicationId" value="${displayApplicationId}" />

                                                <button type="submit" class="btn btn-sm btn-success">
                                                    <i class="bi bi-check2-circle me-1"></i>Mark Paid
                                                </button>
                                            </form>
                                        </c:when>

                                        <c:when test="${r.paymentStatus == 'COMPLETED'}">
                                            <span class="paid-chip">
                                                <i class="bi bi-shield-check"></i>Paid
                                            </span>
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

                <div class="mobile-schedule-list">
                    <c:forEach var="r" items="${schedule}" varStatus="loop">
                        <div class="mobile-schedule-card">
                            <div class="mobile-schedule-head">
                                <div>
                                    <div class="emi-title">EMI ${startItem + loop.index}</div>
                                    <div class="emi-subtitle">
                                        REP-<fmt:formatNumber value="${r.repaymentId}" pattern="000000" />
                                    </div>
                                </div>

                                <c:choose>
                                    <c:when test="${r.paymentStatus == 'COMPLETED'}">
                                        <span class="status-badge status-completed">
                                            <i class="bi bi-check-circle"></i>Completed
                                        </span>
                                    </c:when>

                                    <c:when test="${r.paymentStatus == 'PENDING'}">
                                        <span class="status-badge status-pending">
                                            <i class="bi bi-hourglass-split"></i>Pending
                                        </span>
                                    </c:when>

                                    <c:otherwise>
                                        <span class="status-badge status-other">
                                            <c:out value="${r.paymentStatus}" />
                                        </span>
                                    </c:otherwise>
                                </c:choose>
                            </div>

                            <div class="mobile-schedule-meta">
                                <div class="mobile-row">
                                    <span>Due Date</span>
                                    <span><c:out value="${r.dueDate}" /></span>
                                </div>

                                <div class="mobile-row">
                                    <span>Amount Due</span>
                                    <span>
                                        &#8377;
                                        <fmt:formatNumber value="${r.amountDue}" type="number" minFractionDigits="2" maxFractionDigits="2" />
                                    </span>
                                </div>

                                <div class="mobile-row">
                                    <span>Payment Date</span>
                                    <span>
                                        <c:choose>
                                            <c:when test="${r.paymentDate != null}">
                                                <c:out value="${r.paymentDate}" />
                                            </c:when>
                                            <c:otherwise>Not paid</c:otherwise>
                                        </c:choose>
                                    </span>
                                </div>
                            </div>

                            <c:if test="${r.paymentStatus == 'PENDING'}">
                                <form method="post"
                                      action="${pageContext.request.contextPath}/repayments/${r.repaymentId}/pay"
                                      class="mt-3"
                                      onsubmit="return confirm('Mark EMI ${startItem + loop.index} as paid?')">

                                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                                    <input type="hidden" name="applicationId" value="${displayApplicationId}" />

                                    <button type="submit" class="btn btn-success w-100">
                                        <i class="bi bi-check2-circle me-2"></i>Mark Paid
                                    </button>
                                </form>
                            </c:if>
                        </div>
                    </c:forEach>
                </div>

                <div class="pagination-wrapper">
                    <div class="pagination-info">
                        Showing ${startItem} to ${endItem} of ${totalItems} installments
                    </div>

                    <c:if test="${totalPages > 1}">
                        <nav aria-label="Repayment schedule pagination">
                            <ul class="pagination">

                                <li class="page-item ${currentPage == 0 ? 'disabled' : ''}">
                                    <a class="page-link"
                                       href="${pageContext.request.contextPath}/repayments/schedule/${displayApplicationId}?page=${currentPage - 1}&size=${pageSize}">
                                        Previous
                                    </a>
                                </li>

                                <c:forEach begin="0" end="${totalPages - 1}" var="i">
                                    <li class="page-item ${i == currentPage ? 'active' : ''}">
                                        <a class="page-link"
                                           href="${pageContext.request.contextPath}/repayments/schedule/${displayApplicationId}?page=${i}&size=${pageSize}">
                                            ${i + 1}
                                        </a>
                                    </li>
                                </c:forEach>

                                <li class="page-item ${currentPage + 1 >= totalPages ? 'disabled' : ''}">
                                    <a class="page-link"
                                       href="${pageContext.request.contextPath}/repayments/schedule/${displayApplicationId}?page=${currentPage + 1}&size=${pageSize}">
                                        Next
                                    </a>
                                </li>

                            </ul>
                        </nav>
                    </c:if>
                </div>

            </c:otherwise>
        </c:choose>
    </section>

</div>

<%@ include file="../footer.jsp" %>