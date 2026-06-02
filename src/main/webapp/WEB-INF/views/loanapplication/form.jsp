<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ include file="../header.jsp" %>

<style>
    .apply-shell {
        max-width: 1180px;
        margin: 0 auto;
    }

    .apply-header {
        display: flex;
        flex-wrap: wrap;
        justify-content: space-between;
        align-items: flex-end;
        gap: 1rem;
        margin-bottom: 1.5rem;
    }

    .apply-card {
        background: #ffffff;
        border: 1px solid #e5e7eb;
        border-radius: 22px;
        overflow: hidden;
        box-shadow: 0 16px 40px rgba(15, 23, 42, 0.08);
    }

    .apply-card-top {
        padding: 24px 26px;
        background:
            radial-gradient(circle at top right, rgba(245, 158, 11, 0.18), transparent 34%),
            linear-gradient(135deg, #ffffff 0%, #f8fafc 100%);
        border-bottom: 1px solid #e5e7eb;
        display: flex;
        align-items: center;
        gap: 14px;
    }

    .apply-icon {
        width: 54px;
        height: 54px;
        border-radius: 18px;
        background: linear-gradient(135deg, #f59e0b, #2563eb);
        color: #ffffff;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        font-size: 1.45rem;
        box-shadow: 0 12px 26px rgba(245, 158, 11, 0.24);
        flex-shrink: 0;
    }

    .apply-heading {
        font-size: 1.25rem;
        font-weight: 900;
        color: #0f172a;
        margin-bottom: 3px;
    }

    .apply-caption {
        color: #64748b;
        font-size: 0.9rem;
        margin-bottom: 0;
    }

    .apply-body {
        padding: 26px;
    }

    .apply-layout {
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

    .input-help {
        color: #64748b;
        font-size: 0.78rem;
        margin-top: 6px;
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

    .side-panel-title {
        font-size: 0.9rem;
        font-weight: 900;
        color: #0f172a;
        margin-bottom: 10px;
        display: flex;
        align-items: center;
        gap: 8px;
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
        font-size: 1.05rem;
        font-weight: 900;
        color: #0f172a;
        word-break: break-word;
    }

    .apply-actions {
        margin-top: 24px;
        padding-top: 22px;
        border-top: 1px solid #e5e7eb;
        display: flex;
        justify-content: space-between;
        align-items: center;
        gap: 1rem;
        flex-wrap: wrap;
    }

    .apply-actions-left {
        color: #64748b;
        font-size: 0.8rem;
        display: flex;
        align-items: center;
        gap: 8px;
    }

    .apply-actions-right {
        display: flex;
        gap: 10px;
        flex-wrap: wrap;
    }

    .apply-actions .btn {
        min-width: 155px;
        padding: 10px 16px;
    }

    @media (max-width: 991px) {
        .apply-layout {
            grid-template-columns: 1fr;
        }

        .side-panel {
            position: static;
        }
    }

    @media (max-width: 576px) {
        .apply-header .btn {
            width: 100%;
        }

        .apply-body {
            padding: 20px;
        }

        .apply-card-top {
            padding: 20px;
            align-items: flex-start;
        }

        .apply-icon {
            width: 48px;
            height: 48px;
            border-radius: 16px;
            font-size: 1.25rem;
        }

        .apply-actions,
        .apply-actions-right,
        .apply-actions-right .btn {
            width: 100%;
        }

        .apply-actions .btn {
            min-width: 100%;
        }
    }
</style>

<div class="apply-shell">

    <div class="apply-header">
        <div>
            <h1 class="page-title">
                <i class="bi bi-file-earmark-plus text-warning me-2"></i>Apply for Loan
            </h1>
            <p class="page-subtitle">
                Create a new loan application for an eligible customer and selected loan product.
            </p>
        </div>

        <a href="${pageContext.request.contextPath}/loan-applications" class="btn btn-outline-secondary">
            <i class="bi bi-arrow-left me-2"></i>Back to Applications
        </a>
    </div>

    <div class="apply-card">
        <div class="apply-card-top">
            <div class="apply-icon">
                <i class="bi bi-send"></i>
            </div>

            <div>
                <h2 class="apply-heading">Loan Application Form</h2>
                <p class="apply-caption">
                    Select customer, product, and loan amount. Product rules will be validated before submission.
                </p>
            </div>
        </div>

        <div class="apply-body">

            <div class="client-form-error" id="clientFormError">
                <i class="bi bi-exclamation-triangle-fill"></i>
                <span id="clientFormErrorText"></span>
            </div>

            <form method="post"
                  action="${pageContext.request.contextPath}/loan-applications/apply"
                  id="loanApplyForm">

                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />

                <div class="apply-layout">
                    <div>
                        <div class="form-section-title">
                            <i class="bi bi-sliders text-warning"></i>
                            Application Details
                        </div>

                        <div class="row g-4">
                            <div class="col-md-6">
                                <label class="form-label fw-bold">
                                    Select Customer <span class="text-danger">*</span>
                                </label>

                                <select name="customerId" class="form-select" required id="customerSelect">
                                    <option value="">-- Select Customer --</option>
                                    <c:forEach var="cust" items="${customers}">
                                        <option value="${cust.customerId}">
                                            ${cust.name} (${cust.email})
                                        </option>
                                    </c:forEach>
                                </select>

                                <div class="input-help">Choose the customer applying for the loan.</div>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label fw-bold">
                                    Select Loan Product <span class="text-danger">*</span>
                                </label>

                                <select name="loanProductId"
                                        class="form-select"
                                        required
                                        id="loanProductSelect">
                                    <option value="">-- Select Loan Product --</option>

                                    <c:forEach var="p" items="${loanProducts}">
                                        <option value="${p.loanProductId}"
                                                data-name="${p.productName}"
                                                data-min="${p.minAmount}"
                                                data-max="${p.maxAmount}"
                                                data-rate="${p.interestRate}"
                                                data-tenure="${p.tenure}">
                                            ${p.productName} (${p.interestRate}% p.a.)
                                        </option>
                                    </c:forEach>
                                </select>

                                <div class="input-help">Product limits are shown after selection.</div>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label fw-bold">
                                    Loan Amount (₹) <span class="text-danger">*</span>
                                </label>

                                <input type="number"
                                       name="loanAmount"
                                       class="form-control"
                                       step="0.01"
                                       min="0"
                                       placeholder="Enter loan amount"
                                       required
                                       id="loanAmountInput" />

                                <div class="input-help" id="amountHint">
                                    Select a loan product to view allowed range.
                                </div>
                            </div>
                        </div>

                        <div class="apply-actions">
                            <div class="apply-actions-left">
                                <i class="bi bi-shield-check text-success"></i>
                                <span>Application will be submitted with pending approval status.</span>
                            </div>

                            <div class="apply-actions-right">
                                <a href="${pageContext.request.contextPath}/loan-applications"
                                   class="btn btn-outline-secondary">
                                    <i class="bi bi-x-circle me-2"></i>Cancel
                                </a>

                                <button type="submit" class="btn btn-warning" id="submitBtn">
                                    <i class="bi bi-send me-2"></i>Submit Application
                                </button>
                            </div>
                        </div>
                    </div>

                    <aside class="side-panel">
                        <div class="side-panel-title">
                            <i class="bi bi-eye text-primary"></i>
                            Product Preview
                        </div>

                        <div class="preview-box">
                            <div class="preview-label">Selected Product</div>
                            <div class="preview-value" id="previewProduct">Not selected</div>
                        </div>

                        <div class="preview-box">
                            <div class="preview-label">Eligible Amount</div>
                            <div class="preview-value" id="previewAmount">₹0 - ₹0</div>
                        </div>

                        <div class="preview-box">
                            <div class="preview-label">Rate & Tenure</div>
                            <div class="preview-value" id="previewRateTenure">0% p.a. · 0 months</div>
                        </div>
                    </aside>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
    const loanApplyForm = document.getElementById("loanApplyForm");
    const customerSelect = document.getElementById("customerSelect");
    const loanProductSelect = document.getElementById("loanProductSelect");
    const loanAmountInput = document.getElementById("loanAmountInput");

    const amountHint = document.getElementById("amountHint");
    const previewProduct = document.getElementById("previewProduct");
    const previewAmount = document.getElementById("previewAmount");
    const previewRateTenure = document.getElementById("previewRateTenure");

    const clientFormError = document.getElementById("clientFormError");
    const clientFormErrorText = document.getElementById("clientFormErrorText");

    function showFormError(message) {
        clientFormErrorText.textContent = message;
        clientFormError.classList.add("show");
        clientFormError.scrollIntoView({ behavior: "smooth", block: "center" });
    }

    function hideFormError() {
        clientFormErrorText.textContent = "";
        clientFormError.classList.remove("show");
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

    function updateProductPreview() {
        const selectedOption = loanProductSelect.options[loanProductSelect.selectedIndex];

        if (!selectedOption || !selectedOption.value) {
            previewProduct.textContent = "Not selected";
            previewAmount.textContent = "₹0 - ₹0";
            previewRateTenure.textContent = "0% p.a. · 0 months";
            amountHint.textContent = "Select a loan product to view allowed range.";
            return;
        }

        const productName = selectedOption.dataset.name;
        const min = selectedOption.dataset.min;
        const max = selectedOption.dataset.max;
        const rate = selectedOption.dataset.rate;
        const tenure = selectedOption.dataset.tenure;

        previewProduct.textContent = productName;
        previewAmount.textContent = formatCurrency(min) + " - " + formatCurrency(max);
        previewRateTenure.textContent = rate + "% p.a. · " + tenure + " months";
        amountHint.textContent = "Allowed range: " + formatCurrency(min) + " - " + formatCurrency(max);

        loanAmountInput.setAttribute("min", min);
        loanAmountInput.setAttribute("max", max);
    }

    loanProductSelect.addEventListener("change", updateProductPreview);
    updateProductPreview();

    loanApplyForm.addEventListener("submit", function (event) {
        hideFormError();

        if (!customerSelect.value) {
            event.preventDefault();
            showFormError("Please select a customer.");
            customerSelect.focus();
            return;
        }

        const selectedOption = loanProductSelect.options[loanProductSelect.selectedIndex];

        if (!selectedOption || !selectedOption.value) {
            event.preventDefault();
            showFormError("Please select a loan product.");
            loanProductSelect.focus();
            return;
        }

        const loanAmount = Number(loanAmountInput.value);
        const min = Number(selectedOption.dataset.min);
        const max = Number(selectedOption.dataset.max);

        if (!Number.isFinite(loanAmount) || loanAmount <= 0) {
            event.preventDefault();
            showFormError("Please enter a valid loan amount.");
            loanAmountInput.focus();
            return;
        }

        if (loanAmount < min || loanAmount > max) {
            event.preventDefault();
            showFormError("Loan amount must be between " + formatCurrency(min) + " and " + formatCurrency(max) + ".");
            loanAmountInput.focus();
            return;
        }

        const submitBtn = document.getElementById("submitBtn");

        if (submitBtn) {
            submitBtn.disabled = true;
            submitBtn.innerHTML = '<span class="spinner-border spinner-border-sm me-2"></span>Submitting...';
        }
    });
</script>

<%@ include file="../footer.jsp" %>