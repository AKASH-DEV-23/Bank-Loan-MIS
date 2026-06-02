<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ include file="../header.jsp" %>

<c:set var="isEdit" value="${product.loanProductId != null}" />
<c:set var="formAction" value="${pageContext.request.contextPath}/loan-products/add" />

<c:if test="${isEdit}">
    <c:set var="formAction" value="${pageContext.request.contextPath}/loan-products/${product.loanProductId}/edit" />
</c:if>

<style>
    .product-form-shell {
        max-width: 1180px;
        margin: 0 auto;
    }

    .product-form-header {
        display: flex;
        flex-wrap: wrap;
        justify-content: space-between;
        align-items: flex-end;
        gap: 1rem;
        margin-bottom: 1.5rem;
    }

    .product-form-card {
        background: #ffffff;
        border: 1px solid #e5e7eb;
        border-radius: 22px;
        overflow: hidden;
        box-shadow: 0 16px 40px rgba(15, 23, 42, 0.08);
    }

    .product-form-top {
        padding: 24px 26px;
        background:
            radial-gradient(circle at top right, rgba(34, 197, 94, 0.18), transparent 34%),
            linear-gradient(135deg, #ffffff 0%, #f8fafc 100%);
        border-bottom: 1px solid #e5e7eb;
        display: flex;
        justify-content: space-between;
        align-items: center;
        gap: 1rem;
    }

    .product-form-title-area {
        display: flex;
        align-items: center;
        gap: 14px;
    }

    .product-form-icon {
        width: 54px;
        height: 54px;
        border-radius: 18px;
        background: linear-gradient(135deg, #16a34a, #06b6d4);
        color: #ffffff;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        font-size: 1.45rem;
        box-shadow: 0 12px 26px rgba(22, 163, 74, 0.25);
        flex-shrink: 0;
    }

    .product-form-heading {
        font-size: 1.25rem;
        font-weight: 900;
        color: #0f172a;
        margin-bottom: 3px;
        letter-spacing: -0.3px;
    }

    .product-form-caption {
        color: #64748b;
        font-size: 0.9rem;
        margin-bottom: 0;
    }

    .mode-pill {
        border-radius: 999px;
        padding: 7px 12px;
        font-size: 0.76rem;
        font-weight: 850;
        display: inline-flex;
        align-items: center;
        gap: 6px;
        white-space: nowrap;
    }

    .mode-pill-create {
        background: #dcfce7;
        color: #15803d;
    }

    .mode-pill-edit {
        background: #fef3c7;
        color: #92400e;
    }

    .product-form-body {
        padding: 26px;
    }

    .product-form-layout {
        display: grid;
        grid-template-columns: minmax(0, 1.45fr) minmax(280px, 0.75fr);
        gap: 24px;
    }

    .form-section-title {
        font-size: 0.82rem;
        text-transform: uppercase;
        letter-spacing: 0.08em;
        color: #64748b;
        font-weight: 850;
        margin-bottom: 14px;
        display: flex;
        align-items: center;
        gap: 8px;
    }

    .product-input-group {
        position: relative;
    }

    .product-input-group .input-icon {
        position: absolute;
        left: 14px;
        top: 50%;
        transform: translateY(-50%);
        color: #64748b;
        font-size: 0.95rem;
        pointer-events: none;
        z-index: 2;
    }

    .product-input-group .form-control {
        padding-left: 42px;
    }

    .form-label {
        color: #334155;
        font-size: 0.83rem;
        margin-bottom: 7px;
    }

    .form-control {
        min-height: 44px;
        font-size: 0.92rem;
    }

    .field-help {
        color: #64748b;
        font-size: 0.78rem;
        margin-top: 6px;
    }

    .required-star {
        color: #dc2626;
    }

    .client-form-error {
        display: none;
        border-radius: 14px;
        background: #fee2e2;
        color: #991b1b;
        padding: 12px 14px;
        font-size: 0.86rem;
        margin-bottom: 18px;
        align-items: center;
        gap: 8px;
        font-weight: 650;
    }

    .client-form-error.show {
        display: flex;
    }

    .side-panel {
        background: #f8fafc;
        border: 1px solid #e5e7eb;
        border-radius: 18px;
        padding: 18px;
        height: fit-content;
        position: sticky;
        top: 96px;
    }

    .side-panel-block {
        padding-bottom: 16px;
        margin-bottom: 16px;
        border-bottom: 1px solid #e5e7eb;
    }

    .side-panel-block:last-child {
        border-bottom: none;
        margin-bottom: 0;
        padding-bottom: 0;
    }

    .side-panel-title {
        font-size: 0.9rem;
        font-weight: 900;
        color: #0f172a;
        margin-bottom: 10px;
        display: flex;
        align-items: center;
        gap: 8px;
    }

    .side-panel-text {
        color: #64748b;
        font-size: 0.84rem;
        line-height: 1.55;
        margin-bottom: 0;
    }

    .preview-box {
        border-radius: 18px;
        padding: 16px;
        background: #ffffff;
        border: 1px solid #e5e7eb;
        margin-top: 12px;
    }

    .preview-label {
        color: #64748b;
        font-size: 0.76rem;
        font-weight: 850;
        text-transform: uppercase;
        letter-spacing: 0.05em;
        margin-bottom: 6px;
    }

    .preview-value {
        font-size: 1.1rem;
        font-weight: 900;
        color: #0f172a;
        word-break: break-word;
    }

    .policy-list {
        display: grid;
        gap: 8px;
        margin: 0;
        padding: 0;
        list-style: none;
    }

    .policy-list li {
        display: flex;
        align-items: flex-start;
        gap: 8px;
        color: #475569;
        font-size: 0.82rem;
        line-height: 1.35;
    }

    .policy-list i {
        color: #16a34a;
        margin-top: 2px;
        flex-shrink: 0;
    }

    .product-form-actions {
        margin-top: 24px;
        padding-top: 22px;
        border-top: 1px solid #e5e7eb;
        display: flex;
        justify-content: space-between;
        align-items: center;
        gap: 1rem;
        flex-wrap: wrap;
    }

    .product-form-actions-left {
        color: #64748b;
        font-size: 0.8rem;
        display: flex;
        align-items: center;
        gap: 8px;
    }

    .product-form-actions-right {
        display: flex;
        gap: 10px;
        flex-wrap: wrap;
    }

    .product-form-actions .btn {
        min-width: 145px;
        padding: 10px 16px;
    }

    @media (max-width: 991px) {
        .product-form-layout {
            grid-template-columns: 1fr;
        }

        .side-panel {
            position: static;
        }

        .product-form-top {
            align-items: flex-start;
            flex-direction: column;
        }
    }

    @media (max-width: 576px) {
        .product-form-header {
            align-items: flex-start;
        }

        .product-form-header .btn {
            width: 100%;
        }

        .product-form-body {
            padding: 20px;
        }

        .product-form-top {
            padding: 20px;
        }

        .product-form-title-area {
            align-items: flex-start;
        }

        .product-form-icon {
            width: 48px;
            height: 48px;
            border-radius: 16px;
            font-size: 1.25rem;
        }

        .product-form-actions {
            align-items: stretch;
        }

        .product-form-actions-right,
        .product-form-actions-right .btn {
            width: 100%;
        }

        .product-form-actions .btn {
            min-width: 100%;
        }
    }
</style>

<div class="product-form-shell">

    <div class="product-form-header">
        <div>
            <h1 class="page-title">
                <i class="bi ${isEdit ? 'bi-pencil-square' : 'bi-plus-circle'} text-success me-2"></i>
                <c:choose>
                    <c:when test="${isEdit}">Edit Loan Product</c:when>
                    <c:otherwise>Add Loan Product</c:otherwise>
                </c:choose>
            </h1>

            <p class="page-subtitle">
                <c:choose>
                    <c:when test="${isEdit}">
                        Update product interest rate, loan limits, and repayment tenure.
                    </c:when>
                    <c:otherwise>
                        Create a new loan product for customer loan applications.
                    </c:otherwise>
                </c:choose>
            </p>
        </div>

        <a href="${pageContext.request.contextPath}/loan-products" class="btn btn-outline-secondary">
            <i class="bi bi-arrow-left me-2"></i>Back to Products
        </a>
    </div>

    <div class="product-form-card">

        <div class="product-form-top">
            <div class="product-form-title-area">
                <div class="product-form-icon">
                    <i class="bi ${isEdit ? 'bi-credit-card-2-front' : 'bi-credit-card'}"></i>
                </div>

                <div>
                    <h2 class="product-form-heading">
                        <c:choose>
                            <c:when test="${isEdit}">Update Product Configuration</c:when>
                            <c:otherwise>New Product Configuration</c:otherwise>
                        </c:choose>
                    </h2>

                    <p class="product-form-caption">
                        Configure customer-facing loan product details accurately.
                    </p>
                </div>
            </div>

            <c:choose>
                <c:when test="${isEdit}">
                    <span class="mode-pill mode-pill-edit">
                        <i class="bi bi-pencil-square"></i>Edit Mode
                    </span>
                </c:when>
                <c:otherwise>
                    <span class="mode-pill mode-pill-create">
                        <i class="bi bi-plus-circle"></i>Create Mode
                    </span>
                </c:otherwise>
            </c:choose>
        </div>

        <div class="product-form-body">

            <div class="client-form-error" id="clientFormError">
                <i class="bi bi-exclamation-triangle-fill"></i>
                <span id="clientFormErrorText"></span>
            </div>

            <form:form action="${formAction}" method="post" modelAttribute="product" id="loanProductForm">
                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />

                <c:if test="${isEdit}">
                    <form:hidden path="loanProductId" />
                </c:if>

                <div class="product-form-layout">

                    <div>
                        <div class="form-section-title">
                            <i class="bi bi-sliders text-success"></i>
                            Product Details
                        </div>

                        <div class="row g-4">

                            <div class="col-md-6">
                                <label for="productName" class="form-label fw-bold">
                                    Product Name <span class="required-star">*</span>
                                </label>

                                <div class="product-input-group">
                                    <i class="bi bi-credit-card input-icon"></i>
                                    <form:input path="productName"
                                                id="productName"
                                                cssClass="form-control"
                                                placeholder="e.g. Personal Loan, Home Loan"
                                                maxlength="80"
                                                autocomplete="off" />
                                </div>

                                <form:errors path="productName" cssClass="text-danger small d-block mt-1" />
                                <div class="field-help">Use a clear customer-friendly product name.</div>
                            </div>

                            <div class="col-md-6">
                                <label for="interestRate" class="form-label fw-bold">
                                    Interest Rate (% p.a.) <span class="required-star">*</span>
                                </label>

                                <div class="product-input-group">
                                    <i class="bi bi-percent input-icon"></i>
                                    <form:input path="interestRate"
                                                id="interestRate"
                                                type="number"
                                                step="0.01"
                                                min="0"
                                                max="100"
                                                cssClass="form-control"
                                                placeholder="e.g. 10.50" />
                                </div>

                                <form:errors path="interestRate" cssClass="text-danger small d-block mt-1" />
                                <div class="field-help">Annual interest rate shown to customers.</div>
                            </div>

                            <div class="col-md-4">
                                <label for="minAmount" class="form-label fw-bold">
                                    Minimum Amount (₹) <span class="required-star">*</span>
                                </label>

                                <div class="product-input-group">
                                    <i class="bi bi-currency-rupee input-icon"></i>
                                    <form:input path="minAmount"
                                                id="minAmount"
                                                type="number"
                                                step="0.01"
                                                min="0"
                                                cssClass="form-control"
                                                placeholder="e.g. 10000" />
                                </div>

                                <form:errors path="minAmount" cssClass="text-danger small d-block mt-1" />
                            </div>

                            <div class="col-md-4">
                                <label for="maxAmount" class="form-label fw-bold">
                                    Maximum Amount (₹) <span class="required-star">*</span>
                                </label>

                                <div class="product-input-group">
                                    <i class="bi bi-currency-rupee input-icon"></i>
                                    <form:input path="maxAmount"
                                                id="maxAmount"
                                                type="number"
                                                step="0.01"
                                                min="0"
                                                cssClass="form-control"
                                                placeholder="e.g. 5000000" />
                                </div>

                                <form:errors path="maxAmount" cssClass="text-danger small d-block mt-1" />
                            </div>

                            <div class="col-md-4">
                                <label for="tenure" class="form-label fw-bold">
                                    Tenure (months) <span class="required-star">*</span>
                                </label>

                                <div class="product-input-group">
                                    <i class="bi bi-calendar-check input-icon"></i>
                                    <form:input path="tenure"
                                                id="tenure"
                                                type="number"
                                                min="1"
                                                max="360"
                                                cssClass="form-control"
                                                placeholder="e.g. 60" />
                                </div>

                                <form:errors path="tenure" cssClass="text-danger small d-block mt-1" />
                            </div>

                        </div>

                        <div class="product-form-actions">
                            <div class="product-form-actions-left">
                                <i class="bi bi-shield-check text-success"></i>
                                <span>Product configuration is used during loan application processing.</span>
                            </div>

                            <div class="product-form-actions-right">
                                <a href="${pageContext.request.contextPath}/loan-products"
                                   class="btn btn-outline-secondary">
                                    <i class="bi bi-x-circle me-2"></i>Cancel
                                </a>

                                <button type="submit" class="btn btn-success" id="submitBtn">
                                    <i class="bi bi-save me-2"></i>
                                    <c:choose>
                                        <c:when test="${isEdit}">Update Product</c:when>
                                        <c:otherwise>Add Product</c:otherwise>
                                    </c:choose>
                                </button>
                            </div>
                        </div>
                    </div>

                    <aside class="side-panel">

                        <div class="side-panel-block">
                            <div class="side-panel-title">
                                <i class="bi bi-eye text-primary"></i>
                                Live Preview
                            </div>

                            <p class="side-panel-text">
                                Review key values before saving the loan product.
                            </p>

                            <div class="preview-box">
                                <div class="preview-label">Product</div>
                                <div class="preview-value" id="previewProductName">Loan Product</div>
                            </div>

                            <div class="preview-box">
                                <div class="preview-label">Amount Range</div>
                                <div class="preview-value" id="previewAmountRange">₹0 - ₹0</div>
                            </div>

                            <div class="preview-box">
                                <div class="preview-label">Rate & Tenure</div>
                                <div class="preview-value" id="previewRateTenure">0% p.a. · 0 months</div>
                            </div>
                        </div>

                        <div class="side-panel-block">
                            <div class="side-panel-title">
                                <i class="bi bi-check2-circle text-success"></i>
                                Validation Rules
                            </div>

                            <ul class="policy-list">
                                <li>
                                    <i class="bi bi-check-circle-fill"></i>
                                    Product name should be at least 3 characters.
                                </li>
                                <li>
                                    <i class="bi bi-check-circle-fill"></i>
                                    Interest rate should be greater than 0.
                                </li>
                                <li>
                                    <i class="bi bi-check-circle-fill"></i>
                                    Maximum amount should be greater than minimum amount.
                                </li>
                                <li>
                                    <i class="bi bi-check-circle-fill"></i>
                                    Tenure should be at least 1 month.
                                </li>
                            </ul>
                        </div>

                        <c:if test="${isEdit}">
                            <div class="side-panel-block">
                                <div class="side-panel-title">
                                    <i class="bi bi-hash text-secondary"></i>
                                    System Reference
                                </div>

                                <p class="side-panel-text">
                                    Product System ID:
                                    <strong>#${product.loanProductId}</strong>
                                </p>
                            </div>
                        </c:if>

                    </aside>

                </div>
            </form:form>
        </div>
    </div>
</div>

<script>
    const loanProductForm = document.getElementById("loanProductForm");

    const productNameInput = document.getElementById("productName");
    const interestRateInput = document.getElementById("interestRate");
    const minAmountInput = document.getElementById("minAmount");
    const maxAmountInput = document.getElementById("maxAmount");
    const tenureInput = document.getElementById("tenure");

    const clientFormError = document.getElementById("clientFormError");
    const clientFormErrorText = document.getElementById("clientFormErrorText");

    const previewProductName = document.getElementById("previewProductName");
    const previewAmountRange = document.getElementById("previewAmountRange");
    const previewRateTenure = document.getElementById("previewRateTenure");

    function showProductFormError(message) {
        if (clientFormError && clientFormErrorText) {
            clientFormErrorText.textContent = message;
            clientFormError.classList.add("show");
            clientFormError.scrollIntoView({ behavior: "smooth", block: "center" });
        }
    }

    function hideProductFormError() {
        if (clientFormError && clientFormErrorText) {
            clientFormErrorText.textContent = "";
            clientFormError.classList.remove("show");
        }
    }

    function formatCurrency(value) {
        const numberValue = Number(value);

        if (!Number.isFinite(numberValue) || numberValue <= 0) {
            return "₹0";
        }

        return "₹" + numberValue.toLocaleString("en-IN", {
            maximumFractionDigits: 2
        });
    }

    function updatePreview() {
        const productName = productNameInput ? productNameInput.value.trim() : "";
        const interestRate = interestRateInput ? interestRateInput.value : "";
        const minAmount = minAmountInput ? minAmountInput.value : "";
        const maxAmount = maxAmountInput ? maxAmountInput.value : "";
        const tenure = tenureInput ? tenureInput.value : "";

        if (previewProductName) {
            previewProductName.textContent = productName !== "" ? productName : "Loan Product";
        }

        if (previewAmountRange) {
            previewAmountRange.textContent = formatCurrency(minAmount) + " - " + formatCurrency(maxAmount);
        }

        if (previewRateTenure) {
            previewRateTenure.textContent =
                (interestRate !== "" ? interestRate : "0") + "% p.a. · " +
                (tenure !== "" ? tenure : "0") + " months";
        }
    }

    [productNameInput, interestRateInput, minAmountInput, maxAmountInput, tenureInput].forEach(function (input) {
        if (input) {
            input.addEventListener("input", updatePreview);
        }
    });

    updatePreview();

    if (loanProductForm) {
        loanProductForm.addEventListener("submit", function (event) {
            hideProductFormError();

            const productName = productNameInput ? productNameInput.value.trim() : "";
            const interestRate = interestRateInput ? Number(interestRateInput.value) : 0;
            const minAmount = minAmountInput ? Number(minAmountInput.value) : 0;
            const maxAmount = maxAmountInput ? Number(maxAmountInput.value) : 0;
            const tenure = tenureInput ? Number(tenureInput.value) : 0;

            if (productName.length < 3) {
                event.preventDefault();
                showProductFormError("Please enter a valid product name with at least 3 characters.");
                if (productNameInput) {
                    productNameInput.focus();
                }
                return;
            }

            if (!Number.isFinite(interestRate) || interestRate <= 0 || interestRate > 100) {
                event.preventDefault();
                showProductFormError("Please enter a valid interest rate between 0 and 100.");
                if (interestRateInput) {
                    interestRateInput.focus();
                }
                return;
            }

            if (!Number.isFinite(minAmount) || minAmount <= 0) {
                event.preventDefault();
                showProductFormError("Please enter a valid minimum loan amount.");
                if (minAmountInput) {
                    minAmountInput.focus();
                }
                return;
            }

            if (!Number.isFinite(maxAmount) || maxAmount <= 0) {
                event.preventDefault();
                showProductFormError("Please enter a valid maximum loan amount.");
                if (maxAmountInput) {
                    maxAmountInput.focus();
                }
                return;
            }

            if (maxAmount <= minAmount) {
                event.preventDefault();
                showProductFormError("Maximum amount must be greater than minimum amount.");
                if (maxAmountInput) {
                    maxAmountInput.focus();
                }
                return;
            }

            if (!Number.isFinite(tenure) || tenure < 1 || tenure > 360) {
                event.preventDefault();
                showProductFormError("Please enter a valid tenure between 1 and 360 months.");
                if (tenureInput) {
                    tenureInput.focus();
                }
                return;
            }

            const submitBtn = document.getElementById("submitBtn");

            if (submitBtn) {
                submitBtn.disabled = true;
                submitBtn.innerHTML = '<span class="spinner-border spinner-border-sm me-2"></span>Saving...';
            }
        });
    }
</script>

<%@ include file="../footer.jsp" %>