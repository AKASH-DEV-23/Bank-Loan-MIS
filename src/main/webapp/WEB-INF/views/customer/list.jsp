<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="../header.jsp" %>

<style>
    .customer-page-header {
        display: flex;
        flex-wrap: wrap;
        justify-content: space-between;
        align-items: flex-end;
        gap: 1rem;
        margin-bottom: 1.5rem;
    }

    .customer-stat-grid {
        display: grid;
        grid-template-columns: repeat(3, minmax(0, 1fr));
        gap: 1rem;
        margin-bottom: 1.25rem;
    }

    .customer-stat-card {
        background: #ffffff;
        border: 1px solid #e5e7eb;
        border-radius: 18px;
        padding: 1rem;
        box-shadow: 0 8px 22px rgba(15, 23, 42, 0.04);
        transition: all 0.22s ease;
    }

    .customer-stat-card:hover {
        transform: translateY(-2px);
        box-shadow: 0 14px 30px rgba(15, 23, 42, 0.08);
    }

    .customer-stat-card .stat-label {
        color: #64748b;
        font-size: 0.78rem;
        font-weight: 800;
        text-transform: uppercase;
        letter-spacing: 0.04em;
        margin-bottom: 0.35rem;
    }

    .customer-stat-card .stat-value {
        font-size: 1.5rem;
        font-weight: 900;
        color: #0f172a;
        line-height: 1;
    }

    .customer-stat-card .stat-icon {
        width: 40px;
        height: 40px;
        border-radius: 14px;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        font-size: 1.1rem;
    }

    .customer-toolbar {
        display: flex;
        flex-wrap: wrap;
        gap: 0.75rem;
        align-items: center;
        justify-content: space-between;
        margin-bottom: 1rem;
    }

    .customer-search-form {
        display: flex;
        flex-wrap: wrap;
        align-items: center;
        gap: 0.6rem;
    }

    .customer-search {
        position: relative;
        max-width: 360px;
        width: 100%;
    }

    .customer-search i {
        position: absolute;
        left: 13px;
        top: 50%;
        transform: translateY(-50%);
        color: #64748b;
        font-size: 0.9rem;
    }

    .customer-search input {
        padding-left: 38px;
        border-radius: 12px;
        border: 1px solid #e2e8f0;
        font-size: 0.9rem;
        min-width: 280px;
    }

    .customer-filter,
    .customer-page-size {
        border-radius: 12px;
        border: 1px solid #e2e8f0;
        padding: 9px 12px;
        font-size: 0.9rem;
        background: #ffffff;
    }

    .customer-avatar {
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
        box-shadow: 0 8px 18px rgba(37, 99, 235, 0.25);
    }

    .customer-name {
        font-weight: 850;
        color: #0f172a;
    }

    .customer-subtext {
        font-size: 0.76rem;
        color: #64748b;
    }

    .customer-db-id {
        font-size: 0.72rem;
        color: #94a3b8;
        margin-top: 2px;
    }

    .customer-contact {
        color: #334155;
        font-size: 0.88rem;
    }

    .customer-contact i {
        color: #64748b;
    }

    .kyc-badge {
        border-radius: 999px;
        padding: 6px 10px;
        font-size: 0.75rem;
        font-weight: 850;
        display: inline-flex;
        align-items: center;
        gap: 5px;
        white-space: nowrap;
    }

    .kyc-verified {
        background: #dcfce7;
        color: #15803d;
    }

    .kyc-pending {
        background: #fef3c7;
        color: #92400e;
    }

    .kyc-other {
        background: #f1f5f9;
        color: #475569;
    }

    .action-group {
        display: inline-flex;
        gap: 6px;
        align-items: center;
    }

    .action-btn {
        width: 32px;
        height: 32px;
        border-radius: 10px;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        padding: 0;
    }

    .customer-table th {
        font-size: 0.76rem;
        text-transform: uppercase;
        letter-spacing: 0.04em;
        color: #475569;
        background: #f8fafc;
        white-space: nowrap;
    }

    .customer-table td {
        vertical-align: middle;
        font-size: 0.9rem;
    }

    .customer-mobile-list {
        display: none;
    }

    .customer-mobile-card {
        background: #ffffff;
        border: 1px solid #e5e7eb;
        border-radius: 16px;
        padding: 1rem;
        box-shadow: 0 8px 22px rgba(15, 23, 42, 0.04);
        margin-bottom: 0.85rem;
    }

    .customer-mobile-meta {
        display: grid;
        gap: 0.55rem;
        margin-top: 0.9rem;
        padding-top: 0.9rem;
        border-top: 1px solid #e5e7eb;
    }

    .customer-mobile-meta-row {
        display: flex;
        justify-content: space-between;
        align-items: center;
        gap: 1rem;
        font-size: 0.85rem;
    }

    .customer-mobile-meta-row span:first-child {
        color: #64748b;
        font-weight: 800;
        flex-shrink: 0;
    }

    .customer-mobile-meta-row span:last-child {
        text-align: right;
        word-break: break-word;
    }

    .customer-mobile-actions {
        display: grid;
        grid-template-columns: repeat(3, minmax(0, 1fr));
        gap: 0.5rem;
        margin-top: 1rem;
    }

    .customer-mobile-actions form {
        width: 100%;
        margin: 0;
    }

    .customer-mobile-actions .btn {
        width: 100%;
        min-height: 42px;
        border-radius: 12px;
        font-weight: 800;
        font-size: 0.82rem;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        gap: 5px;
        white-space: nowrap;
        padding: 8px 10px;
        line-height: 1.1;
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
        .customer-stat-grid {
            grid-template-columns: 1fr;
        }

        .customer-page-header {
            align-items: flex-start;
        }

        .customer-page-header .btn {
            width: 100%;
        }

        .customer-search,
        .customer-search input {
            max-width: 100%;
            min-width: 100%;
        }

        .customer-search-form {
            width: 100%;
        }

        .customer-search-form .btn,
        .customer-search-form select {
            width: 100%;
        }
    }

    @media (max-width: 767px) {
        .desktop-table-wrapper {
            display: none;
        }

        .customer-mobile-list {
            display: block;
        }

        .card-body {
            padding: 1rem !important;
        }

        .customer-toolbar {
            align-items: stretch;
        }

        .customer-toolbar > div:last-child {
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

    @media (max-width: 420px) {
        .customer-mobile-actions {
            grid-template-columns: repeat(3, minmax(0, 1fr));
            gap: 0.4rem;
        }

        .customer-mobile-actions .btn {
            font-size: 0.78rem;
            padding: 8px 6px;
            min-height: 42px;
        }
    }

    @media (max-width: 360px) {
        .customer-mobile-actions {
            grid-template-columns: 1fr;
        }

        .customer-mobile-actions .btn {
            min-height: 40px;
        }
    }
</style>

<div class="customer-page-header">
    <div>
        <h1 class="page-title">
            <i class="bi bi-people text-primary me-2"></i>Customer Management
        </h1>
        <p class="page-subtitle">
            Manage customer profiles, contact information, KYC status, and customer records.
        </p>
    </div>

    <a href="${pageContext.request.contextPath}/customers/register" class="btn btn-primary">
        <i class="bi bi-person-plus me-2"></i>Register Customer
    </a>
</div>

<div class="customer-stat-grid">
    <div class="customer-stat-card">
        <div class="d-flex justify-content-between align-items-center">
            <div>
                <div class="stat-label">Total Customers</div>
                <div class="stat-value">${allCustomersCount}</div>
            </div>
            <div class="stat-icon bg-primary-subtle text-primary">
                <i class="bi bi-people"></i>
            </div>
        </div>
    </div>

    <div class="customer-stat-card">
        <div class="d-flex justify-content-between align-items-center">
            <div>
                <div class="stat-label">Verified KYC</div>
                <div class="stat-value">${verifiedCustomersCount}</div>
            </div>
            <div class="stat-icon bg-success-subtle text-success">
                <i class="bi bi-shield-check"></i>
            </div>
        </div>
    </div>

    <div class="customer-stat-card">
        <div class="d-flex justify-content-between align-items-center">
            <div>
                <div class="stat-label">Pending KYC</div>
                <div class="stat-value">${pendingCustomersCount}</div>
            </div>
            <div class="stat-icon bg-warning-subtle text-warning">
                <i class="bi bi-hourglass-split"></i>
            </div>
        </div>
    </div>
</div>

<div class="card">
    <div class="card-header">
        <div class="customer-toolbar">
            <div class="fw-bold">
                <i class="bi bi-list-ul me-2 text-primary"></i>All Customers
            </div>

            <form method="get"
                  action="${pageContext.request.contextPath}/customers"
                  class="customer-search-form">

                <input type="hidden" name="page" value="0" />

                <div class="customer-search">
                    <i class="bi bi-search"></i>
                    <input type="text"
                           class="form-control"
                           name="keyword"
                           value="${keyword}"
                           placeholder="Search name, email, phone...">
                </div>

                <select name="kycStatus"
                        class="customer-filter"
                        onchange="this.form.submit()">
                    <option value="" ${empty kycStatus ? 'selected' : ''}>All KYC</option>
                    <option value="VERIFIED" ${kycStatus == 'VERIFIED' ? 'selected' : ''}>Verified</option>
                    <option value="PENDING" ${kycStatus == 'PENDING' ? 'selected' : ''}>Pending</option>
                </select>

                <select name="size"
                        class="customer-page-size"
                        onchange="this.form.submit()">
                    <option value="5" ${pageSize == 5 ? 'selected' : ''}>5 / page</option>
                    <option value="10" ${pageSize == 10 ? 'selected' : ''}>10 / page</option>
                    <option value="20" ${pageSize == 20 ? 'selected' : ''}>20 / page</option>
                    <option value="50" ${pageSize == 50 ? 'selected' : ''}>50 / page</option>
                </select>

                <button type="submit" class="btn btn-primary">
                    <i class="bi bi-search me-1"></i>Search
                </button>

                <c:if test="${not empty keyword or not empty kycStatus}">
                    <a href="${pageContext.request.contextPath}/customers"
                       class="btn btn-outline-secondary">
                        Clear
                    </a>
                </c:if>

                <span class="badge bg-primary-subtle text-primary">
                    ${totalCustomers} results
                </span>
            </form>
        </div>
    </div>

    <div class="card-body p-0">
        <c:choose>
            <c:when test="${empty customers}">
                <div class="empty-state">
                    <i class="bi bi-inbox"></i>
                    <h5 class="fw-bold mb-1">No customers found</h5>

                    <c:choose>
                        <c:when test="${not empty keyword or not empty kycStatus}">
                            <p class="mb-3">No customer matched the selected search or filter.</p>
                            <a href="${pageContext.request.contextPath}/customers"
                               class="btn btn-outline-secondary">
                                Clear Filters
                            </a>
                        </c:when>
                        <c:otherwise>
                            <p class="mb-3">Register a new customer to get started.</p>
                            <a href="${pageContext.request.contextPath}/customers/register"
                               class="btn btn-primary">
                                <i class="bi bi-person-plus me-2"></i>Register Customer
                            </a>
                        </c:otherwise>
                    </c:choose>
                </div>
            </c:when>

            <c:otherwise>
                <!-- Desktop Table View -->
                <div class="table-responsive desktop-table-wrapper">
                    <table class="table table-hover mb-0 customer-table">
                        <thead>
                        <tr>
                            <th>S.No</th>
                            <th>Customer</th>
                            <th>Email</th>
                            <th>Phone</th>
                            <th>KYC Status</th>
                            <th class="text-end">Actions</th>
                        </tr>
                        </thead>

                        <tbody>
                        <c:forEach var="c" items="${customers}" varStatus="status">
                            <tr>
                                <td class="fw-bold text-muted">
                                    ${currentPage * pageSize + status.count}
                                </td>

                                <td>
                                    <div class="d-flex align-items-center gap-3">
                                        <div class="customer-avatar">
                                            <c:choose>
                                                <c:when test="${not empty c.name}">
                                                    ${c.name.substring(0,1).toUpperCase()}
                                                </c:when>
                                                <c:otherwise>
                                                    C
                                                </c:otherwise>
                                            </c:choose>
                                        </div>

                                        <div>
                                            <div class="customer-name">${c.name}</div>
                                            <div class="customer-subtext">Customer profile</div>
                                        </div>
                                    </div>
                                </td>

                                <td>
                                    <div class="customer-contact">
                                        <i class="bi bi-envelope me-1"></i>
                                        <c:choose>
                                            <c:when test="${not empty c.email}">
                                                ${c.email}
                                            </c:when>
                                            <c:otherwise>
                                                <span class="text-muted">Not provided</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                </td>

                                <td>
                                    <div class="customer-contact">
                                        <i class="bi bi-telephone me-1"></i>
                                        <c:choose>
                                            <c:when test="${not empty c.phone}">
                                                ${c.phone}
                                            </c:when>
                                            <c:otherwise>
                                                <span class="text-muted">Not provided</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                </td>

                                <td>
                                    <c:choose>
                                        <c:when test="${c.kycStatus == 'VERIFIED'}">
                                            <span class="kyc-badge kyc-verified">
                                                <i class="bi bi-check-circle"></i>${c.kycStatus}
                                            </span>
                                        </c:when>
                                        <c:when test="${c.kycStatus == 'PENDING'}">
                                            <span class="kyc-badge kyc-pending">
                                                <i class="bi bi-hourglass-split"></i>${c.kycStatus}
                                            </span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="kyc-badge kyc-other">
                                                <i class="bi bi-info-circle"></i>${c.kycStatus}
                                            </span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>

                                <td class="text-end">
                                    <div class="action-group">
                                        <a href="${pageContext.request.contextPath}/customers/${c.customerId}"
                                           class="btn btn-sm btn-outline-info action-btn"
                                           data-bs-toggle="tooltip"
                                           title="View Customer">
                                            <i class="bi bi-eye"></i>
                                        </a>

                                        <a href="${pageContext.request.contextPath}/customers/${c.customerId}/edit"
                                           class="btn btn-sm btn-outline-primary action-btn"
                                           data-bs-toggle="tooltip"
                                           title="Edit Customer">
                                            <i class="bi bi-pencil"></i>
                                        </a>

                                        <form method="post"
                                              action="${pageContext.request.contextPath}/customers/${c.customerId}/delete"
                                              class="d-inline"
                                              onsubmit="return confirm('Delete customer ${c.name}? This action cannot be undone.')">
                                            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />

                                            <button type="submit"
                                                    class="btn btn-sm btn-outline-danger action-btn"
                                                    data-bs-toggle="tooltip"
                                                    title="Delete Customer">
                                                <i class="bi bi-trash"></i>
                                            </button>
                                        </form>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </div>

                <!-- Mobile Card View -->
                <div class="customer-mobile-list">
                    <c:forEach var="c" items="${customers}" varStatus="status">
                        <div class="customer-mobile-card">
                            <div class="d-flex justify-content-between align-items-start gap-3">
                                <div class="d-flex align-items-center gap-3">
                                    <div class="customer-avatar">
                                        <c:choose>
                                            <c:when test="${not empty c.name}">
                                                ${c.name.substring(0,1).toUpperCase()}
                                            </c:when>
                                            <c:otherwise>
                                                C
                                            </c:otherwise>
                                        </c:choose>
                                    </div>

                                    <div>
                                        <div class="customer-name">${c.name}</div>
                                        <div class="customer-subtext">
                                            Customer No: ${currentPage * pageSize + status.count}
                                        </div>
                                        <div class="customer-db-id">System ID: #${c.customerId}</div>
                                    </div>
                                </div>

                                <c:choose>
                                    <c:when test="${c.kycStatus == 'VERIFIED'}">
                                        <span class="kyc-badge kyc-verified">
                                            <i class="bi bi-check-circle"></i>Verified
                                        </span>
                                    </c:when>
                                    <c:when test="${c.kycStatus == 'PENDING'}">
                                        <span class="kyc-badge kyc-pending">
                                            <i class="bi bi-hourglass-split"></i>Pending
                                        </span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="kyc-badge kyc-other">
                                            <i class="bi bi-info-circle"></i>${c.kycStatus}
                                        </span>
                                    </c:otherwise>
                                </c:choose>
                            </div>

                            <div class="customer-mobile-meta">
                                <div class="customer-mobile-meta-row">
                                    <span>Email</span>
                                    <span>
                                        <c:choose>
                                            <c:when test="${not empty c.email}">
                                                ${c.email}
                                            </c:when>
                                            <c:otherwise>
                                                Not provided
                                            </c:otherwise>
                                        </c:choose>
                                    </span>
                                </div>

                                <div class="customer-mobile-meta-row">
                                    <span>Phone</span>
                                    <span>
                                        <c:choose>
                                            <c:when test="${not empty c.phone}">
                                                ${c.phone}
                                            </c:when>
                                            <c:otherwise>
                                                Not provided
                                            </c:otherwise>
                                        </c:choose>
                                    </span>
                                </div>
                            </div>

                            <div class="customer-mobile-actions">
                                <a href="${pageContext.request.contextPath}/customers/${c.customerId}"
                                   class="btn btn-outline-info btn-sm">
                                    <i class="bi bi-eye"></i>
                                    <span>View</span>
                                </a>

                                <a href="${pageContext.request.contextPath}/customers/${c.customerId}/edit"
                                   class="btn btn-outline-primary btn-sm">
                                    <i class="bi bi-pencil"></i>
                                    <span>Edit</span>
                                </a>

                                <form method="post"
                                      action="${pageContext.request.contextPath}/customers/${c.customerId}/delete"
                                      onsubmit="return confirm('Delete customer ${c.name}? This action cannot be undone.')">
                                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />

                                    <button type="submit" class="btn btn-outline-danger btn-sm">
                                        <i class="bi bi-trash"></i>
                                        <span>Delete</span>
                                    </button>
                                </form>
                            </div>
                        </div>
                    </c:forEach>
                </div>

                <!-- Pagination -->
                <div class="pagination-wrapper">
                    <div class="pagination-info">
                        Showing page ${currentPage + 1} of ${totalPages}
                        &middot; Total ${totalCustomers} customers
                    </div>

                    <c:if test="${totalPages > 1}">
                        <nav aria-label="Customer pagination">
                            <ul class="pagination mb-0">

                                <c:url var="previousPageUrl" value="/customers">
                                    <c:param name="page" value="${currentPage - 1}" />
                                    <c:param name="size" value="${pageSize}" />
                                    <c:param name="keyword" value="${keyword}" />
                                    <c:param name="kycStatus" value="${kycStatus}" />
                                </c:url>

                                <li class="page-item ${currentPage == 0 ? 'disabled' : ''}">
                                    <a class="page-link"
                                       href="${currentPage == 0 ? '#' : previousPageUrl}">
                                        Previous
                                    </a>
                                </li>

                                <c:forEach begin="0" end="${totalPages - 1}" var="pageNo">
                                    <c:url var="pageUrl" value="/customers">
                                        <c:param name="page" value="${pageNo}" />
                                        <c:param name="size" value="${pageSize}" />
                                        <c:param name="keyword" value="${keyword}" />
                                        <c:param name="kycStatus" value="${kycStatus}" />
                                    </c:url>

                                    <li class="page-item ${pageNo == currentPage ? 'active' : ''}">
                                        <a class="page-link" href="${pageUrl}">
                                            ${pageNo + 1}
                                        </a>
                                    </li>
                                </c:forEach>

                                <c:url var="nextPageUrl" value="/customers">
                                    <c:param name="page" value="${currentPage + 1}" />
                                    <c:param name="size" value="${pageSize}" />
                                    <c:param name="keyword" value="${keyword}" />
                                    <c:param name="kycStatus" value="${kycStatus}" />
                                </c:url>

                                <li class="page-item ${currentPage + 1 >= totalPages ? 'disabled' : ''}">
                                    <a class="page-link"
                                       href="${currentPage + 1 >= totalPages ? '#' : nextPageUrl}">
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