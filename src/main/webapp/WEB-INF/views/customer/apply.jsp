<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="../header.jsp" %>

<div class="container-fluid px-0">

    <!-- Page Header -->
    <div class="loan-page-header mb-4">
        <div class="d-flex flex-column flex-md-row justify-content-between align-items-start align-items-md-center gap-3">
            <div>
                <h3 class="mb-1 fw-bold text-dark">
                    <i class="bi bi-file-earmark-plus-fill me-2 text-success"></i>
                    Apply for a Loan
                </h3>
                <p class="text-muted mb-0">
                    Search, select a loan product, enter the amount, and preview your estimated EMI.
                </p>
            </div>

            <a href="${pageContext.request.contextPath}/my-loans/applications"
               class="btn btn-light border shadow-sm">
                <i class="bi bi-arrow-left me-2"></i>
                Back to Applications
            </a>
        </div>
    </div>

    <div class="row g-4">

        <!-- Product Section -->
        <div class="col-xl-8 col-lg-7">

            <div class="card border-0 shadow-sm loan-section-card">
                <div class="card-body p-3 p-md-4">

                    <!-- Search and Count -->
                    <div class="d-flex flex-column flex-xl-row justify-content-between align-items-xl-center gap-3 mb-4">
                        <div>
                            <h5 class="mb-1 fw-bold">
                                Available Loan Products
                            </h5>
                            <p class="text-muted small mb-0">
                                Showing ${loanProducts.size()} of ${totalItems} products
                            </p>
                        </div>

                        <form method="get"
                              action="${pageContext.request.contextPath}/my-loans/apply"
                              class="product-search-form">

                            <div class="input-group search-box">
                                <span class="input-group-text bg-white">
                                    <i class="bi bi-search"></i>
                                </span>

                                <input type="text"
                                       name="keyword"
                                       value="${keyword}"
                                       class="form-control"
                                       placeholder="Search loan product">

                                <input type="hidden" name="size" value="${pageSize}">

                                <button type="submit" class="btn btn-success">
                                    Search
                                </button>

                                <c:if test="${not empty keyword}">
                                    <a href="${pageContext.request.contextPath}/my-loans/apply?size=${pageSize}"
                                       class="btn btn-outline-secondary">
                                        Clear
                                    </a>
                                </c:if>
                            </div>
                        </form>
                    </div>

                    <!-- Product Cards -->
                    <div class="row g-3" id="productCards">
                        <c:choose>
                            <c:when test="${empty loanProducts}">
                                <div class="col-12">
                                    <div class="empty-state text-center py-5">
                                        <div class="empty-icon mb-3">
                                            <i class="bi bi-search"></i>
                                        </div>
                                        <h5 class="fw-semibold">No loan products found</h5>
                                        <p class="text-muted mb-0">
                                            Try searching with a different keyword.
                                        </p>
                                    </div>
                                </div>
                            </c:when>

                            <c:otherwise>
                                <c:forEach var="p" items="${loanProducts}">
                                    <div class="col-sm-6 col-xl-4">
                                        <div class="card product-card compact-product-card h-100 border-0"
                                             role="button"
                                             tabindex="0"
                                             aria-label="Select ${p.productName}"
                                             data-product-id="${p.loanProductId}"
                                             data-product-name="${p.productName}"
                                             data-min="${p.minAmount}"
                                             data-max="${p.maxAmount}"
                                             data-rate="${p.interestRate}"
                                             data-tenure="${p.tenure}"
                                             onclick="selectProduct(this)"
                                             onkeydown="handleProductKey(event, this)">

                                            <div class="card-body p-3">

                                                <div class="d-flex justify-content-between align-items-start mb-2">
                                                    <div class="product-icon-sm">
                                                        <i class="bi bi-bank"></i>
                                                    </div>

                                                    <span class="badge rounded-pill bg-success-subtle text-success border border-success-subtle">
                                                        ${p.interestRate}% p.a.
                                                    </span>
                                                </div>

                                                <h6 class="fw-bold text-dark mb-2 product-name-clamp">
                                                    ${p.productName}
                                                </h6>

                                                <div class="small text-muted mb-2">
                                                    <i class="bi bi-cash-coin me-1 text-success"></i>
                                                    &#8377;${p.minAmount} - &#8377;${p.maxAmount}
                                                </div>

                                                <div class="small text-muted mb-3">
                                                    <i class="bi bi-calendar3 me-1 text-primary"></i>
                                                    ${p.tenure} months tenure
                                                </div>

                                                <div class="select-product-footer">
                                                    <span class="small fw-semibold">
                                                        Select Product
                                                    </span>
                                                    <i class="bi bi-arrow-right-circle"></i>
                                                </div>

                                            </div>
                                        </div>
                                    </div>
                                </c:forEach>
                            </c:otherwise>
                        </c:choose>
                    </div>

                    <!-- Pagination -->
                    <c:if test="${totalPages > 1}">
                        <nav class="mt-4" aria-label="Loan product pagination">
                            <ul class="pagination justify-content-center flex-wrap gap-1 mb-0">

                                <!-- Previous -->
                                <c:url var="prevUrl" value="/my-loans/apply">
                                    <c:param name="keyword" value="${keyword}" />
                                    <c:param name="page" value="${currentPage - 1}" />
                                    <c:param name="size" value="${pageSize}" />
                                </c:url>

                                <li class="page-item ${currentPage == 0 ? 'disabled' : ''}">
                                    <a class="page-link" href="${currentPage == 0 ? '#' : prevUrl}">
                                        <i class="bi bi-chevron-left"></i>
                                        Previous
                                    </a>
                                </li>

                                <!-- Page Numbers -->
                                <c:forEach begin="0" end="${totalPages - 1}" var="i">
                                    <c:url var="pageUrl" value="/my-loans/apply">
                                        <c:param name="keyword" value="${keyword}" />
                                        <c:param name="page" value="${i}" />
                                        <c:param name="size" value="${pageSize}" />
                                    </c:url>

                                    <li class="page-item ${currentPage == i ? 'active' : ''}">
                                        <a class="page-link" href="${pageUrl}">
                                            ${i + 1}
                                        </a>
                                    </li>
                                </c:forEach>

                                <!-- Next -->
                                <c:url var="nextUrl" value="/my-loans/apply">
                                    <c:param name="keyword" value="${keyword}" />
                                    <c:param name="page" value="${currentPage + 1}" />
                                    <c:param name="size" value="${pageSize}" />
                                </c:url>

                                <li class="page-item ${currentPage + 1 >= totalPages ? 'disabled' : ''}">
                                    <a class="page-link" href="${currentPage + 1 >= totalPages ? '#' : nextUrl}">
                                        Next
                                        <i class="bi bi-chevron-right"></i>
                                    </a>
                                </li>

                            </ul>
                        </nav>
                    </c:if>

                </div>
            </div>

        </div>

        <!-- Application Form -->
        <div class="col-xl-4 col-lg-5">

            <div class="card border-0 shadow-sm sticky-lg-top application-card">
                <div class="card-header bg-white border-0 p-3 p-md-4 pb-0">
                    <h5 class="mb-1 fw-bold">
                        <i class="bi bi-pencil-square me-2 text-success"></i>
                        Application Form
                    </h5>
                    <p class="text-muted small mb-0">
                        Fill in the loan details below.
                    </p>
                </div>

                <div class="card-body p-3 p-md-4">

                    <form method="post"
                          action="${pageContext.request.contextPath}/my-loans/apply"
                          id="loanApplyForm"
                          novalidate>

                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />

                        <!-- Hidden Product ID -->
                        <input type="hidden" name="loanProductId" id="loanProductId">

                        <!-- Customer -->
                        <div class="mb-3">
                            <label class="form-label fw-semibold">
                                Applying As
                            </label>

                            <div class="input-group">
                                <span class="input-group-text bg-light">
                                    <i class="bi bi-person-circle"></i>
                                </span>
                                <input type="text"
                                       class="form-control bg-light"
                                       value="${customer.name}"
                                       readonly>
                            </div>
                        </div>

                        <!-- Selected Product -->
                        <div class="mb-3">
                            <label class="form-label fw-semibold" for="selectedProductName">
                                Selected Loan Product <span class="text-danger">*</span>
                            </label>

                            <div class="input-group">
                                <span class="input-group-text bg-light">
                                    <i class="bi bi-bank"></i>
                                </span>

                                <input type="text"
                                       id="selectedProductName"
                                       class="form-control bg-light"
                                       placeholder="Select a product from the left"
                                       readonly>
                            </div>

                            <small class="text-danger d-none mt-1 d-block" id="productError">
                                Please select a loan product.
                            </small>

                            <div class="form-text" id="amountHint">
                                Choose a product to view eligible amount range.
                            </div>
                        </div>

                        <!-- Amount -->
                        <div class="mb-3">
                            <label class="form-label fw-semibold" for="loanAmount">
                                Loan Amount (&#8377;) <span class="text-danger">*</span>
                            </label>

                            <div class="input-group">
                                <span class="input-group-text bg-light">
                                    &#8377;
                                </span>

                                <input type="number"
                                       name="loanAmount"
                                       id="loanAmount"
                                       class="form-control"
                                       step="0.01"
                                       min="1"
                                       placeholder="Enter loan amount"
                                       required>
                            </div>

                            <small class="text-danger d-none mt-1 d-block" id="amountError"></small>
                        </div>

                        <!-- Selected Product Summary -->
                        <div id="productSummary" class="summary-box d-none mb-3">
                            <div class="d-flex align-items-center justify-content-between mb-2">
                                <span class="fw-semibold text-muted small">Selected Product</span>
                                <i class="bi bi-check-circle-fill text-success"></i>
                            </div>

                            <h6 class="fw-bold mb-2" id="summaryProductName"></h6>

                            <div class="row g-2 small">
                                <div class="col-6">
                                    <div class="summary-mini">
                                        <span class="text-muted">Interest</span>
                                        <strong id="summaryRate"></strong>
                                    </div>
                                </div>

                                <div class="col-6">
                                    <div class="summary-mini">
                                        <span class="text-muted">Tenure</span>
                                        <strong id="summaryTenure"></strong>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- EMI Preview -->
                        <div id="emiPreview" class="emi-preview d-none mb-3">
                            <div class="d-flex justify-content-between align-items-center">
                                <div>
                                    <p class="small text-muted mb-1">
                                        Estimated Monthly EMI
                                    </p>
                                    <h4 class="fw-bold mb-0 text-success">
                                        &#8377;<span id="emiAmount"></span>
                                    </h4>
                                </div>

                                <div class="emi-icon">
                                    <i class="bi bi-calculator"></i>
                                </div>
                            </div>

                            <p class="small text-muted mb-0 mt-2">
                                This is an indicative estimate. Final EMI may vary after approval.
                            </p>
                        </div>

                        <!-- Submit -->
                        <button type="submit"
                                class="btn btn-success btn-lg w-100 shadow-sm"
                                id="submitBtn">
                            <i class="bi bi-send-fill me-2"></i>
                            Submit Application
                        </button>

                    </form>
                </div>
            </div>

        </div>

    </div>
</div>

<style>
    body {
        background-color: #f6f8fb;
    }

    .loan-page-header {
        background: linear-gradient(135deg, #ecfdf5, #ffffff);
        border: 1px solid #e5e7eb;
        border-radius: 1.25rem;
        padding: 1.25rem;
        box-shadow: 0 8px 24px rgba(15, 23, 42, 0.04);
    }

    .loan-section-card,
    .application-card {
        border-radius: 1.25rem;
        overflow: hidden;
    }

    .sticky-lg-top {
        top: 1rem;
        z-index: 10;
    }

    .product-search-form {
        width: 100%;
        max-width: 520px;
    }

    .search-box {
        box-shadow: 0 8px 18px rgba(15, 23, 42, 0.05);
        border-radius: 0.85rem;
        overflow: hidden;
    }

    .product-card {
        cursor: pointer;
        border-radius: 1rem;
        background: #ffffff;
        box-shadow: 0 8px 22px rgba(15, 23, 42, 0.06);
        transition: all 0.2s ease-in-out;
        position: relative;
        overflow: hidden;
    }

    .product-card::before {
        content: "";
        position: absolute;
        inset: 0;
        border: 2px solid transparent;
        border-radius: 1rem;
        transition: border-color 0.2s ease-in-out;
        pointer-events: none;
    }

    .product-card:hover,
    .product-card:focus {
        transform: translateY(-4px);
        box-shadow: 0 14px 32px rgba(15, 23, 42, 0.10);
        outline: none;
    }

    .product-card:hover::before,
    .product-card:focus::before,
    .product-card.selected::before {
        border-color: #198754;
    }

    .product-card.selected {
        background: linear-gradient(135deg, #ecfdf5, #ffffff);
        transform: translateY(-4px);
    }

    .product-icon-sm {
        width: 38px;
        height: 38px;
        border-radius: 13px;
        background: #ecfdf5;
        color: #198754;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 1.15rem;
    }

    .product-name-clamp {
        min-height: 42px;
        line-height: 1.35;
        display: -webkit-box;
        -webkit-line-clamp: 2;
        -webkit-box-orient: vertical;
        overflow: hidden;
    }

    .select-product-footer {
        display: flex;
        align-items: center;
        justify-content: space-between;
        color: #198754;
        border-top: 1px dashed #d1d5db;
        padding-top: 0.75rem;
        margin-top: 0.75rem;
    }

    .empty-state {
        border: 1px dashed #d1d5db;
        border-radius: 1rem;
        background: #ffffff;
    }

    .empty-icon {
        width: 64px;
        height: 64px;
        border-radius: 50%;
        margin: 0 auto;
        background: #fff7ed;
        color: #f59e0b;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 2rem;
    }

    .summary-box {
        border: 1px solid #d1fae5;
        background: #ecfdf5;
        border-radius: 1rem;
        padding: 1rem;
    }

    .summary-mini {
        background: #ffffff;
        border-radius: 0.75rem;
        padding: 0.65rem;
        display: flex;
        flex-direction: column;
        gap: 0.15rem;
    }

    .emi-preview {
        border-radius: 1rem;
        padding: 1rem;
        background: linear-gradient(135deg, #eff6ff, #ecfdf5);
        border: 1px solid #bfdbfe;
    }

    .emi-icon {
        width: 48px;
        height: 48px;
        border-radius: 16px;
        background: #ffffff;
        color: #198754;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 1.4rem;
        box-shadow: 0 8px 18px rgba(15, 23, 42, 0.08);
    }

    .form-control,
    .form-select,
    .input-group-text {
        border-radius: 0.75rem;
    }

    .input-group .form-control {
        border-top-left-radius: 0;
        border-bottom-left-radius: 0;
    }

    .input-group .input-group-text {
        border-top-right-radius: 0;
        border-bottom-right-radius: 0;
    }

    .btn {
        border-radius: 0.85rem;
    }

    .pagination .page-link {
        border-radius: 0.65rem;
        color: #198754;
        border: 1px solid #d1d5db;
    }

    .pagination .page-item.active .page-link {
        background-color: #198754;
        border-color: #198754;
        color: #ffffff;
    }

    .pagination .page-item.disabled .page-link {
        color: #9ca3af;
        background-color: #f9fafb;
    }

    @media (max-width: 991.98px) {
        .sticky-lg-top {
            position: static !important;
        }
    }

    @media (max-width: 767.98px) {
        .product-search-form {
            max-width: 100%;
        }

        .search-box {
            flex-wrap: nowrap;
        }

        .search-box .btn {
            padding-left: 0.75rem;
            padding-right: 0.75rem;
        }
    }

    @media (max-width: 575.98px) {
        .loan-page-header {
            padding: 1rem;
            border-radius: 1rem;
        }

        .card-body,
        .card-header {
            padding: 1rem !important;
        }

        .product-name-clamp {
            min-height: auto;
        }

        .pagination .page-link {
            padding: 0.45rem 0.65rem;
            font-size: 0.875rem;
        }
    }
</style>

<script>
    let selectedProductData = null;

    document.addEventListener("DOMContentLoaded", function () {
        const amountInput = document.getElementById("loanAmount");
        const form = document.getElementById("loanApplyForm");

        amountInput.addEventListener("input", calcEMI);

        form.addEventListener("submit", function (e) {
            if (!validateForm()) {
                e.preventDefault();
            }
        });

        updateAmountHint();
    });

    function formatCurrency(value) {
        const number = parseFloat(value);

        if (isNaN(number)) {
            return value;
        }

        return number.toLocaleString("en-IN", {
            minimumFractionDigits: 2,
            maximumFractionDigits: 2
        });
    }

    function selectProduct(card) {
        selectedProductData = {
            id: card.dataset.productId,
            name: card.dataset.productName,
            min: card.dataset.min,
            max: card.dataset.max,
            rate: card.dataset.rate,
            tenure: card.dataset.tenure
        };

        document.getElementById("loanProductId").value = selectedProductData.id;
        document.getElementById("selectedProductName").value = selectedProductData.name;

        document.getElementById("productError").classList.add("d-none");
        document.getElementById("selectedProductName").classList.remove("is-invalid");

        document.querySelectorAll(".product-card").forEach(function (item) {
            item.classList.remove("selected");
            item.setAttribute("aria-selected", "false");
        });

        card.classList.add("selected");
        card.setAttribute("aria-selected", "true");

        updateAmountHint();
        updateProductSummary();
        calcEMI();

        document.getElementById("loanAmount").focus();
    }

    function handleProductKey(event, card) {
        if (event.key === "Enter" || event.key === " ") {
            event.preventDefault();
            selectProduct(card);
        }
    }

    function updateAmountHint() {
        const hint = document.getElementById("amountHint");
        const amountInput = document.getElementById("loanAmount");

        if (selectedProductData && selectedProductData.min && selectedProductData.max) {
            const rupee = "\u20B9";
            hint.textContent = "Allowed range: " + rupee +
                formatCurrency(selectedProductData.min) +
                " - " + rupee +
                formatCurrency(selectedProductData.max);

            amountInput.min = selectedProductData.min;
            amountInput.max = selectedProductData.max;
        } else {
            hint.textContent = "Choose a product to view eligible amount range.";
            amountInput.removeAttribute("max");
            amountInput.min = "1";
        }
    }

    function updateProductSummary() {
        const summary = document.getElementById("productSummary");
        const productName = document.getElementById("summaryProductName");
        const rate = document.getElementById("summaryRate");
        const tenure = document.getElementById("summaryTenure");

        if (!selectedProductData) {
            summary.classList.add("d-none");
            return;
        }

        productName.textContent = selectedProductData.name;
        rate.textContent = selectedProductData.rate + "% p.a.";
        tenure.textContent = selectedProductData.tenure + " months";

        summary.classList.remove("d-none");
    }

    function validateAmount() {
        const amountInput = document.getElementById("loanAmount");
        const error = document.getElementById("amountError");

        const amount = parseFloat(amountInput.value);

        error.classList.add("d-none");
        error.textContent = "";
        amountInput.classList.remove("is-invalid");

        if (!amountInput.value) {
            return true;
        }

        if (isNaN(amount) || amount <= 0) {
            error.textContent = "Please enter a valid loan amount.";
            error.classList.remove("d-none");
            amountInput.classList.add("is-invalid");
            return false;
        }

        if (!selectedProductData) {
            return true;
        }

        const min = parseFloat(selectedProductData.min);
        const max = parseFloat(selectedProductData.max);

        if (amount < min || amount > max) {
        const rupee = "\u20B9";
        error.textContent = "Loan amount must be between " + rupee +
            formatCurrency(min) +
            " and " + rupee +
            formatCurrency(max) +
            ".";

            error.classList.remove("d-none");
            amountInput.classList.add("is-invalid");
            return false;
        }

        return true;
    }

    function validateForm() {
        const productId = document.getElementById("loanProductId");
        const selectedProductName = document.getElementById("selectedProductName");
        const productError = document.getElementById("productError");
        const amountInput = document.getElementById("loanAmount");
        const amountError = document.getElementById("amountError");

        let isValid = true;

        selectedProductName.classList.remove("is-invalid");
        amountInput.classList.remove("is-invalid");
        productError.classList.add("d-none");
        amountError.classList.add("d-none");

        if (!productId.value) {
            selectedProductName.classList.add("is-invalid");
            productError.classList.remove("d-none");
            isValid = false;
        }

        if (!amountInput.value) {
            amountInput.classList.add("is-invalid");
            amountError.textContent = "Please enter loan amount.";
            amountError.classList.remove("d-none");
            isValid = false;
        }

        if (!validateAmount()) {
            isValid = false;
        }

        return isValid;
    }

    function calcEMI() {
        const amountInput = document.getElementById("loanAmount");
        const emiPreview = document.getElementById("emiPreview");
        const emiAmount = document.getElementById("emiAmount");

        const amount = parseFloat(amountInput.value);

        if (!amount || !selectedProductData) {
            emiPreview.classList.add("d-none");
            return;
        }

        if (!validateAmount()) {
            emiPreview.classList.add("d-none");
            return;
        }

        const annualRate = parseFloat(selectedProductData.rate);
        const tenure = parseInt(selectedProductData.tenure);

        if (!tenure || tenure <= 0) {
            emiPreview.classList.add("d-none");
            return;
        }

        const monthlyRate = annualRate / 12 / 100;
        let emi;

        if (monthlyRate === 0) {
            emi = amount / tenure;
        } else {
            emi = amount * monthlyRate * Math.pow(1 + monthlyRate, tenure)
                / (Math.pow(1 + monthlyRate, tenure) - 1);
        }

        emiAmount.textContent = formatCurrency(emi);
        emiPreview.classList.remove("d-none");
    }
</script>

<%@ include file="../footer.jsp" %>