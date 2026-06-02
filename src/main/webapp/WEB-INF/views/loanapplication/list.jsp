<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="../header.jsp" %>

<style>
    .application-page-header {
        display: flex;
        flex-wrap: wrap;
        justify-content: space-between;
        align-items: flex-end;
        gap: 1rem;
        margin-bottom: 1.5rem;
    }

    .application-stat-grid {
        display: grid;
        grid-template-columns: repeat(4, minmax(0, 1fr));
        gap: 1rem;
        margin-bottom: 1.25rem;
    }

    .application-stat-card {
        background: #ffffff;
        border: 1px solid #e5e7eb;
        border-radius: 18px;
        padding: 1rem;
        box-shadow: 0 8px 22px rgba(15, 23, 42, 0.04);
        transition: all 0.22s ease;
    }

    .application-stat-card:hover {
        transform: translateY(-2px);
        box-shadow: 0 14px 30px rgba(15, 23, 42, 0.08);
    }

    .application-stat-card .stat-label {
        color: #64748b;
        font-size: 0.78rem;
        font-weight: 800;
        text-transform: uppercase;
        letter-spacing: 0.04em;
        margin-bottom: 0.35rem;
    }

    .application-stat-card .stat-value {
        font-size: 1.5rem;
        font-weight: 900;
        color: #0f172a;
        line-height: 1;
    }

    .application-stat-card .stat-icon {
        width: 40px;
        height: 40px;
        border-radius: 14px;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        font-size: 1.1rem;
    }

    .application-toolbar {
        display: flex;
        flex-wrap: wrap;
        gap: 0.75rem;
        align-items: center;
        justify-content: space-between;
        margin-bottom: 1rem;
    }

    .application-search-form {
        display: flex;
        flex-wrap: wrap;
        align-items: center;
        gap: 0.6rem;
    }

    .application-search {
        position: relative;
        max-width: 360px;
        width: 100%;
    }

    .application-search i {
        position: absolute;
        left: 13px;
        top: 50%;
        transform: translateY(-50%);
        color: #64748b;
        font-size: 0.9rem;
    }

    .application-search input {
        padding-left: 38px;
        border-radius: 12px;
        border: 1px solid #e2e8f0;
        font-size: 0.9rem;
        min-width: 300px;
    }

    .application-filter,
    .application-page-size {
        border-radius: 12px;
        border: 1px solid #e2e8f0;
        padding: 9px 12px;
        font-size: 0.9rem;
        background: #ffffff;
    }

    .application-avatar {
        width: 42px;
        height: 42px;
        border-radius: 14px;
        background: linear-gradient(135deg, #f59e0b, #2563eb);
        color: #ffffff;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        font-weight: 900;
        flex-shrink: 0;
        box-shadow: 0 8px 18px rgba(245, 158, 11, 0.22);
    }

    .application-name {
        font-weight: 850;
        color: #0f172a;
    }

    .application-subtext {
        font-size: 0.76rem;
        color: #64748b;
    }

    .application-db-id {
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

    .action-group {
        display: inline-flex;
        gap: 6px;
        align-items: center;
    }

    .action-btn {
        width: 34px;
        height: 34px;
        border-radius: 10px;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        padding: 0;
    }

    .application-table th {
        font-size: 0.76rem;
        text-transform: uppercase;
        letter-spacing: 0.04em;
        color: #475569;
        background: #f8fafc;
        white-space: nowrap;
    }

    .application-table td {
        vertical-align: middle;
        font-size: 0.9rem;
    }

    .application-mobile-list {
        display: none;
    }

    .application-mobile-card {
        background: #ffffff;
        border: 1px solid #e5e7eb;
        border-radius: 16px;
        padding: 1rem;
        box-shadow: 0 8px 22px rgba(15, 23, 42, 0.04);
        margin-bottom: 0.85rem;
    }

    .application-mobile-meta {
        display: grid;
        gap: 0.55rem;
        margin-top: 0.9rem;
        padding-top: 0.9rem;
        border-top: 1px solid #e5e7eb;
    }

    .application-mobile-meta-row {
        display: flex;
        justify-content: space-between;
        align-items: center;
        gap: 1rem;
        font-size: 0.85rem;
    }

    .application-mobile-meta-row span:first-child {
        color: #64748b;
        font-weight: 800;
        flex-shrink: 0;
    }

    .application-mobile-meta-row span:last-child {
        text-align: right;
        word-break: break-word;
    }

    .application-mobile-actions {
        display: grid;
        grid-template-columns: repeat(3, minmax(0, 1fr));
        gap: 0.5rem;
        margin-top: 1rem;
    }

    .application-mobile-actions .btn {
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
        .application-stat-grid {
            grid-template-columns: repeat(2, minmax(0, 1fr));
        }

        .application-page-header {
            align-items: flex-start;
        }

        .application-page-header .btn {
            width: 100%;
        }

        .application-search,
        .application-search input {
            max-width: 100%;
            min-width: 100%;
        }

        .application-search-form {
            width: 100%;
        }

        .application-search-form .btn,
        .application-search-form select {
            width: 100%;
        }
    }

    @media (max-width: 767px) {
        .application-stat-grid {
            grid-template-columns: 1fr;
        }

        .desktop-table-wrapper {
            display: none;
        }

        .application-mobile-list {
            display: block;
        }

        .card-body {
            padding: 1rem !important;
        }

        .application-toolbar {
            align-items: stretch;
        }

        .application-toolbar > div:last-child {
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
    }

    @media (max-width: 480px) {
        .application-mobile-actions {
            grid-template-columns: 1fr;
        }
    }
</style>

<div class="application-page-header">
    <div>
        <h1 class="page-title">
            <i class="bi bi-file-earmark-text text-warning me-2"></i>Loan Applications
        </h1>
        <p class="page-subtitle">
            Track submitted applications, review approval status, and open repayment schedules.
        </p>
    </div>

    <a href="${pageContext.request.contextPath}/loan-applications/apply" class="btn btn-warning">
        <i class="bi bi-file-earmark-plus me-2"></i>Apply for Loan
    </a>
</div>

<div class="application-stat-grid">
    <div class="application-stat-card">
        <div class="d-flex justify-content-between align-items-center">
            <div>
                <div class="stat-label">Total Applications</div>
                <div class="stat-value">${allApplicationsCount}</div>
            </div>
            <div class="stat-icon bg-primary-subtle text-primary">
                <i class="bi bi-files"></i>
            </div>
        </div>
    </div>

    <div class="application-stat-card">
        <div class="d-flex justify-content-between align-items-center">
            <div>
                <div class="stat-label">Pending</div>
                <div class="stat-value">${pendingApplicationsCount}</div>
            </div>
            <div class="stat-icon bg-warning-subtle text-warning">
                <i class="bi bi-hourglass-split"></i>
            </div>
        </div>
    </div>

    <div class="application-stat-card">
        <div class="d-flex justify-content-between align-items-center">
            <div>
                <div class="stat-label">Approved</div>
                <div class="stat-value">${approvedApplicationsCount}</div>
            </div>
            <div class="stat-icon bg-success-subtle text-success">
                <i class="bi bi-check-circle"></i>
            </div>
        </div>
    </div>

    <div class="application-stat-card">
        <div class="d-flex justify-content-between align-items-center">
            <div>
                <div class="stat-label">Rejected</div>
                <div class="stat-value">${rejectedApplicationsCount}</div>
            </div>
            <div class="stat-icon bg-danger-subtle text-danger">
                <i class="bi bi-x-circle"></i>
            </div>
        </div>
    </div>
</div>

<div class="card">
    <div class="card-header">
        <div class="application-toolbar">
            <div class="fw-bold">
                <i class="bi bi-list-ul me-2 text-warning"></i>All Loan Applications
            </div>

            <form method="get"
                  action="${pageContext.request.contextPath}/loan-applications"
                  class="application-search-form">

                <input type="hidden" name="page" value="0" />

                <div class="application-search">
                    <i class="bi bi-search"></i>
                    <input type="text"
                           class="form-control"
                           name="keyword"
                           value="${keyword}"
                           placeholder="Search customer, email, product...">
                </div>

                <select name="status"
                        class="application-filter"
                        onchange="this.form.submit()">
                    <option value="" ${empty status ? 'selected' : ''}>All Status</option>
                    <option value="PENDING" ${status == 'PENDING' ? 'selected' : ''}>Pending</option>
                    <option value="APPROVED" ${status == 'APPROVED' ? 'selected' : ''}>Approved</option>
                    <option value="REJECTED" ${status == 'REJECTED' ? 'selected' : ''}>Rejected</option>
                </select>

                <select name="size"
                        class="application-page-size"
                        onchange="this.form.submit()">
                    <option value="5" ${pageSize == 5 ? 'selected' : ''}>5 / page</option>
                    <option value="10" ${pageSize == 10 ? 'selected' : ''}>10 / page</option>
                    <option value="20" ${pageSize == 20 ? 'selected' : ''}>20 / page</option>
                    <option value="50" ${pageSize == 50 ? 'selected' : ''}>50 / page</option>
                </select>

                <button type="submit" class="btn btn-warning">
                    <i class="bi bi-search me-1"></i>Search
                </button>

                <c:if test="${not empty keyword or not empty status}">
                    <a href="${pageContext.request.contextPath}/loan-applications"
                       class="btn btn-outline-secondary">
                        Clear
                    </a>
                </c:if>

                <span class="badge bg-warning-subtle text-warning">
                    ${totalApplications} results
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
                            <p class="mb-3">No applications matched the selected search or filter.</p>
                            <a href="${pageContext.request.contextPath}/loan-applications"
                               class="btn btn-outline-secondary">
                                Clear Filters
                            </a>
                        </c:when>
                        <c:otherwise>
                            <p class="mb-3">Submit a new loan application to get started.</p>
                            <a href="${pageContext.request.contextPath}/loan-applications/apply"
                               class="btn btn-warning">
                                <i class="bi bi-file-earmark-plus me-2"></i>Apply for Loan
                            </a>
                        </c:otherwise>
                    </c:choose>
                </div>
            </c:when>

            <c:otherwise>
                <div class="table-responsive desktop-table-wrapper">
                    <table class="table table-hover mb-0 application-table">
                        <thead>
                        <tr>
                            <th>S.No</th>
                            <th>Customer</th>
                            <th>Loan Product</th>
                            <th>Amount</th>
                            <th>Application Date</th>
                            <th>Status</th>
                            <th class="text-end">Actions</th>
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
                                        <div class="application-avatar">
                                            <c:choose>
                                                <c:when test="${not empty app.customer.name}">
                                                    ${app.customer.name.substring(0,1).toUpperCase()}
                                                </c:when>
                                                <c:otherwise>C</c:otherwise>
                                            </c:choose>
                                        </div>

                                        <div>
                                            <div class="application-name">${app.customer.name}</div>
                                            <div class="application-subtext">${app.customer.email}</div>
                                        </div>
                                    </div>
                                </td>

                                <td>
                                    <span class="product-pill">
                                        <i class="bi bi-credit-card"></i>${app.loanProduct.productName}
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

<td class="text-end">
    <div class="action-group">
        <a href="${pageContext.request.contextPath}/loan-applications/${app.applicationId}/status"
           class="btn btn-sm btn-outline-primary action-btn"
           data-bs-toggle="tooltip"
           title="View / Process">
            <i class="bi bi-gear"></i>
        </a>

        <c:if test="${app.approvalStatus == 'APPROVED'}">
            <a href="${pageContext.request.contextPath}/repayments/schedule/${app.applicationId}"
               class="btn btn-sm btn-outline-success action-btn"
               data-bs-toggle="tooltip"
               title="Repayment Schedule">
                <i class="bi bi-calendar3"></i>
            </a>

            <a href="${pageContext.request.contextPath}/repayments/outstanding/${app.applicationId}"
               class="btn btn-sm btn-outline-warning action-btn"
               data-bs-toggle="tooltip"
               title="Outstanding Balance">
                <i class="bi bi-cash-coin"></i>
            </a>
        </c:if>
    </div>
</td>

                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </div>

                <div class="application-mobile-list">
                    <c:forEach var="app" items="${applications}" varStatus="loop">
                        <div class="application-mobile-card">
                            <div class="d-flex justify-content-between align-items-start gap-3">
                                <div class="d-flex align-items-center gap-3">
                                    <div class="application-avatar">
                                        <c:choose>
                                            <c:when test="${not empty app.customer.name}">
                                                ${app.customer.name.substring(0,1).toUpperCase()}
                                            </c:when>
                                            <c:otherwise>C</c:otherwise>
                                        </c:choose>
                                    </div>

                                    <div>
                                        <div class="application-name">${app.customer.name}</div>
                                        <div class="application-subtext">
                                            Application No: ${currentPage * pageSize + loop.count}
                                        </div>
                                        <div class="application-db-id">System ID: #${app.applicationId}</div>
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

                            <div class="application-mobile-meta">
                                <div class="application-mobile-meta-row">
                                    <span>Product</span>
                                    <span>${app.loanProduct.productName}</span>
                                </div>

                                <div class="application-mobile-meta-row">
                                    <span>Amount</span>
                                    <span>&#8377; ${app.loanAmount}</span>
                                </div>

                                <div class="application-mobile-meta-row">
                                    <span>Date</span>
                                    <span>${app.applicationDate}</span>
                                </div>
                            </div>

<div class="application-mobile-actions">
    <a href="${pageContext.request.contextPath}/loan-applications/${app.applicationId}/status"
       class="btn btn-outline-primary btn-sm">
        <i class="bi bi-gear"></i>
        <span>Process</span>
    </a>

    <c:choose>
        <c:when test="${app.approvalStatus == 'APPROVED'}">
            <a href="${pageContext.request.contextPath}/repayments/schedule/${app.applicationId}"
               class="btn btn-outline-success btn-sm">
                <i class="bi bi-calendar3"></i>
                <span>Schedule</span>
            </a>

            <a href="${pageContext.request.contextPath}/repayments/outstanding/${app.applicationId}"
               class="btn btn-outline-warning btn-sm">
                <i class="bi bi-cash-coin"></i>
                <span>Outstanding</span>
            </a>
        </c:when>

        <c:otherwise>
            <button type="button" class="btn btn-outline-secondary btn-sm" disabled>
                <i class="bi bi-calendar-x"></i>
                <span>No Schedule</span>
            </button>
        </c:otherwise>
    </c:choose>
</div>
                        </div>
                    </c:forEach>
                </div>

                <div class="pagination-wrapper">
                    <div class="pagination-info">
                        Showing page ${currentPage + 1} of ${totalPages}
                        &middot; Total ${totalApplications} applications
                    </div>

                    <c:if test="${totalPages > 1}">
                        <nav aria-label="Loan application pagination">
                            <ul class="pagination mb-0">

                                <c:url var="previousPageUrl" value="/loan-applications">
                                    <c:param name="page" value="${currentPage - 1}" />
                                    <c:param name="size" value="${pageSize}" />
                                    <c:param name="keyword" value="${keyword}" />
                                    <c:param name="status" value="${status}" />
                                </c:url>

                                <li class="page-item ${currentPage == 0 ? 'disabled' : ''}">
                                    <a class="page-link" href="${currentPage == 0 ? '#' : previousPageUrl}">
                                        Previous
                                    </a>
                                </li>

                                <c:forEach begin="0" end="${totalPages - 1}" var="pageNo">
                                    <c:url var="pageUrl" value="/loan-applications">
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

                                <c:url var="nextPageUrl" value="/loan-applications">
                                    <c:param name="page" value="${currentPage + 1}" />
                                    <c:param name="size" value="${pageSize}" />
                                    <c:param name="keyword" value="${keyword}" />
                                    <c:param name="status" value="${status}" />
                                </c:url>

                                <li class="page-item ${currentPage + 1 >= totalPages ? 'disabled' : ''}">
                                    <a class="page-link" href="${currentPage + 1 >= totalPages ? '#' : nextPageUrl}">
                                        Next
                                    </a>
                                </li>

                            </ul>
                        </nav>
                    </c:if>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<script>
    document.addEventListener("DOMContentLoaded", function () {
        if (typeof bootstrap !== "undefined") {
            const tooltipTriggerList = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'));

            tooltipTriggerList.forEach(function (tooltipTriggerEl) {
                new bootstrap.Tooltip(tooltipTriggerEl);
            });
        }
    });
</script>

<%@ include file="../footer.jsp" %>