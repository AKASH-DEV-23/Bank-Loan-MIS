<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="../header.jsp" %>

<style>
    .outstanding-page-header {
        display: flex;
        flex-wrap: wrap;
        justify-content: space-between;
        align-items: flex-end;
        gap: 1rem;
        margin-bottom: 1.5rem;
    }

    .outstanding-header-actions {
        display: flex;
        flex-wrap: wrap;
        gap: 0.6rem;
    }

    .outstanding-hero {
        position: relative;
        overflow: hidden;
        border-radius: 22px;
        padding: 24px;
        margin-bottom: 1.25rem;
        background:
            radial-gradient(circle at top right, rgba(245, 158, 11, 0.25), transparent 34%),
            linear-gradient(135deg, #0f172a 0%, #b45309 58%, #dc2626 100%);
        color: #ffffff;
        box-shadow: 0 18px 42px rgba(15, 23, 42, 0.18);
    }

    .outstanding-hero::after {
        content: "";
        position: absolute;
        width: 220px;
        height: 220px;
        border-radius: 50%;
        right: -80px;
        bottom: -90px;
        background: rgba(255, 255, 255, 0.12);
    }

    .outstanding-hero-content {
        position: relative;
        z-index: 2;
        display: flex;
        justify-content: space-between;
        align-items: center;
        gap: 1rem;
        flex-wrap: wrap;
    }

    .outstanding-hero-title {
        font-size: 1.35rem;
        font-weight: 900;
        margin-bottom: 6px;
        letter-spacing: -0.4px;
    }

    .outstanding-hero-text {
        color: rgba(255, 255, 255, 0.78);
        margin-bottom: 0;
        max-width: 760px;
        font-size: 0.92rem;
        line-height: 1.6;
    }

    .outstanding-hero-badge {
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

    .outstanding-stat-grid {
        display: grid;
        grid-template-columns: repeat(3, minmax(0, 1fr));
        gap: 1rem;
        margin-bottom: 1.25rem;
    }

    .outstanding-stat-card {
        background: #ffffff;
        border: 1px solid #e5e7eb;
        border-radius: 18px;
        padding: 1rem;
        box-shadow: 0 8px 22px rgba(15, 23, 42, 0.04);
        transition: all 0.22s ease;
    }

    .outstanding-stat-card:hover {
        transform: translateY(-2px);
        box-shadow: 0 14px 30px rgba(15, 23, 42, 0.08);
    }

    .outstanding-stat-card .stat-label {
        color: #64748b;
        font-size: 0.76rem;
        font-weight: 800;
        text-transform: uppercase;
        letter-spacing: 0.04em;
        margin-bottom: 0.35rem;
    }

    .outstanding-stat-card .stat-value {
        font-size: 1.35rem;
        font-weight: 900;
        color: #0f172a;
        line-height: 1.15;
        word-break: break-word;
    }

    .outstanding-stat-card .stat-icon {
        width: 40px;
        height: 40px;
        border-radius: 14px;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        font-size: 1.1rem;
        flex-shrink: 0;
    }

    .outstanding-toolbar {
        display: flex;
        flex-wrap: wrap;
        gap: 0.75rem;
        align-items: center;
        justify-content: space-between;
        margin-bottom: 1rem;
    }

    .outstanding-search-form {
        display: flex;
        flex-wrap: wrap;
        align-items: center;
        gap: 0.6rem;
    }

    .outstanding-search {
        position: relative;
        max-width: 380px;
        width: 100%;
    }

    .outstanding-search i {
        position: absolute;
        left: 13px;
        top: 50%;
        transform: translateY(-50%);
        color: #64748b;
        font-size: 0.9rem;
    }

    .outstanding-search input {
        padding-left: 38px;
        border-radius: 12px;
        border: 1px solid #e2e8f0;
        font-size: 0.9rem;
        min-width: 300px;
    }

    .outstanding-page-size {
        border-radius: 12px;
        border: 1px solid #e2e8f0;
        padding: 9px 12px;
        font-size: 0.9rem;
        background: #ffffff;
    }

    .loan-avatar {
        width: 42px;
        height: 42px;
        border-radius: 14px;
        background: linear-gradient(135deg, #f59e0b, #dc2626);
        color: #ffffff;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        font-weight: 900;
        flex-shrink: 0;
        box-shadow: 0 8px 18px rgba(245, 158, 11, 0.24);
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

    .product-pill {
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

    .approved-badge {
        border-radius: 999px;
        padding: 6px 10px;
        font-size: 0.75rem;
        font-weight: 850;
        display: inline-flex;
        align-items: center;
        gap: 5px;
        white-space: nowrap;
        background: #dcfce7;
        color: #15803d;
    }

    .action-group {
        display: inline-flex;
        gap: 6px;
        align-items: center;
    }

    .action-btn {
        border-radius: 10px;
        font-weight: 800;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        gap: 5px;
    }

    .outstanding-table th {
        font-size: 0.76rem;
        text-transform: uppercase;
        letter-spacing: 0.04em;
        color: #475569;
        background: #f8fafc;
        white-space: nowrap;
    }

    .outstanding-table td {
        vertical-align: middle;
        font-size: 0.9rem;
    }

    .outstanding-mobile-list {
        display: none;
    }

    .outstanding-mobile-card {
        background: #ffffff;
        border: 1px solid #e5e7eb;
        border-radius: 16px;
        padding: 1rem;
        box-shadow: 0 8px 22px rgba(15, 23, 42, 0.04);
        margin-bottom: 0.85rem;
    }

    .outstanding-mobile-meta {
        display: grid;
        gap: 0.55rem;
        margin-top: 0.9rem;
        padding-top: 0.9rem;
        border-top: 1px solid #e5e7eb;
    }

    .outstanding-mobile-meta-row {
        display: flex;
        justify-content: space-between;
        align-items: center;
        gap: 1rem;
        font-size: 0.85rem;
    }

    .outstanding-mobile-meta-row span:first-child {
        color: #64748b;
        font-weight: 800;
        flex-shrink: 0;
    }

    .outstanding-mobile-meta-row span:last-child {
        text-align: right;
        word-break: break-word;
    }

    .outstanding-mobile-actions {
        display: grid;
        grid-template-columns: repeat(2, minmax(0, 1fr));
        gap: 0.5rem;
        margin-top: 1rem;
    }

    .outstanding-mobile-actions .btn {
        width: 100%;
        min-height: 42px;
        border-radius: 12px;
        font-weight: 800;
        font-size: 0.82rem;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        gap: 5px;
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

    @media (max-width: 991px) {
        .outstanding-stat-grid {
            grid-template-columns: 1fr;
        }

        .outstanding-page-header {
            align-items: flex-start;
        }

        .outstanding-header-actions,
        .outstanding-header-actions .btn {
            width: 100%;
        }

        .outstanding-search,
        .outstanding-search input {
            max-width: 100%;
            min-width: 100%;
        }

        .outstanding-search-form {
            width: 100%;
        }

        .outstanding-search-form .btn,
        .outstanding-search-form select {
            width: 100%;
        }
    }

    @media (max-width: 767px) {
        .desktop-table-wrapper {
            display: none;
        }

        .outstanding-mobile-list {
            display: block;
        }

        .card-body {
            padding: 1rem !important;
        }

        .outstanding-toolbar {
            align-items: stretch;
        }

        .outstanding-toolbar > div:last-child {
            width: 100%;
        }

        .pagination-wrapper {
            align-items: stretch;
            flex-direction: column;
            text-align: center;
        }

        .pagination-info {
            width: 100%;
            text-align: center;
        }

        .pagination {
            justify-content: center;
        }

        .outstanding-hero {
            padding: 20px;
        }
    }

    @media (max-width: 380px) {
        .outstanding-mobile-actions {
            grid-template-columns: 1fr;
        }

        .pagination .page-link {
            min-width: 34px;
            height: 34px;
            font-size: 0.82rem;
        }
    }
</style>

<div class="outstanding-page-header">
    <div>
        <h1 class="page-title">
            <i class="bi bi-exclamation-circle text-warning me-2"></i>Outstanding Loans Report
        </h1>
        <p class="page-subtitle">
            Monitor approved active loans, review schedules, and check outstanding balances.
        </p>
    </div>

    <div class="outstanding-header-actions">
        <a href="${pageContext.request.contextPath}/reports/loans" class="btn btn-outline-primary">
            <i class="bi bi-bar-chart me-2"></i>Loan Report
        </a>

        <a href="${pageContext.request.contextPath}/reports/repayments" class="btn btn-outline-success">
            <i class="bi bi-cash-stack me-2"></i>Repayment Report
        </a>
    </div>
</div>

<div class="outstanding-hero">
    <div class="outstanding-hero-content">
        <div>
            <div class="outstanding-hero-title">Active Approved Loans Overview</div>
            <p class="outstanding-hero-text">
                This report lists approved loans that may have repayment schedules and outstanding balances.
                Use search and pagination to quickly locate customer or product-specific loan records.
            </p>
        </div>

        <div class="outstanding-hero-badge">
            <i class="bi bi-shield-check"></i>
            Risk Monitoring
        </div>
    </div>
</div>

<div class="outstanding-stat-grid">
    <div class="outstanding-stat-card">
        <div class="d-flex justify-content-between align-items-center">
            <div>
                <div class="stat-label">Active Approved Loans</div>
                <div class="stat-value">${totalOutstandingLoans}</div>
            </div>
            <div class="stat-icon bg-warning-subtle text-warning">
                <i class="bi bi-exclamation-circle"></i>
            </div>
        </div>
    </div>

    <div class="outstanding-stat-card">
        <div class="d-flex justify-content-between align-items-center">
            <div>
                <div class="stat-label">Search Results</div>
                <div class="stat-value">${filteredOutstandingLoans}</div>
            </div>
            <div class="stat-icon bg-primary-subtle text-primary">
                <i class="bi bi-search"></i>
            </div>
        </div>
    </div>

    <div class="outstanding-stat-card">
        <div class="d-flex justify-content-between align-items-center">
            <div>
                <div class="stat-label">Approved Loan Amount</div>
                <div class="stat-value">&#8377; ${totalApprovedLoanAmount}</div>
            </div>
            <div class="stat-icon bg-danger-subtle text-danger">
                <i class="bi bi-currency-rupee"></i>
            </div>
        </div>
    </div>
</div>

<div class="card">
    <div class="card-header">
        <div class="outstanding-toolbar">
            <div class="fw-bold">
                <i class="bi bi-table me-2 text-warning"></i>Approved / Active Loans
            </div>

            <form method="get"
                  action="${pageContext.request.contextPath}/reports/outstanding-loans"
                  class="outstanding-search-form">

                <input type="hidden" name="page" value="0" />

                <div class="outstanding-search">
                    <i class="bi bi-search"></i>
                    <input type="text"
                           class="form-control"
                           name="keyword"
                           value="${keyword}"
                           placeholder="Search customer, email, product...">
                </div>

                <select name="size"
                        class="outstanding-page-size"
                        onchange="this.form.submit()">
                    <option value="5" ${pageSize == 5 ? 'selected' : ''}>5 / page</option>
                    <option value="10" ${pageSize == 10 ? 'selected' : ''}>10 / page</option>
                    <option value="20" ${pageSize == 20 ? 'selected' : ''}>20 / page</option>
                    <option value="50" ${pageSize == 50 ? 'selected' : ''}>50 / page</option>
                </select>

                <button type="submit" class="btn btn-warning">
                    <i class="bi bi-search me-1"></i>Search
                </button>

                <c:if test="${not empty keyword}">
                    <a href="${pageContext.request.contextPath}/reports/outstanding-loans"
                       class="btn btn-outline-secondary">
                        Clear
                    </a>
                </c:if>

                <span class="badge bg-warning-subtle text-warning">
                    ${filteredOutstandingLoans} results
                </span>
            </form>
        </div>
    </div>

    <div class="card-body p-0">
        <c:choose>
            <c:when test="${empty outstandingLoans}">
                <div class="empty-state">
                    <i class="bi bi-inbox"></i>
                    <h5 class="fw-bold mb-1">No active approved loans found</h5>

                    <c:choose>
                        <c:when test="${not empty keyword}">
                            <p class="mb-3">No active loan matched your search keyword.</p>
                            <a href="${pageContext.request.contextPath}/reports/outstanding-loans"
                               class="btn btn-outline-secondary">
                                Clear Search
                            </a>
                        </c:when>
                        <c:otherwise>
                            <p class="mb-0">Approved loan records will appear here once applications are approved.</p>
                        </c:otherwise>
                    </c:choose>
                </div>
            </c:when>

            <c:otherwise>
                <div class="table-responsive desktop-table-wrapper">
                    <table class="table table-hover mb-0 outstanding-table">
                        <thead>
                        <tr>
                            <th>S.No</th>
                            <th>Customer</th>
                            <th>Loan Product</th>
                            <th>Loan Amount</th>
                            <th>Application Date</th>
                            <th>Status</th>
                            <th class="text-end">Actions</th>
                        </tr>
                        </thead>

                        <tbody>
                        <c:forEach var="app" items="${outstandingLoans}" varStatus="loop">
                            <tr>
                                <td class="fw-bold text-muted">
                                    ${currentPage * pageSize + loop.count}
                                </td>

                                <td>
                                    <div class="d-flex align-items-center gap-3">
                                        <div class="loan-avatar">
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
                                            <div class="record-id">Application ID: #${app.applicationId}</div>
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

                                <td>
                                    <span class="approved-badge">
                                        <i class="bi bi-check-circle"></i>Approved
                                    </span>
                                </td>

                                <td class="text-end">
                                    <div class="action-group">
                                        <a href="${pageContext.request.contextPath}/repayments/schedule/${app.applicationId}"
                                           class="btn btn-sm btn-outline-primary action-btn">
                                            <i class="bi bi-calendar3"></i>
                                            Schedule
                                        </a>

                                        <a href="${pageContext.request.contextPath}/repayments/outstanding/${app.applicationId}"
                                           class="btn btn-sm btn-outline-danger action-btn">
                                            <i class="bi bi-currency-rupee"></i>
                                            Balance
                                        </a>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </div>

                <div class="outstanding-mobile-list">
                    <c:forEach var="app" items="${outstandingLoans}" varStatus="loop">
                        <div class="outstanding-mobile-card">
                            <div class="d-flex justify-content-between align-items-start gap-3">
                                <div class="d-flex align-items-center gap-3">
                                    <div class="loan-avatar">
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
                                            Loan No: ${currentPage * pageSize + loop.count}
                                        </div>
                                        <div class="record-id">Application ID: #${app.applicationId}</div>
                                    </div>
                                </div>

                                <span class="approved-badge">
                                    <i class="bi bi-check-circle"></i>Approved
                                </span>
                            </div>

                            <div class="outstanding-mobile-meta">
                                <div class="outstanding-mobile-meta-row">
                                    <span>Product</span>
                                    <span>${app.loanProduct.productName}</span>
                                </div>

                                <div class="outstanding-mobile-meta-row">
                                    <span>Loan Amount</span>
                                    <span>&#8377; ${app.loanAmount}</span>
                                </div>

                                <div class="outstanding-mobile-meta-row">
                                    <span>Date</span>
                                    <span>${app.applicationDate}</span>
                                </div>
                            </div>

                            <div class="outstanding-mobile-actions">
                                <a href="${pageContext.request.contextPath}/repayments/schedule/${app.applicationId}"
                                   class="btn btn-outline-primary btn-sm">
                                    <i class="bi bi-calendar3"></i>
                                    Schedule
                                </a>

                                <a href="${pageContext.request.contextPath}/repayments/outstanding/${app.applicationId}"
                                   class="btn btn-outline-danger btn-sm">
                                    <i class="bi bi-currency-rupee"></i>
                                    Balance
                                </a>
                            </div>
                        </div>
                    </c:forEach>
                </div>

                <!-- Smart Pagination -->
                <div class="pagination-wrapper">
                    <div class="pagination-info">
                        Showing page ${currentPage + 1} of ${totalPages}
                        &middot; Total ${filteredOutstandingLoans} active loans
                    </div>

                    <c:if test="${totalPages > 1}">
                        <nav aria-label="Outstanding loans pagination">
                            <ul class="pagination mb-0">

                                <c:url var="previousPageUrl" value="/reports/outstanding-loans">
                                    <c:param name="page" value="${currentPage - 1}" />
                                    <c:param name="size" value="${pageSize}" />
                                    <c:param name="keyword" value="${keyword}" />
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

                                <c:url var="firstPageUrl" value="/reports/outstanding-loans">
                                    <c:param name="page" value="0" />
                                    <c:param name="size" value="${pageSize}" />
                                    <c:param name="keyword" value="${keyword}" />
                                </c:url>

                                <li class="page-item ${currentPage == 0 ? 'active' : ''}">
                                    <a class="page-link" href="${firstPageUrl}">1</a>
                                </li>

                                <c:if test="${currentPage > 3}">
                                    <li class="page-item disabled">
                                        <span class="page-link">...</span>
                                    </li>
                                </c:if>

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
                                        <c:url var="pageUrl" value="/reports/outstanding-loans">
                                            <c:param name="page" value="${pageNo}" />
                                            <c:param name="size" value="${pageSize}" />
                                            <c:param name="keyword" value="${keyword}" />
                                        </c:url>

                                        <li class="page-item ${pageNo == currentPage ? 'active' : ''}">
                                            <a class="page-link" href="${pageUrl}">
                                                ${pageNo + 1}
                                            </a>
                                        </li>
                                    </c:forEach>
                                </c:if>

                                <c:if test="${currentPage < totalPages - 4}">
                                    <li class="page-item disabled">
                                        <span class="page-link">...</span>
                                    </li>
                                </c:if>

                                <c:if test="${totalPages > 1}">
                                    <c:url var="lastPageUrl" value="/reports/outstanding-loans">
                                        <c:param name="page" value="${totalPages - 1}" />
                                        <c:param name="size" value="${pageSize}" />
                                        <c:param name="keyword" value="${keyword}" />
                                    </c:url>

                                    <li class="page-item ${currentPage == totalPages - 1 ? 'active' : ''}">
                                        <a class="page-link" href="${lastPageUrl}">
                                            ${totalPages}
                                        </a>
                                    </li>
                                </c:if>

                                <c:url var="nextPageUrl" value="/reports/outstanding-loans">
                                    <c:param name="page" value="${currentPage + 1}" />
                                    <c:param name="size" value="${pageSize}" />
                                    <c:param name="keyword" value="${keyword}" />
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