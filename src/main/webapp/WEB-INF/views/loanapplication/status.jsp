<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ include file="../header.jsp" %>

<c:set var="displayApplicationId" value="${empty application.applicationId ? application.id : application.applicationId}" />

<style>
    .status-page-header {
        display: flex;
        flex-wrap: wrap;
        justify-content: space-between;
        align-items: flex-end;
        gap: 1rem;
        margin-bottom: 1.5rem;
    }

    .status-title {
        font-size: 1.65rem;
        font-weight: 900;
        color: #0f172a;
        margin-bottom: 0.25rem;
        letter-spacing: -0.4px;
    }

    .status-subtitle {
        color: #64748b;
        margin-bottom: 0;
        font-size: 0.94rem;
    }

    .status-card {
        border: 1px solid #e5e7eb;
        border-radius: 20px;
        box-shadow: 0 12px 30px rgba(15, 23, 42, 0.06);
        overflow: hidden;
        background: #ffffff;
    }

    .status-card-header {
        padding: 18px 20px;
        background: linear-gradient(180deg, #ffffff 0%, #f8fafc 100%);
        border-bottom: 1px solid #e5e7eb;
    }

    .status-card-title {
        margin-bottom: 0;
        font-weight: 900;
        color: #0f172a;
        font-size: 1rem;
        display: flex;
        align-items: center;
        gap: 8px;
    }

    .status-card-body {
        padding: 20px;
    }

    .detail-table {
        margin-bottom: 0;
    }

    .detail-table td {
        padding: 12px 8px;
        vertical-align: middle;
        border-bottom: 1px solid #f1f5f9;
    }

    .detail-table tr:last-child td {
        border-bottom: none;
    }

    .detail-label {
        color: #64748b;
        font-weight: 800;
        width: 40%;
        font-size: 0.88rem;
    }

    .detail-value {
        color: #0f172a;
        font-weight: 650;
        word-break: break-word;
    }

    .amount-highlight {
        font-size: 1.05rem;
        font-weight: 950;
        color: #0f172a;
    }

    .status-pill {
        border-radius: 999px;
        padding: 7px 12px;
        font-size: 0.78rem;
        font-weight: 900;
        display: inline-flex;
        align-items: center;
        gap: 6px;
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

    .process-panel {
        display: grid;
        gap: 14px;
    }

    .process-note {
        border-radius: 16px;
        padding: 15px;
        background: #f8fafc;
        border: 1px solid #e5e7eb;
        color: #64748b;
        font-size: 0.9rem;
        line-height: 1.55;
    }

    .approved-box {
        border-radius: 18px;
        padding: 18px;
        background: #ecfdf5;
        border: 1px solid #bbf7d0;
        color: #166534;
    }

    .rejected-box {
        border-radius: 18px;
        padding: 18px;
        background: #fef2f2;
        border: 1px solid #fecaca;
        color: #991b1b;
    }

    .status-action-grid {
        display: grid;
        gap: 10px;
    }

    .status-action-grid .btn {
        min-height: 46px;
        border-radius: 13px;
        font-weight: 850;
    }

    @media (max-width: 767px) {
        .status-page-header {
            align-items: stretch;
            flex-direction: column;
        }

        .status-page-header .btn {
            width: 100%;
        }

        .status-card-body {
            padding: 16px;
        }

        .detail-table,
        .detail-table tbody,
        .detail-table tr,
        .detail-table td {
            display: block;
            width: 100%;
        }

        .detail-table td {
            padding: 8px 0;
            border-bottom: none;
        }

        .detail-label {
            width: 100%;
            font-size: 0.78rem;
            text-transform: uppercase;
            letter-spacing: 0.04em;
            margin-top: 8px;
        }

        .detail-value {
            padding-bottom: 10px;
            border-bottom: 1px solid #f1f5f9;
        }
    }
</style>

<div class="status-page-header">
    <div>
        <h1 class="status-title">
            <i class="bi bi-gear text-primary me-2"></i>
            Application APP-<fmt:formatNumber value="${displayApplicationId}" pattern="000000" /> Status
        </h1>

        <p class="status-subtitle">
            Review application details, approve or reject pending requests, and open repayment information.
        </p>
    </div>

    <a href="${pageContext.request.contextPath}/loan-applications" class="btn btn-outline-secondary">
        <i class="bi bi-arrow-left me-2"></i>Back to Applications
    </a>
</div>

<div class="row g-4">
    <div class="col-lg-7">
        <div class="status-card">
            <div class="status-card-header">
                <h2 class="status-card-title">
                    <i class="bi bi-info-circle text-primary"></i>
                    Application Details
                </h2>
            </div>

            <div class="status-card-body">
                <table class="table table-borderless detail-table">
                    <tr>
                        <td class="detail-label">Application ID</td>
                        <td class="detail-value">
                            APP-<fmt:formatNumber value="${displayApplicationId}" pattern="000000" />
                        </td>
                    </tr>

                    <tr>
                        <td class="detail-label">Customer</td>
                        <td class="detail-value">
                            ${application.customer.name}
                            <div class="text-muted small">${application.customer.email}</div>
                        </td>
                    </tr>

                    <tr>
                        <td class="detail-label">Loan Product</td>
                        <td class="detail-value">${application.loanProduct.productName}</td>
                    </tr>

                    <tr>
                        <td class="detail-label">Interest Rate</td>
                        <td class="detail-value">${application.loanProduct.interestRate}% p.a.</td>
                    </tr>

                    <tr>
                        <td class="detail-label">Tenure</td>
                        <td class="detail-value">${application.loanProduct.tenure} months</td>
                    </tr>

                    <tr>
                        <td class="detail-label">Loan Amount</td>
                        <td class="detail-value">
                            <span class="amount-highlight">&#8377; ${application.loanAmount}</span>
                        </td>
                    </tr>

                    <tr>
                        <td class="detail-label">Application Date</td>
                        <td class="detail-value">${application.applicationDate}</td>
                    </tr>

                    <tr>
                        <td class="detail-label">Current Status</td>
                        <td class="detail-value">
                            <c:choose>
                                <c:when test="${application.approvalStatus == 'APPROVED'}">
                                    <span class="status-pill status-approved">
                                        <i class="bi bi-check-circle"></i>Approved
                                    </span>
                                </c:when>

                                <c:when test="${application.approvalStatus == 'REJECTED'}">
                                    <span class="status-pill status-rejected">
                                        <i class="bi bi-x-circle"></i>Rejected
                                    </span>
                                </c:when>

                                <c:otherwise>
                                    <span class="status-pill status-pending">
                                        <i class="bi bi-hourglass-split"></i>Pending
                                    </span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                    </tr>
                </table>
            </div>
        </div>
    </div>

    <div class="col-lg-5">
        <div class="status-card">
            <div class="status-card-header">
                <h2 class="status-card-title">
                    <i class="bi bi-check2-circle text-success"></i>
                    Process Application
                </h2>
            </div>

            <div class="status-card-body">
                <c:choose>
                    <c:when test="${application.approvalStatus == 'PENDING'}">
                        <div class="process-panel">
                            <div class="process-note">
                                <i class="bi bi-info-circle me-1"></i>
                                Review the customer, product, amount, interest rate and tenure before processing this application.
                            </div>

                            <form method="post"
                                  action="${pageContext.request.contextPath}/loan-applications/${displayApplicationId}/process">
                                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                                <input type="hidden" name="approvalStatus" value="APPROVED" />

                                <button type="submit"
                                        class="btn btn-success w-100"
                                        onclick="return confirm('Approve this application?')">
                                    <i class="bi bi-check-circle me-2"></i>Approve Application
                                </button>
                            </form>

                            <form method="post"
                                  action="${pageContext.request.contextPath}/loan-applications/${displayApplicationId}/process">
                                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                                <input type="hidden" name="approvalStatus" value="REJECTED" />

                                <button type="submit"
                                        class="btn btn-danger w-100"
                                        onclick="return confirm('Reject this application?')">
                                    <i class="bi bi-x-circle me-2"></i>Reject Application
                                </button>
                            </form>
                        </div>
                    </c:when>

                    <c:when test="${application.approvalStatus == 'APPROVED'}">
                        <div class="approved-box mb-3">
                            <div class="fw-bold mb-1">
                                <i class="bi bi-check-circle-fill me-2"></i>
                                Application Approved
                            </div>
                            <div class="small">
                                This loan is approved. You can now view repayment schedule or outstanding balance.
                            </div>
                        </div>

                        <div class="status-action-grid">
                            <a href="${pageContext.request.contextPath}/repayments/schedule/${displayApplicationId}"
                               class="btn btn-primary w-100">
                                <i class="bi bi-calendar3 me-2"></i>View Repayment Schedule
                            </a>

                            <a href="${pageContext.request.contextPath}/repayments/outstanding/${displayApplicationId}"
                               class="btn btn-outline-success w-100">
                                <i class="bi bi-cash-coin me-2"></i>View Outstanding Balance
                            </a>
                        </div>
                    </c:when>

                    <c:otherwise>
                        <div class="rejected-box">
                            <div class="fw-bold mb-1">
                                <i class="bi bi-x-circle-fill me-2"></i>
                                Application Rejected
                            </div>
                            <div class="small">
                                This application has been rejected. Repayment schedule and outstanding balance are not available.
                            </div>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>
</div>

<%@ include file="../footer.jsp" %>