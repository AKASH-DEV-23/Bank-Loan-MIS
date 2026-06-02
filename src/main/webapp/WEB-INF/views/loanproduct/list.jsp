<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="../header.jsp" %>

<style>
    .product-page-header {
        display: flex;
        flex-wrap: wrap;
        justify-content: space-between;
        align-items: flex-end;
        gap: 1rem;
        margin-bottom: 1.5rem;
    }

    .product-hero-card {
        position: relative;
        overflow: hidden;
        border-radius: 22px;
        padding: 24px;
        margin-bottom: 1.25rem;
        background:
            radial-gradient(circle at top right, rgba(34, 197, 94, 0.18), transparent 32%),
            linear-gradient(135deg, #0f172a 0%, #1d4ed8 65%, #0891b2 100%);
        color: #ffffff;
        box-shadow: 0 18px 42px rgba(15, 23, 42, 0.18);
    }

    .product-hero-card::after {
        content: "";
        position: absolute;
        width: 210px;
        height: 210px;
        border-radius: 50%;
        right: -70px;
        bottom: -90px;
        background: rgba(255, 255, 255, 0.12);
    }

    .product-hero-content {
        position: relative;
        z-index: 2;
        display: flex;
        justify-content: space-between;
        align-items: center;
        gap: 1.25rem;
        flex-wrap: wrap;
    }

    .product-hero-title {
        font-size: 1.35rem;
        font-weight: 900;
        margin-bottom: 6px;
        letter-spacing: -0.4px;
    }

    .product-hero-text {
        color: rgba(255, 255, 255, 0.78);
        margin-bottom: 0;
        max-width: 720px;
        font-size: 0.92rem;
        line-height: 1.6;
    }

    .product-hero-badge {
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

    .product-stat-grid {
        display: grid;
        grid-template-columns: repeat(3, minmax(0, 1fr));
        gap: 1rem;
        margin-bottom: 1.25rem;
    }

    .product-stat-card {
        background: #ffffff;
        border: 1px solid #e5e7eb;
        border-radius: 18px;
        padding: 1rem;
        box-shadow: 0 8px 22px rgba(15, 23, 42, 0.04);
        transition: all 0.22s ease;
    }

    .product-stat-card:hover {
        transform: translateY(-2px);
        box-shadow: 0 14px 30px rgba(15, 23, 42, 0.08);
    }

    .product-stat-card .stat-label {
        color: #64748b;
        font-size: 0.78rem;
        font-weight: 800;
        text-transform: uppercase;
        letter-spacing: 0.04em;
        margin-bottom: 0.35rem;
    }

    .product-stat-card .stat-value {
        font-size: 1.5rem;
        font-weight: 900;
        color: #0f172a;
        line-height: 1;
    }

    .product-stat-card .stat-icon {
        width: 40px;
        height: 40px;
        border-radius: 14px;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        font-size: 1.1rem;
    }

    .product-toolbar {
        display: flex;
        flex-wrap: wrap;
        gap: 0.75rem;
        align-items: center;
        justify-content: space-between;
        margin-bottom: 1rem;
    }

    .product-search-form {
        display: flex;
        flex-wrap: wrap;
        align-items: center;
        gap: 0.6rem;
    }

    .product-search {
        position: relative;
        max-width: 360px;
        width: 100%;
    }

    .product-search i {
        position: absolute;
        left: 13px;
        top: 50%;
        transform: translateY(-50%);
        color: #64748b;
        font-size: 0.9rem;
    }

    .product-search input {
        padding-left: 38px;
        border-radius: 12px;
        border: 1px solid #e2e8f0;
        font-size: 0.9rem;
        min-width: 280px;
    }

    .product-page-size {
        border-radius: 12px;
        border: 1px solid #e2e8f0;
        padding: 9px 12px;
        font-size: 0.9rem;
        background: #ffffff;
    }

    .product-grid {
        display: grid;
        grid-template-columns: repeat(3, minmax(0, 1fr));
        gap: 1rem;
        padding: 1rem;
    }

    .product-card {
        position: relative;
        overflow: hidden;
        border: 1px solid #e5e7eb;
        border-radius: 20px;
        background: #ffffff;
        box-shadow: 0 10px 26px rgba(15, 23, 42, 0.05);
        transition: all 0.24s ease;
        height: 100%;
        display: flex;
        flex-direction: column;
    }

    .product-card:hover {
        transform: translateY(-4px);
        box-shadow: 0 18px 36px rgba(15, 23, 42, 0.1);
    }

    .product-card-top {
        padding: 18px;
        border-bottom: 1px solid #e5e7eb;
        background:
            radial-gradient(circle at top right, rgba(37, 99, 235, 0.12), transparent 36%),
            #ffffff;
    }

    .product-title-row {
        display: flex;
        align-items: flex-start;
        gap: 12px;
    }

    .product-icon {
        width: 46px;
        height: 46px;
        border-radius: 16px;
        background: linear-gradient(135deg, #2563eb, #06b6d4);
        color: #ffffff;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        font-size: 1.25rem;
        flex-shrink: 0;
        box-shadow: 0 10px 20px rgba(37, 99, 235, 0.25);
    }

    .product-name {
        font-weight: 900;
        color: #0f172a;
        font-size: 1rem;
        margin-bottom: 4px;
        line-height: 1.3;
    }

    .product-id {
        font-size: 0.72rem;
        color: #94a3b8;
    }

    .product-card-body {
        padding: 18px;
        flex: 1;
    }

    .rate-box {
        border-radius: 18px;
        padding: 16px;
        margin-bottom: 16px;
        background: #ecfdf5;
        border: 1px solid #bbf7d0;
    }

    .rate-label {
        color: #15803d;
        font-size: 0.75rem;
        font-weight: 850;
        text-transform: uppercase;
        letter-spacing: 0.05em;
        margin-bottom: 5px;
    }

    .rate-value {
        color: #166534;
        font-size: 1.45rem;
        font-weight: 950;
        line-height: 1;
    }

    .product-detail-list {
        display: grid;
        gap: 10px;
    }

    .product-detail-item {
        display: flex;
        align-items: center;
        justify-content: space-between;
        gap: 1rem;
        padding: 10px 0;
        border-bottom: 1px dashed #e5e7eb;
    }

    .product-detail-item:last-child {
        border-bottom: none;
    }

    .product-detail-label {
        color: #64748b;
        font-size: 0.82rem;
        font-weight: 750;
        display: inline-flex;
        align-items: center;
        gap: 6px;
    }

    .product-detail-value {
        color: #0f172a;
        font-weight: 850;
        font-size: 0.88rem;
        text-align: right;
    }

    .product-card-footer {
        padding: 14px 18px;
        border-top: 1px solid #e5e7eb;
        background: #f8fafc;
    }

    .product-actions {
        display: grid;
        grid-template-columns: repeat(3, minmax(0, 1fr));
        gap: 0.5rem;
    }

    .product-actions form {
        width: 100%;
        margin: 0;
    }

    .product-actions .btn {
        width: 100%;
        min-height: 38px;
        border-radius: 12px;
        font-weight: 800;
        font-size: 0.8rem;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        gap: 5px;
        white-space: nowrap;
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

    @media (max-width: 1200px) {
        .product-grid {
            grid-template-columns: repeat(2, minmax(0, 1fr));
        }
    }

    @media (max-width: 991px) {
        .product-stat-grid {
            grid-template-columns: 1fr;
        }

        .product-page-header {
            align-items: flex-start;
        }

        .product-page-header .btn {
            width: 100%;
        }

        .product-search,
        .product-search input {
            max-width: 100%;
            min-width: 100%;
        }

        .product-search-form {
            width: 100%;
        }

        .product-search-form .btn,
        .product-search-form select {
            width: 100%;
        }

        .product-hero-content {
            align-items: flex-start;
        }
    }

    @media (max-width: 767px) {
        .product-grid {
            grid-template-columns: 1fr;
            padding: 1rem;
        }

        .card-body {
            padding: 0 !important;
        }

        .product-toolbar {
            align-items: stretch;
        }

        .product-toolbar > div:last-child {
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

        .product-hero-card {
            padding: 20px;
        }
    }

    @media (max-width: 380px) {
        .product-actions {
            grid-template-columns: 1fr;
        }

        .product-actions .btn {
            min-height: 40px;
        }
    }
</style>

<div class="product-page-header">
    <div>
        <h1 class="page-title">
            <i class="bi bi-grid-3x3-gap text-success me-2"></i>Loan Products
        </h1>
        <p class="page-subtitle">
            Manage loan offerings, interest rates, lending limits, and repayment tenure.
        </p>
    </div>

    <a href="${pageContext.request.contextPath}/loan-products/add" class="btn btn-success">
        <i class="bi bi-plus-circle me-2"></i>Add Loan Product
    </a>
</div>

<div class="product-hero-card">
    <div class="product-hero-content">
        <div>
            <div class="product-hero-title">Product Catalogue</div>
            <p class="product-hero-text">
                Maintain active loan products for customer applications. Keep interest rates,
                min/max loan amounts, and repayment tenure updated for accurate loan processing.
            </p>
        </div>

        <div class="product-hero-badge">
            <i class="bi bi-shield-check"></i>
            Admin Managed
        </div>
    </div>
</div>

<div class="product-stat-grid">
    <div class="product-stat-card">
        <div class="d-flex justify-content-between align-items-center">
            <div>
                <div class="stat-label">Total Products</div>
                <div class="stat-value">${allProductsCount}</div>
            </div>
            <div class="stat-icon bg-success-subtle text-success">
                <i class="bi bi-grid-3x3-gap"></i>
            </div>
        </div>
    </div>

    <div class="product-stat-card">
        <div class="d-flex justify-content-between align-items-center">
            <div>
                <div class="stat-label">Search Results</div>
                <div class="stat-value">${totalProducts}</div>
            </div>
            <div class="stat-icon bg-primary-subtle text-primary">
                <i class="bi bi-search"></i>
            </div>
        </div>
    </div>

    <div class="product-stat-card">
        <div class="d-flex justify-content-between align-items-center">
            <div>
                <div class="stat-label">Page Size</div>
                <div class="stat-value">${pageSize}</div>
            </div>
            <div class="stat-icon bg-info-subtle text-info">
                <i class="bi bi-layers"></i>
            </div>
        </div>
    </div>
</div>

<div class="card">
    <div class="card-header">
        <div class="product-toolbar">
            <div class="fw-bold">
                <i class="bi bi-list-ul me-2 text-success"></i>Available Loan Products
            </div>

            <form method="get"
                  action="${pageContext.request.contextPath}/loan-products"
                  class="product-search-form">

                <input type="hidden" name="page" value="0" />

                <div class="product-search">
                    <i class="bi bi-search"></i>
                    <input type="text"
                           class="form-control"
                           name="keyword"
                           value="${keyword}"
                           placeholder="Search product name...">
                </div>

                <select name="size"
                        class="product-page-size"
                        onchange="this.form.submit()">
                    <option value="6" ${pageSize == 6 ? 'selected' : ''}>6 / page</option>
                    <option value="9" ${pageSize == 9 ? 'selected' : ''}>9 / page</option>
                    <option value="12" ${pageSize == 12 ? 'selected' : ''}>12 / page</option>
                    <option value="24" ${pageSize == 24 ? 'selected' : ''}>24 / page</option>
                    <option value="48" ${pageSize == 48 ? 'selected' : ''}>48 / page</option>
                </select>

                <button type="submit" class="btn btn-success">
                    <i class="bi bi-search me-1"></i>Search
                </button>

                <c:if test="${not empty keyword}">
                    <a href="${pageContext.request.contextPath}/loan-products"
                       class="btn btn-outline-secondary">
                        Clear
                    </a>
                </c:if>

                <span class="badge bg-success-subtle text-success">
                    ${totalProducts} results
                </span>
            </form>
        </div>
    </div>

    <div class="card-body p-0">
        <c:choose>
            <c:when test="${empty products}">
                <div class="empty-state">
                    <i class="bi bi-inbox"></i>
                    <h5 class="fw-bold mb-1">No loan products found</h5>

                    <c:choose>
                        <c:when test="${not empty keyword}">
                            <p class="mb-3">No product matched your search keyword.</p>
                            <a href="${pageContext.request.contextPath}/loan-products"
                               class="btn btn-outline-secondary">
                                Clear Search
                            </a>
                        </c:when>
                        <c:otherwise>
                            <p class="mb-3">Create a new loan product to start accepting applications.</p>
                            <a href="${pageContext.request.contextPath}/loan-products/add"
                               class="btn btn-success">
                                <i class="bi bi-plus-circle me-2"></i>Add Loan Product
                            </a>
                        </c:otherwise>
                    </c:choose>
                </div>
            </c:when>

            <c:otherwise>
                <div class="product-grid">
                    <c:forEach var="p" items="${products}" varStatus="status">
                        <div class="product-card">
                            <div class="product-card-top">
                                <div class="product-title-row">
                                    <div class="product-icon">
                                        <i class="bi bi-credit-card"></i>
                                    </div>

                                    <div>
                                        <div class="product-name">${p.productName}</div>
                                        <div class="product-id">
                                            Product No: ${currentPage * pageSize + status.count}
                                            &middot; System ID: #${p.loanProductId}
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <div class="product-card-body">
                                <div class="rate-box">
                                    <div class="rate-label">Interest Rate</div>
                                    <div class="rate-value">${p.interestRate}% p.a.</div>
                                </div>

                                <div class="product-detail-list">
                                    <div class="product-detail-item">
                                        <div class="product-detail-label">
                                            <i class="bi bi-arrow-down-circle"></i>
                                            Min Amount
                                        </div>
                                        <div class="product-detail-value">
                                            &#8377; ${p.minAmount}
                                        </div>
                                    </div>

                                    <div class="product-detail-item">
                                        <div class="product-detail-label">
                                            <i class="bi bi-arrow-up-circle"></i>
                                            Max Amount
                                        </div>
                                        <div class="product-detail-value">
                                            &#8377; ${p.maxAmount}
                                        </div>
                                    </div>

                                    <div class="product-detail-item">
                                        <div class="product-detail-label">
                                            <i class="bi bi-calendar-check"></i>
                                            Tenure
                                        </div>
                                        <div class="product-detail-value">
                                            ${p.tenure} months
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <div class="product-card-footer">
                                <div class="product-actions">
                                    <a href="${pageContext.request.contextPath}/loan-products/${p.loanProductId}"
                                       class="btn btn-outline-info btn-sm"
                                       data-bs-toggle="tooltip"
                                       title="View Product">
                                        <i class="bi bi-eye"></i>
                                        <span>View</span>
                                    </a>

                                    <a href="${pageContext.request.contextPath}/loan-products/${p.loanProductId}/edit"
                                       class="btn btn-outline-primary btn-sm"
                                       data-bs-toggle="tooltip"
                                       title="Edit Product">
                                        <i class="bi bi-pencil"></i>
                                        <span>Edit</span>
                                    </a>

                                    <form method="post"
                                          action="${pageContext.request.contextPath}/loan-products/${p.loanProductId}/delete"
                                          onsubmit="return confirm('Delete loan product ${p.productName}? This action cannot be undone.')">
                                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />

                                        <button type="submit"
                                                class="btn btn-outline-danger btn-sm"
                                                data-bs-toggle="tooltip"
                                                title="Delete Product">
                                            <i class="bi bi-trash"></i>
                                            <span>Delete</span>
                                        </button>
                                    </form>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>

                <!-- Pagination -->
                <div class="pagination-wrapper">
                    <div class="pagination-info">
                        Showing page ${currentPage + 1} of ${totalPages}
                        &middot; Total ${totalProducts} products
                    </div>

                    <c:if test="${totalPages > 1}">
                        <nav aria-label="Loan product pagination">
                            <ul class="pagination mb-0">

                                <c:url var="previousPageUrl" value="/loan-products">
                                    <c:param name="page" value="${currentPage - 1}" />
                                    <c:param name="size" value="${pageSize}" />
                                    <c:param name="keyword" value="${keyword}" />
                                </c:url>

                                <li class="page-item ${currentPage == 0 ? 'disabled' : ''}">
                                    <a class="page-link"
                                       href="${currentPage == 0 ? '#' : previousPageUrl}">
                                        Previous
                                    </a>
                                </li>

                                <c:forEach begin="0" end="${totalPages - 1}" var="pageNo">
                                    <c:url var="pageUrl" value="/loan-products">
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

                                <c:url var="nextPageUrl" value="/loan-products">
                                    <c:param name="page" value="${currentPage + 1}" />
                                    <c:param name="size" value="${pageSize}" />
                                    <c:param name="keyword" value="${keyword}" />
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