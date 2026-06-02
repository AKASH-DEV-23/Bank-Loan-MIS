<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ include file="../header.jsp" %>

<c:set var="displayProductId" value="${empty product.loanProductId ? product.id : product.loanProductId}" />

<style>
    .product-details-page {
        display: grid;
        gap: 1.5rem;
    }

    .product-page-header {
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

    .product-page-header::after {
        content: "";
        position: absolute;
        width: 260px;
        height: 260px;
        right: -90px;
        bottom: -120px;
        border-radius: 50%;
        background: rgba(255, 255, 255, 0.12);
    }

    .product-header-content {
        position: relative;
        z-index: 2;
        display: flex;
        align-items: flex-end;
        justify-content: space-between;
        gap: 1.5rem;
        flex-wrap: wrap;
    }

    .product-eyebrow {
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

    .product-title {
        font-size: clamp(1.7rem, 4vw, 2.55rem);
        font-weight: 950;
        letter-spacing: -0.9px;
        margin-bottom: 8px;
    }

    .product-subtitle {
        max-width: 720px;
        color: rgba(255, 255, 255, 0.78);
        margin-bottom: 0;
        line-height: 1.65;
        font-size: 0.95rem;
    }

    .product-header-actions {
        display: flex;
        gap: 10px;
        flex-wrap: wrap;
    }

    .product-header-actions .btn {
        border-radius: 13px;
        padding: 11px 16px;
        font-weight: 850;
        white-space: nowrap;
    }

    .btn-product-light {
        background: #ffffff;
        color: #1d4ed8;
        border: none;
    }

    .btn-product-light:hover {
        background: #eff6ff;
        color: #1e40af;
    }

    .btn-product-outline {
        background: rgba(255, 255, 255, 0.12);
        color: #ffffff;
        border: 1px solid rgba(255, 255, 255, 0.28);
    }

    .btn-product-outline:hover {
        background: rgba(255, 255, 255, 0.2);
        color: #ffffff;
    }

    .product-summary-grid {
        display: grid;
        grid-template-columns: repeat(4, minmax(0, 1fr));
        gap: 1rem;
    }

    .summary-card {
        position: relative;
        overflow: hidden;
        background: #ffffff;
        border: 1px solid #e5e7eb;
        border-radius: 20px;
        padding: 18px;
        min-height: 135px;
        box-shadow: 0 12px 28px rgba(15, 23, 42, 0.06);
        transition: all 0.25s ease;
    }

    .summary-card:hover {
        transform: translateY(-4px);
        box-shadow: 0 20px 42px rgba(15, 23, 42, 0.11);
    }

    .summary-card::after {
        content: "";
        position: absolute;
        width: 88px;
        height: 88px;
        right: -32px;
        bottom: -32px;
        border-radius: 50%;
        opacity: 0.12;
    }

    .summary-card.rate::after {
        background: #16a34a;
    }

    .summary-card.min::after {
        background: #2563eb;
    }

    .summary-card.max::after {
        background: #0891b2;
    }

    .summary-card.tenure::after {
        background: #f59e0b;
    }

    .summary-card-top {
        display: flex;
        align-items: flex-start;
        justify-content: space-between;
        gap: 1rem;
        margin-bottom: 16px;
    }

    .summary-label {
        color: #64748b;
        font-size: 0.75rem;
        font-weight: 900;
        text-transform: uppercase;
        letter-spacing: 0.06em;
        margin-bottom: 8px;
    }

    .summary-value {
        color: #0f172a;
        font-size: 1.55rem;
        font-weight: 950;
        line-height: 1.1;
        margin-bottom: 0;
        letter-spacing: -0.5px;
    }

    .summary-icon {
        width: 46px;
        height: 46px;
        border-radius: 16px;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        font-size: 1.2rem;
        flex-shrink: 0;
    }

    .summary-footer {
        color: #64748b;
        font-size: 0.78rem;
        font-weight: 650;
        display: flex;
        align-items: center;
        gap: 6px;
    }

    .product-content-grid {
        display: grid;
        grid-template-columns: 1.05fr 0.95fr;
        gap: 1.25rem;
        align-items: stretch;
    }

    .product-card {
        background: #ffffff;
        border: 1px solid #e5e7eb;
        border-radius: 22px;
        box-shadow: 0 12px 30px rgba(15, 23, 42, 0.06);
        overflow: hidden;
    }

    .product-card-header {
        padding: 18px 20px;
        border-bottom: 1px solid #e5e7eb;
        background: linear-gradient(180deg, #ffffff 0%, #f8fafc 100%);
        display: flex;
        align-items: center;
        justify-content: space-between;
        gap: 1rem;
        flex-wrap: wrap;
    }

    .product-card-title {
        margin-bottom: 0;
        color: #0f172a;
        font-size: 1rem;
        font-weight: 950;
        display: flex;
        align-items: center;
        gap: 8px;
    }

    .product-card-subtitle {
        color: #64748b;
        font-size: 0.82rem;
        margin-top: 4px;
        margin-bottom: 0;
    }

    .product-card-body {
        padding: 20px;
    }

    .product-id-badge {
        display: inline-flex;
        align-items: center;
        gap: 6px;
        color: #1d4ed8;
        background: #eff6ff;
        border: 1px solid #bfdbfe;
        border-radius: 999px;
        padding: 0.38rem 0.7rem;
        font-size: 0.78rem;
        font-weight: 850;
        white-space: nowrap;
    }

    .detail-list {
        display: grid;
        gap: 12px;
    }

    .detail-row {
        display: grid;
        grid-template-columns: 190px 1fr;
        gap: 1rem;
        padding: 14px;
        border: 1px solid #e5e7eb;
        border-radius: 16px;
        background: #ffffff;
    }

    .detail-label {
        color: #64748b;
        font-size: 0.8rem;
        font-weight: 900;
        text-transform: uppercase;
        letter-spacing: 0.04em;
        display: flex;
        align-items: center;
        gap: 7px;
    }

    .detail-value {
        color: #0f172a;
        font-size: 0.95rem;
        font-weight: 800;
        word-break: break-word;
    }

    .detail-value.success {
        color: #15803d;
        font-weight: 950;
    }

    .loan-preview-card {
        height: 100%;
        display: flex;
        flex-direction: column;
    }

    .loan-preview-hero {
        position: relative;
        overflow: hidden;
        padding: 24px;
        background:
            radial-gradient(circle at top right, rgba(37, 99, 235, 0.16), transparent 35%),
            radial-gradient(circle at bottom left, rgba(22, 163, 74, 0.14), transparent 35%),
            #f8fafc;
        border-bottom: 1px solid #e5e7eb;
        text-align: center;
    }

    .loan-preview-icon {
        width: 76px;
        height: 76px;
        border-radius: 24px;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        background: #eff6ff;
        color: #1d4ed8;
        font-size: 2.2rem;
        margin-bottom: 16px;
        box-shadow: 0 14px 30px rgba(37, 99, 235, 0.12);
    }

    .loan-preview-name {
        color: #0f172a;
        font-size: 1.25rem;
        font-weight: 950;
        margin-bottom: 8px;
    }

    .loan-preview-rate {
        color: #15803d;
        font-size: 2rem;
        font-weight: 950;
        line-height: 1;
        margin-bottom: 8px;
        letter-spacing: -0.6px;
    }

    .loan-preview-rate span {
        color: #64748b;
        font-size: 0.88rem;
        font-weight: 800;
    }

    .loan-preview-text {
        color: #64748b;
        font-size: 0.88rem;
        margin-bottom: 0;
    }

    .loan-preview-body {
        padding: 20px;
        display: grid;
        gap: 14px;
        flex: 1;
    }

    .mini-stat-grid {
        display: grid;
        grid-template-columns: repeat(2, minmax(0, 1fr));
        gap: 12px;
    }

    .mini-stat {
        border: 1px solid #e5e7eb;
        border-radius: 16px;
        padding: 14px;
        background: #ffffff;
    }

    .mini-stat-label {
        color: #64748b;
        font-size: 0.76rem;
        font-weight: 900;
        text-transform: uppercase;
        letter-spacing: 0.05em;
        margin-bottom: 6px;
    }

    .mini-stat-value {
        color: #0f172a;
        font-size: 0.98rem;
        font-weight: 950;
        margin-bottom: 0;
        word-break: break-word;
    }

    .apply-box {
        border-radius: 18px;
        padding: 16px;
        background: #eff6ff;
        border: 1px solid #bfdbfe;
        color: #1e3a8a;
    }

    .apply-box-title {
        font-weight: 950;
        margin-bottom: 5px;
        display: flex;
        align-items: center;
        gap: 7px;
    }

    .apply-box-text {
        color: #475569;
        font-size: 0.84rem;
        line-height: 1.5;
        margin-bottom: 14px;
    }

    .apply-box .btn {
        border-radius: 13px;
        min-height: 46px;
        font-weight: 850;
    }

    @media (max-width: 1200px) {
        .product-summary-grid {
            grid-template-columns: repeat(2, minmax(0, 1fr));
        }

        .product-content-grid {
            grid-template-columns: 1fr;
        }
    }

    @media (max-width: 767px) {
        .product-page-header {
            padding: 22px;
            border-radius: 20px;
        }

        .product-header-content {
            align-items: stretch;
            flex-direction: column;
        }

        .product-header-actions {
            width: 100%;
            flex-direction: column;
        }

        .product-header-actions .btn {
            width: 100%;
        }

        .product-summary-grid {
            grid-template-columns: 1fr;
        }

        .product-card-header {
            align-items: flex-start;
            flex-direction: column;
        }

        .product-card-body {
            padding: 16px;
        }

        .detail-row {
            grid-template-columns: 1fr;
            gap: 6px;
        }

        .mini-stat-grid {
            grid-template-columns: 1fr;
        }
    }

    @media (max-width: 480px) {
        .product-title {
            font-size: 1.65rem;
        }

        .summary-value {
            font-size: 1.35rem;
        }

        .loan-preview-rate {
            font-size: 1.75rem;
        }
    }
</style>

<div class="product-details-page">

    <section class="product-page-header">
        <div class="product-header-content">
            <div>
                <div class="product-eyebrow">
                    <i class="bi bi-credit-card"></i>
                    Loan Product
                </div>

                <h1 class="product-title">
                    <c:out value="${product.productName}" />
                </h1>

                <p class="product-subtitle">
                    Review product configuration, loan amount limits, interest rate, and tenure before creating applications.
                </p>
            </div>

            <div class="product-header-actions">
                <a href="${pageContext.request.contextPath}/loan-products/${displayProductId}/edit"
                   class="btn btn-product-light">
                    <i class="bi bi-pencil-square me-2"></i>Edit Product
                </a>

                <a href="${pageContext.request.contextPath}/loan-products"
                   class="btn btn-product-outline">
                    <i class="bi bi-arrow-left me-2"></i>Back to Products
                </a>
            </div>
        </div>
    </section>

    <section class="product-summary-grid">

        <div class="summary-card rate">
            <div class="summary-card-top">
                <div>
                    <div class="summary-label">Interest Rate</div>
                    <h2 class="summary-value">
                        <fmt:formatNumber value="${product.interestRate}" minFractionDigits="2" maxFractionDigits="2" />%
                    </h2>
                </div>

                <div class="summary-icon bg-success-subtle text-success">
                    <i class="bi bi-percent"></i>
                </div>
            </div>

            <div class="summary-footer">
                <i class="bi bi-graph-up-arrow"></i>
                Per annum rate
            </div>
        </div>

        <div class="summary-card min">
            <div class="summary-card-top">
                <div>
                    <div class="summary-label">Minimum Amount</div>
                    <h2 class="summary-value">
                        &#8377; <fmt:formatNumber value="${product.minAmount}" type="number" maxFractionDigits="2" />
                    </h2>
                </div>

                <div class="summary-icon bg-primary-subtle text-primary">
                    <i class="bi bi-arrow-down-circle"></i>
                </div>
            </div>

            <div class="summary-footer">
                <i class="bi bi-wallet2"></i>
                Lowest eligible loan
            </div>
        </div>

        <div class="summary-card max">
            <div class="summary-card-top">
                <div>
                    <div class="summary-label">Maximum Amount</div>
                    <h2 class="summary-value">
                        &#8377; <fmt:formatNumber value="${product.maxAmount}" type="number" maxFractionDigits="2" />
                    </h2>
                </div>

                <div class="summary-icon bg-info-subtle text-info">
                    <i class="bi bi-arrow-up-circle"></i>
                </div>
            </div>

            <div class="summary-footer">
                <i class="bi bi-cash-stack"></i>
                Highest eligible loan
            </div>
        </div>

        <div class="summary-card tenure">
            <div class="summary-card-top">
                <div>
                    <div class="summary-label">Tenure</div>
                    <h2 class="summary-value">
                        <c:out value="${product.tenure}" /> months
                    </h2>
                </div>

                <div class="summary-icon bg-warning-subtle text-warning">
                    <i class="bi bi-calendar3"></i>
                </div>
            </div>

            <div class="summary-footer">
                <i class="bi bi-clock-history"></i>
                Repayment period
            </div>
        </div>

    </section>

    <section class="product-content-grid">

        <div class="product-card">
            <div class="product-card-header">
                <div>
                    <h2 class="product-card-title">
                        <i class="bi bi-info-circle text-primary"></i>
                        Product Details
                    </h2>
                    <p class="product-card-subtitle">
                        Complete configuration details for this loan product.
                    </p>
                </div>

                <span class="product-id-badge">
                    <i class="bi bi-hash"></i>
                    LP-<fmt:formatNumber value="${displayProductId}" pattern="000000" />
                </span>
            </div>

            <div class="product-card-body">
                <div class="detail-list">

                    <div class="detail-row">
                        <div class="detail-label">
                            <i class="bi bi-hash"></i>
                            Product ID
                        </div>
                        <div class="detail-value">
                            LP-<fmt:formatNumber value="${displayProductId}" pattern="000000" />
                        </div>
                    </div>

                    <div class="detail-row">
                        <div class="detail-label">
                            <i class="bi bi-credit-card"></i>
                            Product Name
                        </div>
                        <div class="detail-value">
                            <c:out value="${product.productName}" />
                        </div>
                    </div>

                    <div class="detail-row">
                        <div class="detail-label">
                            <i class="bi bi-percent"></i>
                            Interest Rate
                        </div>
                        <div class="detail-value success">
                            <fmt:formatNumber value="${product.interestRate}" minFractionDigits="2" maxFractionDigits="2" />% per annum
                        </div>
                    </div>

                    <div class="detail-row">
                        <div class="detail-label">
                            <i class="bi bi-arrow-down-circle"></i>
                            Min Loan Amount
                        </div>
                        <div class="detail-value">
                            &#8377; <fmt:formatNumber value="${product.minAmount}" type="number" maxFractionDigits="2" />
                        </div>
                    </div>

                    <div class="detail-row">
                        <div class="detail-label">
                            <i class="bi bi-arrow-up-circle"></i>
                            Max Loan Amount
                        </div>
                        <div class="detail-value">
                            &#8377; <fmt:formatNumber value="${product.maxAmount}" type="number" maxFractionDigits="2" />
                        </div>
                    </div>

                    <div class="detail-row">
                        <div class="detail-label">
                            <i class="bi bi-calendar3"></i>
                            Tenure
                        </div>
                        <div class="detail-value">
                            <c:out value="${product.tenure}" /> months
                        </div>
                    </div>

                </div>
            </div>
        </div>

        <div class="product-card loan-preview-card">
            <div class="loan-preview-hero">
                <div class="loan-preview-icon">
                    <i class="bi bi-credit-card-2-front"></i>
                </div>

                <h2 class="loan-preview-name">
                    <c:out value="${product.productName}" />
                </h2>

                <div class="loan-preview-rate">
                    <fmt:formatNumber value="${product.interestRate}" minFractionDigits="2" maxFractionDigits="2" />%
                    <span>p.a.</span>
                </div>

                <p class="loan-preview-text">
                    Available loan range and repayment tenure summary.
                </p>
            </div>

            <div class="loan-preview-body">
                <div class="mini-stat-grid">

                    <div class="mini-stat">
                        <div class="mini-stat-label">Amount Range</div>
                        <p class="mini-stat-value">
                            &#8377; <fmt:formatNumber value="${product.minAmount}" type="number" maxFractionDigits="2" />
                            -
                            &#8377; <fmt:formatNumber value="${product.maxAmount}" type="number" maxFractionDigits="2" />
                        </p>
                    </div>

                    <div class="mini-stat">
                        <div class="mini-stat-label">Tenure</div>
                        <p class="mini-stat-value">
                            <c:out value="${product.tenure}" /> months
                        </p>
                    </div>

                </div>

                <div class="apply-box">
                    <div class="apply-box-title">
                        <i class="bi bi-file-earmark-plus"></i>
                        Ready to create an application?
                    </div>

                    <p class="apply-box-text">
                        Start a new loan application using this product’s configured amount limits,
                        interest rate, and repayment tenure.
                    </p>

                    <a href="${pageContext.request.contextPath}/loan-applications/apply"
                       class="btn btn-primary w-100">
                        <i class="bi bi-file-earmark-plus me-2"></i>Apply for this Loan
                    </a>
                </div>
            </div>
        </div>

    </section>

</div>

<%@ include file="../footer.jsp" %>