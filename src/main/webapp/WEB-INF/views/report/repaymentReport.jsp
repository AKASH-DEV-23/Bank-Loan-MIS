<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="../header.jsp" %>

<style>
    .repayment-page-header {
        display: flex;
        flex-wrap: wrap;
        justify-content: space-between;
        align-items: flex-end;
        gap: 1rem;
        margin-bottom: 1.5rem;
    }

    .repayment-header-actions {
        display: flex;
        flex-wrap: wrap;
        gap: 0.6rem;
    }

    .repayment-hero {
        position: relative;
        overflow: hidden;
        border-radius: 22px;
        padding: 24px;
        margin-bottom: 1.25rem;
        background:
            radial-gradient(circle at top right, rgba(34, 197, 94, 0.24), transparent 34%),
            linear-gradient(135deg, #0f172a 0%, #15803d 58%, #0891b2 100%);
        color: #ffffff;
        box-shadow: 0 18px 42px rgba(15, 23, 42, 0.18);
    }

    .repayment-hero::after {
        content: "";
        position: absolute;
        width: 220px;
        height: 220px;
        border-radius: 50%;
        right: -80px;
        bottom: -90px;
        background: rgba(255, 255, 255, 0.12);
    }

    .repayment-hero-content {
        position: relative;
        z-index: 2;
        display: flex;
        justify-content: space-between;
        align-items: center;
        gap: 1rem;
        flex-wrap: wrap;
    }

    .repayment-hero-title {
        font-size: 1.35rem;
        font-weight: 900;
        margin-bottom: 6px;
        letter-spacing: -0.4px;
    }

    .repayment-hero-text {
        color: rgba(255, 255, 255, 0.78);
        margin-bottom: 0;
        max-width: 760px;
        font-size: 0.92rem;
        line-height: 1.6;
    }

    .repayment-hero-badge {
        background: rgba(255, 255, 255, 0.16);
        color: #ffffff;
        border: 1px solid rgba(255, 255, 255, 0.22);
        border-radius: 999px;
        padding: 8px 13px;
        font-size: 0.78rem;
        font-weight: 850;
        display: inline-flex;
        align-items: center;
        gap: 7px;
        white-space: nowrap;
    }

    .repayment-stat-grid {
        display: grid;
        grid-template-columns: repeat(5, minmax(0, 1fr));
        gap: 1rem;
        margin-bottom: 1.25rem;
    }

    .repayment-stat-card {
        background: #ffffff;
        border: 1px solid #e5e7eb;
        border-radius: 18px;
        padding: 1rem;
        box-shadow: 0 8px 22px rgba(15, 23, 42, 0.04);
        transition: all 0.22s ease;
    }

    .repayment-stat-card:hover {
        transform: translateY(-2px);
        box-shadow: 0 14px 30px rgba(15, 23, 42, 0.08);
    }

    .repayment-stat-card .stat-label {
        color: #64748b;
        font-size: 0.76rem;
        font-weight: 800;
        text-transform: uppercase;
        letter-spacing: 0.04em;
        margin-bottom: 0.35rem;
    }

    .repayment-stat-card .stat-value {
        font-size: 1.35rem;
        font-weight: 900;
        color: #0f172a;
        line-height: 1.15;
        word-break: break-word;
    }

    .repayment-stat-card .stat-icon {
        width: 40px;
        height: 40px;
        border-radius: 14px;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        font-size: 1.1rem;
        flex-shrink: 0;
    }

    .repayment-toolbar {
        display: flex;
        flex-wrap: wrap;
        gap: 0.75rem;
        align-items: center;
        justify-content: space-between;
        margin-bottom: 1rem;
    }

    .repayment-search-form {
        display: flex;
        flex-wrap: wrap;
        align-items: center;
        gap: 0.6rem;
    }

    .repayment-search {
        position: relative;
        max-width: 380px;
        width: 100%;
    }

    .repayment-search i {
        position: absolute;
        left: 13px;
        top: 50%;
        transform: translateY(-50%);
        color: #64748b;
        font-size: 0.9rem;
    }

    .repayment-search input {
        padding-left: 38px;
        border-radius: 12px;
        border: 1px solid #e2e8f0;
        font-size: 0.9rem;
        min-width: 300px;
    }

    .repayment-filter,
    .repayment-page-size {
        border-radius: 12px;
        border: 1px solid #e2e8f0;
        padding: 9px 12px;
        font-size: 0.9rem;
        background: #ffffff;
    }

    .repayment-avatar {
        width: 42px;
        height: 42px;
        border-radius: 14px;
        background: linear-gradient(135deg, #16a34a, #06b6d4);
        color: #ffffff;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        font-weight: 900;
        flex-shrink: 0;
        box-shadow: 0 8px 18px rgba(22, 163, 74, 0.22);
    }

    .customer-name {
        font-weight: 850;
        color: #0f172a;
    }

    .customer-subtext {
        font-size: 0.76rem;
        color: #64748b;
    }

    .record-id {
        font-size: 0.72rem;
        color: #94a3b8;
        margin-top: 2px;
    }

    .application-pill {
        display: inline-flex;
        align-items: center;
        gap: 6px;
        border-radius: 999px;
        padding: 5px 10px;
        background: #f8fafc;
        border: 1px solid #e5e7eb;
        color: #334155;
        font-size: 0.8rem;
        font-weight: 800;
    }

    .amount-text {
        font-weight: 900;
        color: #0f172a;
    }

    .status-badge {
        border-radius: 999px;
        padding: 6px 10px;
        font-size: 0.75rem;
        font-weight: 850;
        display: inline-flex;
        align-items: center;
        gap: 5px;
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

    .repayment-table th {
        font-size: 0.76rem;
        text-transform: uppercase;
        letter-spacing: 0.04em;
        color: #475569;
        background: #f8fafc;
        white-space: nowrap;
    }

    .repayment-table td {
        vertical-align: middle;
        font-size: 0.9rem;
    }

    .repayment-mobile-list {
        display: none;
    }

    .repayment-mobile-card {
        background: #ffffff;
        border: 1px solid #e5e7eb;
        border-radius: 16px;
        padding: 1rem;
        box-shadow: 0 8px 22px rgba(15, 23, 42, 0.04);
        margin-bottom: 0.85rem;
    }

    .repayment-mobile-meta {
        display: grid;
        gap: 0.55rem;
        margin-top: 0.9rem;
        padding-top: 0.9rem;
        border-top: 1px solid #e5e7eb;
    }

    .repayment-mobile-meta-row {
        display: flex;
        justify-content: space-between;
        align-items: center;
        gap: 1rem;
        font-size: 0.85rem;
    }

    .repayment-mobile-meta-row span:first-child {
        color: #64748b;
        font-weight: 800;
        flex-shrink: 0;
    }

    .repayment-mobile-meta-row span:last-child {
        text-align: right;
        word-break: break-word;
    }

    .empty-state {
        padding: 3.5rem 1rem;
        text-align: center;
        color: #64748b;
    }

    .empty-state i {
        font-size: 2.5rem;
        display: block;
        margin-bottom: 0.75rem;
        color: #94a3b8;
    }

    .pagination-wrapper {
        display: flex;
        flex-wrap: wrap;
        justify-content: space-between;
        align-items: center;
        gap: 1rem;
        padding: 1rem;
        border-top: 1px solid #e5e7eb;
        background: #ffffff;
    }

    .pagination-info {
        color: #64748b;
        font-size: 0.85rem;
        font-weight: 650;
    }

    .pagination {
        flex-wrap: wrap;
        gap: 4px;
    }

    .pagination .page-link {
        min-width: 38px;
        height: 38px;
        border-radius: 10px;
        margin: 0;
        font-weight: 750;
        color: #2563eb;
        display: inline-flex;
        align-items: center;
        justify-content: center;
    }

    .pagination .page-item.active .page-link {
        background: #2563eb;
        border-color: #2563eb;
        color: #ffffff;
    }

    .pagination .page-item.disabled .page-link {
        color: #94a3b8;
        background: #f8fafc;
    }

    @media (max-width: 1400px) {
        .repayment-stat-grid {
            grid-template-columns: repeat(3, minmax(0, 1fr));
        }
    }

    @media (max-width: 991px) {
        .repayment-stat-grid {
            grid-template-columns: repeat(2, minmax(0, 1fr));
        }

        .repayment-page-header {
            align-items: flex-start;
        }

        .repayment-header-actions,
        .repayment-header-actions .btn {
            width: 100%;
        }

        .repayment-search,
        .repayment-search input {
            max-width: 100%;
            min-width: 100%;
        }

        .repayment-search-form {
            width: 100%;
        }

        .repayment-search-form .btn,
        .repayment-search-form select {
            width: 100%;
        }
    }

    @media (max-width: 767px) {
        .repayment-stat-grid {
            grid-template-columns: 1fr;
        }

        .desktop-table-wrapper {
            display: none;
        }

        .repayment-mobile-list {
            display: block;
        }

        .card-body {
            padding: 1rem !important;
        }

        .repayment-toolbar {
            align-items: stretch;
        }

        .repayment-toolbar > div:last-child {
            width: 100%;
        }

        .pagination-wrapper {
            align-items: stretch;
            flex-direction: column;
        }

        .pagination {
            justify-content: center;
            flex-wrap: wrap;
        }

        .repayment-hero {
            padding: 20px;
        }
    }

    @media (max-width: 576px) {
        .pagination-wrapper {
            text-align: center;
        }

        .pagination-info {
            width: 100%;
            text-align: center;
        }

        .pagination .page-link {
            min-width: 34px;
            height: 34px;
            font-size: 0.82rem;
        }
    }
</style>

<div class="repayment-page-header">
    <div>
        <h1 class="page-title">
            <i class="bi bi-cash-stack text-success me-2"></i>Repayment Report
        </h1>
        <p class="page-subtitle">
            Monitor EMI schedules, completed payments, pending dues, and collection performance.
        </p>
    </div>

    <div class="repayment-header-actions">
        <a href="${pageContext.request.contextPath}/reports/loans" class="btn btn-outline-primary">
            <i class="bi bi-bar-chart me-2"></i>Loan Report
        </a>

        <a href="${pageContext.request.contextPath}/reports/outstanding-loans" class="btn btn-outline-warning">
            <i class="bi bi-exclamation-circle me-2"></i>Outstanding Loans
        </a>
    </div>
</div>

<div class="repayment-hero">
    <div class="repayment-hero-content">
        <div>
            <div class="repayment-hero-title">Repayment Performance Overview</div>
            <p class="repayment-hero-text">
                This report shows collection progress, pending EMI exposure, payment dates,
                and repayment-level details with search, filtering, and pagination.
            </p>
        </div>

        <div class="repayment-hero-badge">
            <i class="bi bi-shield-check"></i>
            Finance Report
        </div>
    </div>
</div>

<div class="repayment-stat-grid">
    <div class="repayment-stat-card">
        <div class="d-flex justify-content-between align-items-center">
            <div>
                <div class="stat-label">Total EMIs</div>
                <div class="stat-value">${totalRepayments}</div>
            </div>
            <div class="stat-icon bg-primary-subtle text-primary">
                <i class="bi bi-list-check"></i>
            </div>
        </div>
    </div>

    <div class="repayment-stat-card">
        <div class="d-flex justify-content-between align-items-center">
            <div>
                <div class="stat-label">Completed</div>
                <div class="stat-value">${completedRepayments}</div>
            </div>
            <div class="stat-icon bg-success-subtle text-success">
                <i class="bi bi-check-circle"></i>
            </div>
        </div>
    </div>

    <div class="repayment-stat-card">
        <div class="d-flex justify-content-between align-items-center">
            <div>
                <div class="stat-label">Pending</div>
                <div class="stat-value">${pendingRepayments}</div>
            </div>
            <div class="stat-icon bg-warning-subtle text-warning">
                <i class="bi bi-hourglass-split"></i>
            </div>
        </div>
    </div>

    <div class="repayment-stat-card">
        <div class="d-flex justify-content-between align-items-center">
            <div>
                <div class="stat-label">Collected</div>
                <div class="stat-value">&#8377; ${totalCollected}</div>
            </div>
            <div class="stat-icon bg-info-subtle text-info">
                <i class="bi bi-cash-coin"></i>
            </div>
        </div>
    </div>

    <div class="repayment-stat-card">
        <div class="d-flex justify-content-between align-items-center">
            <div>
                <div class="stat-label">Outstanding</div>
                <div class="stat-value">&#8377; ${totalOutstanding}</div>
            </div>
            <div class="stat-icon bg-danger-subtle text-danger">
                <i class="bi bi-exclamation-circle"></i>
            </div>
        </div>
    </div>
</div>

<div class="card">
    <div class="card-header">
        <div class="repayment-toolbar">
            <div class="fw-bold">
                <i class="bi bi-table me-2 text-success"></i>Repayment Details
            </div>

            <form method="get"
                  action="${pageContext.request.contextPath}/reports/repayments"
                  class="repayment-search-form">

                <input type="hidden" name="page" value="0" />

                <div class="repayment-search">
                    <i class="bi bi-search"></i>
                    <input type="text"
                           class="form-control"
                           name="keyword"
                           value="${keyword}"
                           placeholder="Search customer, email, application ID...">
                </div>

                <select name="status"
                        class="repayment-filter"
                        onchange="this.form.submit()">
                    <option value="" ${empty status ? 'selected' : ''}>All Status</option>
                    <option value="PENDING" ${status == 'PENDING' ? 'selected' : ''}>Pending</option>
                    <option value="COMPLETED" ${status == 'COMPLETED' ? 'selected' : ''}>Completed</option>
                </select>

                <select name="size"
                        class="repayment-page-size"
                        onchange="this.form.submit()">
                    <option value="5" ${pageSize == 5 ? 'selected' : ''}>5 / page</option>
                    <option value="10" ${pageSize == 10 ? 'selected' : ''}>10 / page</option>
                    <option value="20" ${pageSize == 20 ? 'selected' : ''}>20 / page</option>
                    <option value="50" ${pageSize == 50 ? 'selected' : ''}>50 / page</option>
                </select>

                <button type="submit" class="btn btn-success">
                    <i class="bi bi-search me-1"></i>Search
                </button>

                <c:if test="${not empty keyword or not empty status}">
                    <a href="${pageContext.request.contextPath}/reports/repayments"
                       class="btn btn-outline-secondary">
                        Clear
                    </a>
                </c:if>

                <span class="badge bg-success-subtle text-success">
                    ${filteredRepayments} results
                </span>
            </form>
        </div>
    </div>

    <div class="card-body p-0">
        <c:choose>
            <c:when test="${empty repayments}">
                <div class="empty-state">
                    <i class="bi bi-inbox"></i>
                    <h5 class="fw-bold mb-1">No repayments found</h5>

                    <c:choose>
                        <c:when test="${not empty keyword or not empty status}">
                            <p class="mb-3">No repayment matched the selected search or filter.</p>
                            <a href="${pageContext.request.contextPath}/reports/repayments"
                               class="btn btn-outline-secondary">
                                Clear Filters
                            </a>
                        </c:when>
                        <c:otherwise>
                            <p class="mb-0">Repayment records will appear here after repayment schedules are generated.</p>
                        </c:otherwise>
                    </c:choose>
                </div>
            </c:when>

            <c:otherwise>
                <div class="table-responsive desktop-table-wrapper">
                    <table class="table table-hover mb-0 repayment-table">
                        <thead>
                        <tr>
                            <th>S.No</th>
                            <th>Customer</th>
                            <th>Application</th>
                            <th>Due Date</th>
                            <th>Amount</th>
                            <th>Payment Date</th>
                            <th>Status</th>
                        </tr>
                        </thead>

                        <tbody>
                        <c:forEach var="r" items="${repayments}" varStatus="loop">
                            <tr>
                                <td class="fw-bold text-muted">
                                    ${currentPage * pageSize + loop.count}
                                </td>

                                <td>
                                    <div class="d-flex align-items-center gap-3">
                                        <div class="repayment-avatar">
                                            <c:choose>
                                                <c:when test="${not empty r.loanApplication.customer.name}">
                                                    ${r.loanApplication.customer.name.substring(0,1).toUpperCase()}
                                                </c:when>
                                                <c:otherwise>C</c:otherwise>
                                            </c:choose>
                                        </div>

                                        <div>
                                            <div class="customer-name">${r.loanApplication.customer.name}</div>
                                            <div class="customer-subtext">${r.loanApplication.customer.email}</div>
                                            <div class="record-id">Repayment ID: #${r.repaymentId}</div>
                                        </div>
                                    </div>
                                </td>

                                <td>
                                    <span class="application-pill">
                                        <i class="bi bi-file-earmark-text"></i>
                                        Application #${r.loanApplication.applicationId}
                                    </span>
                                </td>

                                <td>${r.dueDate}</td>

                                <td>
                                    <span class="amount-text">&#8377; ${r.amountDue}</span>
                                </td>

                                <td>
                                    <c:choose>
                                        <c:when test="${r.paymentDate != null}">
                                            ${r.paymentDate}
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
                                        <c:otherwise>
                                            <span class="status-badge status-pending">
                                                <i class="bi bi-hourglass-split"></i>Pending
                                            </span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </div>

                <div class="repayment-mobile-list">
                    <c:forEach var="r" items="${repayments}" varStatus="loop">
                        <div class="repayment-mobile-card">
                            <div class="d-flex justify-content-between align-items-start gap-3">
                                <div class="d-flex align-items-center gap-3">
                                    <div class="repayment-avatar">
                                        <c:choose>
                                            <c:when test="${not empty r.loanApplication.customer.name}">
                                                ${r.loanApplication.customer.name.substring(0,1).toUpperCase()}
                                            </c:when>
                                            <c:otherwise>C</c:otherwise>
                                        </c:choose>
                                    </div>

                                    <div>
                                        <div class="customer-name">${r.loanApplication.customer.name}</div>
                                        <div class="customer-subtext">
                                            Repayment No: ${currentPage * pageSize + loop.count}
                                        </div>
                                        <div class="record-id">Repayment ID: #${r.repaymentId}</div>
                                    </div>
                                </div>

                                <c:choose>
                                    <c:when test="${r.paymentStatus == 'COMPLETED'}">
                                        <span class="status-badge status-completed">
                                            <i class="bi bi-check-circle"></i>Completed
                                        </span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="status-badge status-pending">
                                            <i class="bi bi-hourglass-split"></i>Pending
                                        </span>
                                    </c:otherwise>
                                </c:choose>
                            </div>

                            <div class="repayment-mobile-meta">
                                <div class="repayment-mobile-meta-row">
                                    <span>Application</span>
                                    <span>#${r.loanApplication.applicationId}</span>
                                </div>

                                <div class="repayment-mobile-meta-row">
                                    <span>Due Date</span>
                                    <span>${r.dueDate}</span>
                                </div>

                                <div class="repayment-mobile-meta-row">
                                    <span>Amount</span>
                                    <span>&#8377; ${r.amountDue}</span>
                                </div>

                                <div class="repayment-mobile-meta-row">
                                    <span>Payment Date</span>
                                    <span>
                                        <c:choose>
                                            <c:when test="${r.paymentDate != null}">
                                                ${r.paymentDate}
                                            </c:when>
                                            <c:otherwise>
                                                Not paid
                                            </c:otherwise>
                                        </c:choose>
                                    </span>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>

                <!-- Smart Pagination -->
                <div class="pagination-wrapper">
                    <div class="pagination-info">
                        Showing page ${currentPage + 1} of ${totalPages}
                        &middot; Total ${filteredRepayments} repayments
                    </div>

                    <c:if test="${totalPages > 1}">
                        <nav aria-label="Repayment report pagination">
                            <ul class="pagination mb-0">

                                <!-- Previous -->
                                <c:url var="previousPageUrl" value="/reports/repayments">
                                    <c:param name="page" value="${currentPage - 1}" />
                                    <c:param name="size" value="${pageSize}" />
                                    <c:param name="keyword" value="${keyword}" />
                                    <c:param name="status" value="${status}" />
                                </c:url>

                                <li class="page-item ${currentPage == 0 ? 'disabled' : ''}">
                                    <c:choose>
                                        <c:when test="${currentPage == 0}">
                                            <span class="page-link">
                                                <i class="bi bi-chevron-left"></i>
                                            </span>
                                        </c:when>
                                        <c:otherwise>
                                            <a class="page-link" href="${previousPageUrl}">
                                                <i class="bi bi-chevron-left"></i>
                                            </a>
                                        </c:otherwise>
                                    </c:choose>
                                </li>

                                <!-- First Page -->
                                <c:url var="firstPageUrl" value="/reports/repayments">
                                    <c:param name="page" value="0" />
                                    <c:param name="size" value="${pageSize}" />
                                    <c:param name="keyword" value="${keyword}" />
                                    <c:param name="status" value="${status}" />
                                </c:url>

                                <li class="page-item ${currentPage == 0 ? 'active' : ''}">
                                    <a class="page-link" href="${firstPageUrl}">1</a>
                                </li>

                                <!-- Left Dots -->
                                <c:if test="${currentPage > 3}">
                                    <li class="page-item disabled">
                                        <span class="page-link">...</span>
                                    </li>
                                </c:if>

                                <!-- Middle Pages -->
                                <c:set var="startPage" value="${currentPage - 1}" />
                                <c:set var="endPage" value="${currentPage + 1}" />

                                <c:if test="${startPage < 1}">
                                    <c:set var="startPage" value="1" />
                                </c:if>

                                <c:if test="${endPage > totalPages - 2}">
                                    <c:set var="endPage" value="${totalPages - 2}" />
                                </c:if>

                                <c:if test="${totalPages > 2 && startPage <= endPage}">
                                    <c:forEach begin="${startPage}" end="${endPage}" var="pageNo">
                                        <c:url var="pageUrl" value="/reports/repayments">
                                            <c:param name="page" value="${pageNo}" />
                                            <c:param name="size" value="${pageSize}" />
                                            <c:param name="keyword" value="${keyword}" />
                                            <c:param name="status" value="${status}" />
                                        </c:url>

                                        <li class="page-item ${pageNo == currentPage ? 'active' : ''}">
                                            <a class="page-link" href="${pageUrl}">
                                                ${pageNo + 1}
                                            </a>
                                        </li>
                                    </c:forEach>
                                </c:if>

                                <!-- Right Dots -->
                                <c:if test="${currentPage < totalPages - 4}">
                                    <li class="page-item disabled">
                                        <span class="page-link">...</span>
                                    </li>
                                </c:if>

                                <!-- Last Page -->
                                <c:if test="${totalPages > 1}">
                                    <c:url var="lastPageUrl" value="/reports/repayments">
                                        <c:param name="page" value="${totalPages - 1}" />
                                        <c:param name="size" value="${pageSize}" />
                                        <c:param name="keyword" value="${keyword}" />
                                        <c:param name="status" value="${status}" />
                                    </c:url>

                                    <li class="page-item ${currentPage == totalPages - 1 ? 'active' : ''}">
                                        <a class="page-link" href="${lastPageUrl}">
                                            ${totalPages}
                                        </a>
                                    </li>
                                </c:if>

                                <!-- Next -->
                                <c:url var="nextPageUrl" value="/reports/repayments">
                                    <c:param name="page" value="${currentPage + 1}" />
                                    <c:param name="size" value="${pageSize}" />
                                    <c:param name="keyword" value="${keyword}" />
                                    <c:param name="status" value="${status}" />
                                </c:url>

                                <li class="page-item ${currentPage + 1 >= totalPages ? 'disabled' : ''}">
                                    <c:choose>
                                        <c:when test="${currentPage + 1 >= totalPages}">
                                            <span class="page-link">
                                                <i class="bi bi-chevron-right"></i>
                                            </span>
                                        </c:when>
                                        <c:otherwise>
                                            <a class="page-link" href="${nextPageUrl}">
                                                <i class="bi bi-chevron-right"></i>
                                            </a>
                                        </c:otherwise>
                                    </c:choose>
                                </li>

                            </ul>
                        </nav>
                    </c:if>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<%@ include file="../footer.jsp" %>