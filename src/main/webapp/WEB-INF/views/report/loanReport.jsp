<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="../header.jsp" %>

<style>
    .report-page-header {
        display: flex;
        flex-wrap: wrap;
        justify-content: space-between;
        align-items: flex-end;
        gap: 1rem;
        margin-bottom: 1.5rem;
    }

    .report-header-actions {
        display: flex;
        flex-wrap: wrap;
        gap: 0.6rem;
    }

    .report-hero {
        position: relative;
        overflow: hidden;
        border-radius: 22px;
        padding: 24px;
        margin-bottom: 1.25rem;
        background:
            radial-gradient(circle at top right, rgba(56, 189, 248, 0.26), transparent 34%),
            linear-gradient(135deg, #0f172a 0%, #1d4ed8 60%, #0891b2 100%);
        color: #ffffff;
        box-shadow: 0 18px 42px rgba(15, 23, 42, 0.18);
    }

    .report-hero::after {
        content: "";
        position: absolute;
        width: 220px;
        height: 220px;
        border-radius: 50%;
        right: -80px;
        bottom: -90px;
        background: rgba(255, 255, 255, 0.12);
    }

    .report-hero-content {
        position: relative;
        z-index: 2;
        display: flex;
        justify-content: space-between;
        align-items: center;
        gap: 1rem;
        flex-wrap: wrap;
    }

    .report-hero-title {
        font-size: 1.35rem;
        font-weight: 900;
        margin-bottom: 6px;
        letter-spacing: -0.4px;
    }

    .report-hero-text {
        color: rgba(255, 255, 255, 0.78);
        margin-bottom: 0;
        max-width: 760px;
        font-size: 0.92rem;
        line-height: 1.6;
    }

    .report-hero-badge {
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

    .report-stat-grid {
        display: grid;
        grid-template-columns: repeat(4, minmax(0, 1fr));
        gap: 1rem;
        margin-bottom: 1.25rem;
    }

    .report-stat-card {
        background: #ffffff;
        border: 1px solid #e5e7eb;
        border-radius: 18px;
        padding: 1rem;
        box-shadow: 0 8px 22px rgba(15, 23, 42, 0.04);
        transition: all 0.22s ease;
    }

    .report-stat-card:hover {
        transform: translateY(-2px);
        box-shadow: 0 14px 30px rgba(15, 23, 42, 0.08);
    }

    .report-stat-card .stat-label {
        color: #64748b;
        font-size: 0.78rem;
        font-weight: 800;
        text-transform: uppercase;
        letter-spacing: 0.04em;
        margin-bottom: 0.35rem;
    }

    .report-stat-card .stat-value {
        font-size: 1.5rem;
        font-weight: 900;
        color: #0f172a;
        line-height: 1;
    }

    .report-stat-card .stat-icon {
        width: 40px;
        height: 40px;
        border-radius: 14px;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        font-size: 1.1rem;
    }

    .report-toolbar {
        display: flex;
        flex-wrap: wrap;
        gap: 0.75rem;
        align-items: center;
        justify-content: space-between;
        margin-bottom: 1rem;
    }

    .report-search-form {
        display: flex;
        flex-wrap: wrap;
        align-items: center;
        gap: 0.6rem;
    }

    .report-search {
        position: relative;
        max-width: 380px;
        width: 100%;
    }

    .report-search i {
        position: absolute;
        left: 13px;
        top: 50%;
        transform: translateY(-50%);
        color: #64748b;
        font-size: 0.9rem;
    }

    .report-search input {
        padding-left: 38px;
        border-radius: 12px;
        border: 1px solid #e2e8f0;
        font-size: 0.9rem;
        min-width: 300px;
    }

    .report-filter,
    .report-page-size {
        border-radius: 12px;
        border: 1px solid #e2e8f0;
        padding: 9px 12px;
        font-size: 0.9rem;
        background: #ffffff;
    }

    .report-avatar {
        width: 42px;
        height: 42px;
        border-radius: 14px;
        background: linear-gradient(135deg, #2563eb, #06b6d4);
        color: #ffffff;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        font-weight: 900;
        flex-shrink: 0;
        box-shadow: 0 8px 18px rgba(37, 99, 235, 0.22);
    }

    .customer-name {
        font-weight: 850;
        color: #0f172a;
    }

    .customer-subtext {
        font-size: 0.76rem;
        color: #64748b;
    }

    .application-id {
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

    .status-approved {
        background: #dcfce7;
        color: #15803d;
    }

    .status-rejected {
        background: #fee2e2;
        color: #991b1b;
    }

    .status-pending {
        background: #fef3c7;
        color: #92400e;
    }

    .report-table th {
        font-size: 0.76rem;
        text-transform: uppercase;
        letter-spacing: 0.04em;
        color: #475569;
        background: #f8fafc;
        white-space: nowrap;
    }

    .report-table td {
        vertical-align: middle;
        font-size: 0.9rem;
    }

    .report-mobile-list {
        display: none;
    }

    .report-mobile-card {
        background: #ffffff;
        border: 1px solid #e5e7eb;
        border-radius: 16px;
        padding: 1rem;
        box-shadow: 0 8px 22px rgba(15, 23, 42, 0.04);
        margin-bottom: 0.85rem;
    }

    .report-mobile-meta {
        display: grid;
        gap: 0.55rem;
        margin-top: 0.9rem;
        padding-top: 0.9rem;
        border-top: 1px solid #e5e7eb;
    }

    .report-mobile-meta-row {
        display: flex;
        justify-content: space-between;
        align-items: center;
        gap: 1rem;
        font-size: 0.85rem;
    }

    .report-mobile-meta-row span:first-child {
        color: #64748b;
        font-weight: 800;
        flex-shrink: 0;
    }

    .report-mobile-meta-row span:last-child {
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

    .pagination .page-link {
        border-radius: 10px;
        margin: 0 2px;
        font-weight: 750;
        color: #2563eb;
    }

    .pagination .page-item.active .page-link {
        background: #2563eb;
        border-color: #2563eb;
        color: #ffffff;
    }

    .pagination .page-item.disabled .page-link {
        color: #94a3b8;
    }

    @media (max-width: 991px) {
        .report-stat-grid {
            grid-template-columns: repeat(2, minmax(0, 1fr));
        }

        .report-page-header {
            align-items: flex-start;
        }

        .report-header-actions,
        .report-header-actions .btn {
            width: 100%;
        }

        .report-search,
        .report-search input {
            max-width: 100%;
            min-width: 100%;
        }

        .report-search-form {
            width: 100%;
        }

        .report-search-form .btn,
        .report-search-form select {
            width: 100%;
        }
    }

    @media (max-width: 767px) {
        .report-stat-grid {
            grid-template-columns: 1fr;
        }

        .desktop-table-wrapper {
            display: none;
        }

        .report-mobile-list {
            display: block;
        }

        .card-body {
            padding: 1rem !important;
        }

        .report-toolbar {
            align-items: stretch;
        }

        .report-toolbar > div:last-child {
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

        .report-hero {
            padding: 20px;
        }
    }
</style>

<div class="report-page-header">
    <div>
        <h1 class="page-title">
            <i class="bi bi-bar-chart text-primary me-2"></i>Loan Report
        </h1>
        <p class="page-subtitle">
            Analyze loan applications, approval status, product demand, and customer loan activity.
        </p>
    </div>

    <div class="report-header-actions">
        <a href="${pageContext.request.contextPath}/reports/repayments" class="btn btn-outline-primary">
            <i class="bi bi-cash-stack me-2"></i>Repayment Report
        </a>

        <a href="${pageContext.request.contextPath}/reports/outstanding-loans" class="btn btn-outline-warning">
            <i class="bi bi-exclamation-circle me-2"></i>Outstanding Loans
        </a>
    </div>
</div>

<div class="report-hero">
    <div class="report-hero-content">
        <div>
            <div class="report-hero-title">Loan Portfolio Overview</div>
            <p class="report-hero-text">
                This report provides a consolidated view of loan applications with status summary,
                searchable customer/product records, and paginated application-level details.
            </p>
        </div>

        <div class="report-hero-badge">
            <i class="bi bi-shield-check"></i>
            Admin Report
        </div>
    </div>
</div>

<div class="report-stat-grid">
    <div class="report-stat-card">
        <div class="d-flex justify-content-between align-items-center">
            <div>
                <div class="stat-label">Total Applications</div>
                <div class="stat-value">${totalApplications}</div>
            </div>
            <div class="stat-icon bg-primary-subtle text-primary">
                <i class="bi bi-files"></i>
            </div>
        </div>
    </div>

    <div class="report-stat-card">
        <div class="d-flex justify-content-between align-items-center">
            <div>
                <div class="stat-label">Pending</div>
                <div class="stat-value">${pendingApplications}</div>
            </div>
            <div class="stat-icon bg-warning-subtle text-warning">
                <i class="bi bi-hourglass-split"></i>
            </div>
        </div>
    </div>

    <div class="report-stat-card">
        <div class="d-flex justify-content-between align-items-center">
            <div>
                <div class="stat-label">Approved</div>
                <div class="stat-value">${approvedApplications}</div>
            </div>
            <div class="stat-icon bg-success-subtle text-success">
                <i class="bi bi-check-circle"></i>
            </div>
        </div>
    </div>

    <div class="report-stat-card">
        <div class="d-flex justify-content-between align-items-center">
            <div>
                <div class="stat-label">Rejected</div>
                <div class="stat-value">${rejectedApplications}</div>
            </div>
            <div class="stat-icon bg-danger-subtle text-danger">
                <i class="bi bi-x-circle"></i>
            </div>
        </div>
    </div>
</div>

<div class="card">
    <div class="card-header">
        <div class="report-toolbar">
            <div class="fw-bold">
                <i class="bi bi-table me-2 text-primary"></i>Loan Application Details
            </div>

            <form method="get"
                  action="${pageContext.request.contextPath}/reports/loans"
                  class="report-search-form">

                <input type="hidden" name="page" value="0" />

                <div class="report-search">
                    <i class="bi bi-search"></i>
                    <input type="text"
                           class="form-control"
                           name="keyword"
                           value="${keyword}"
                           placeholder="Search customer, email, product...">
                </div>

                <select name="status"
                        class="report-filter"
                        onchange="this.form.submit()">
                    <option value="" ${empty status ? 'selected' : ''}>All Status</option>
                    <option value="PENDING" ${status == 'PENDING' ? 'selected' : ''}>Pending</option>
                    <option value="APPROVED" ${status == 'APPROVED' ? 'selected' : ''}>Approved</option>
                    <option value="REJECTED" ${status == 'REJECTED' ? 'selected' : ''}>Rejected</option>
                </select>

                <select name="size"
                        class="report-page-size"
                        onchange="this.form.submit()">
                    <option value="5" ${pageSize == 5 ? 'selected' : ''}>5 / page</option>
                    <option value="10" ${pageSize == 10 ? 'selected' : ''}>10 / page</option>
                    <option value="20" ${pageSize == 20 ? 'selected' : ''}>20 / page</option>
                    <option value="50" ${pageSize == 50 ? 'selected' : ''}>50 / page</option>
                </select>

                <button type="submit" class="btn btn-primary">
                    <i class="bi bi-search me-1"></i>Search
                </button>

                <c:if test="${not empty keyword or not empty status}">
                    <a href="${pageContext.request.contextPath}/reports/loans"
                       class="btn btn-outline-secondary">
                        Clear
                    </a>
                </c:if>

                <span class="badge bg-primary-subtle text-primary">
                    ${filteredApplications} results
                </span>
            </form>
        </div>
    </div>

    <div class="card-body p-0">
        <c:choose>
            <c:when test="${empty applications}">
                <div class="empty-state">
                    <i class="bi bi-inbox"></i>
                    <h5 class="fw-bold mb-1">No loan applications found</h5>

                    <c:choose>
                        <c:when test="${not empty keyword or not empty status}">
                            <p class="mb-3">No application matched the selected search or filter.</p>
                            <a href="${pageContext.request.contextPath}/reports/loans"
                               class="btn btn-outline-secondary">
                                Clear Filters
                            </a>
                        </c:when>
                        <c:otherwise>
                            <p class="mb-0">Loan application records will appear here once applications are submitted.</p>
                        </c:otherwise>
                    </c:choose>
                </div>
            </c:when>

            <c:otherwise>
                <div class="table-responsive desktop-table-wrapper">
                    <table class="table table-hover mb-0 report-table">
                        <thead>
                        <tr>
                            <th>S.No</th>
                            <th>Customer</th>
                            <th>Product</th>
                            <th>Amount</th>
                            <th>Date</th>
                            <th>Status</th>
                        </tr>
                        </thead>

                        <tbody>
                        <c:forEach var="app" items="${applications}" varStatus="loop">
                            <tr>
                                <td class="fw-bold text-muted">
                                    ${currentPage * pageSize + loop.count}
                                </td>

                                <td>
                                    <div class="d-flex align-items-center gap-3">
                                        <div class="report-avatar">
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
                                            <div class="application-id">Application ID: #${app.applicationId}</div>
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
                                    <c:choose>
                                        <c:when test="${app.approvalStatus == 'APPROVED'}">
                                            <span class="status-badge status-approved">
                                                <i class="bi bi-check-circle"></i>Approved
                                            </span>
                                        </c:when>
                                        <c:when test="${app.approvalStatus == 'REJECTED'}">
                                            <span class="status-badge status-rejected">
                                                <i class="bi bi-x-circle"></i>Rejected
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

                <div class="report-mobile-list">
                    <c:forEach var="app" items="${applications}" varStatus="loop">
                        <div class="report-mobile-card">
                            <div class="d-flex justify-content-between align-items-start gap-3">
                                <div class="d-flex align-items-center gap-3">
                                    <div class="report-avatar">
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
                                            Report No: ${currentPage * pageSize + loop.count}
                                        </div>
                                        <div class="application-id">Application ID: #${app.applicationId}</div>
                                    </div>
                                </div>

                                <c:choose>
                                    <c:when test="${app.approvalStatus == 'APPROVED'}">
                                        <span class="status-badge status-approved">
                                            <i class="bi bi-check-circle"></i>Approved
                                        </span>
                                    </c:when>
                                    <c:when test="${app.approvalStatus == 'REJECTED'}">
                                        <span class="status-badge status-rejected">
                                            <i class="bi bi-x-circle"></i>Rejected
                                        </span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="status-badge status-pending">
                                            <i class="bi bi-hourglass-split"></i>Pending
                                        </span>
                                    </c:otherwise>
                                </c:choose>
                            </div>

                            <div class="report-mobile-meta">
                                <div class="report-mobile-meta-row">
                                    <span>Product</span>
                                    <span>${app.loanProduct.productName}</span>
                                </div>

                                <div class="report-mobile-meta-row">
                                    <span>Amount</span>
                                    <span>&#8377; ${app.loanAmount}</span>
                                </div>

                                <div class="report-mobile-meta-row">
                                    <span>Date</span>
                                    <span>${app.applicationDate}</span>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>

                <div class="pagination-wrapper">
                    <div class="pagination-info">
                        Showing page ${currentPage + 1} of ${totalPages}
                        &middot; Total ${filteredApplications} applications
                    </div>

                    <c:if test="${totalPages > 1}">
                        <nav aria-label="Loan report pagination">
                            <ul class="pagination mb-0">

                                <c:url var="previousPageUrl" value="/reports/loans">
                                    <c:param name="page" value="${currentPage - 1}" />
                                    <c:param name="size" value="${pageSize}" />
                                    <c:param name="keyword" value="${keyword}" />
                                    <c:param name="status" value="${status}" />
                                </c:url>

                                <li class="page-item ${currentPage == 0 ? 'disabled' : ''}">
                                    <c:choose>
                                        <c:when test="${currentPage == 0}">
                                            <span class="page-link">Previous</span>
                                        </c:when>
                                        <c:otherwise>
                                            <a class="page-link" href="${previousPageUrl}">Previous</a>
                                        </c:otherwise>
                                    </c:choose>
                                </li>

                                <c:forEach begin="0" end="${totalPages - 1}" var="pageNo">
                                    <c:url var="pageUrl" value="/reports/loans">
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

                                <c:url var="nextPageUrl" value="/reports/loans">
                                    <c:param name="page" value="${currentPage + 1}" />
                                    <c:param name="size" value="${pageSize}" />
                                    <c:param name="keyword" value="${keyword}" />
                                    <c:param name="status" value="${status}" />
                                </c:url>

                                <li class="page-item ${currentPage + 1 >= totalPages ? 'disabled' : ''}">
                                    <c:choose>
                                        <c:when test="${currentPage + 1 >= totalPages}">
                                            <span class="page-link">Next</span>
                                        </c:when>
                                        <c:otherwise>
                                            <a class="page-link" href="${nextPageUrl}">Next</a>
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